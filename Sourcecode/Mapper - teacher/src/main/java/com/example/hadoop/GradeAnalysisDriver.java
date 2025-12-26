package com.example.hadoop;

import com.example.service.HdfsToMysqlService;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.FileSystem;
import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.DoubleWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class GradeAnalysisDriver {
    private static final String DB_URL = "jdbc:mysql://192.168.43.186:3306/course?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC&useSSL=false";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "000000";

    public static void main(String[] args) throws Exception {
        if (args.length != 2) {
            System.err.println("Usage: GradeAnalysisDriver <input path> <output path>");
            System.exit(-1);
        }

        Configuration conf = new Configuration();
        Job job = Job.getInstance(conf, "Grade Analysis");
        job.setJarByClass(GradeAnalysisDriver.class);

        job.setMapperClass(GradeAnalysisMapper.class);
        job.setReducerClass(GradeAnalysisReducer.class);

        job.setOutputKeyClass(Text.class);
        job.setOutputValueClass(DoubleWritable.class);

        FileInputFormat.addInputPath(job, new Path(args[0]));
        FileOutputFormat.setOutputPath(job, new Path(args[1]));

        boolean jobSuccess = job.waitForCompletion(true);
        
        if(jobSuccess) {
            try {
                updateResultsToDatabase(args[1]);
            } catch (Exception e) {
                System.err.println("Error updating database: " + e.getMessage());
                System.exit(1);
            }
        }
        
        System.exit(jobSuccess ? 0 : 1);
    }

    private static void updateResultsToDatabase(String outputPath) throws Exception {
        Configuration conf = new Configuration();
        conf.set("fs.defaultFS", "hdfs://Hadoop:9000");
        
        try (FileSystem fs = FileSystem.get(conf);
             BufferedReader br = new BufferedReader(new InputStreamReader(fs.open(new Path(outputPath + "/part-r-00000"))));
             Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            
            String line;
            while((line = br.readLine()) != null) {
                String[] parts = line.split("\t");
                if(parts.length == 2) {
                    String[] keyParts = parts[0].split("_");
                    if(keyParts.length == 2) {  // 修改为匹配"课程ID_courseGoalX"格式
                        String courseId = keyParts[0];
                        String cgType = keyParts[1];  // 直接获取courseGoal1/2/3
                        double cgValue = Double.parseDouble(parts[1]);
                        
                        // 修改SQL更新语句，更新课程目标字段
                        updateCourseGoal(conn, courseId, cgType, cgValue);
                    }
                }
            }
        }
    }

    private static void updateCourseGoal(Connection conn, String courseId, String cgType, double value) throws SQLException {
        String sql = "UPDATE score SET " + cgType + " = ? WHERE c_id = ?";
        try(PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setDouble(1, value);
            pstmt.setString(2, courseId);
            int rows = pstmt.executeUpdate();
            System.out.println("Updated " + rows + " rows for course " + courseId + ", " + cgType);
        }
    }
}
