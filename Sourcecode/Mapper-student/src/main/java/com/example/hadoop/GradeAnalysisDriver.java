package com.example.hadoop;

import com.example.service.HdfsToMysqlService;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.DoubleWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;
import org.apache.hadoop.fs.FileSystem;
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

        // 手动创建 HdfsToMysqlService 实例
        HdfsToMysqlService hdfsToMysqlService = new HdfsToMysqlService();

        // 导入 HDFS 数据到 MySQL
        hdfsToMysqlService.importDataFromHdfsToMysql(args[0]);

        Configuration conf = new Configuration();
        Job job = Job.getInstance(conf, "Grade Analysis");
        job.setJarByClass(GradeAnalysisDriver.class);

        job.setMapperClass(GradeAnalysisMapper.class);
        job.setReducerClass(GradeAnalysisReducer.class);

        job.setOutputKeyClass(Text.class);
        job.setOutputValueClass(DoubleWritable.class);

        FileInputFormat.addInputPath(job, new Path(args[0]));
        FileOutputFormat.setOutputPath(job, new Path(args[1]));

        // 运行MapReduce作业
        boolean jobSuccess = job.waitForCompletion(true);
        
        if(jobSuccess) {
            conf.set("fs.defaultFS", "hdfs://Hadoop:9000");
            FileSystem fs = FileSystem.get(conf);
            
            try(BufferedReader br = new BufferedReader(new InputStreamReader(fs.open(new Path(args[1] + "/part-r-00000"))));
                Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                
                String line;
                while((line = br.readLine()) != null) {
                    String[] parts = line.split("\t");
                    if(parts.length == 2) {
                        String[] keyParts = parts[0].split("_");
                        if(keyParts.length >= 3) { // 修改条件判断
                            String studentId = keyParts[0];
                            String courseId = keyParts[1];
                            // 获取剩余部分作为完整cgType
                            String cgType = parts[0].substring(studentId.length() + courseId.length() + 2); 
                            double cgValue = Double.parseDouble(parts[1]);
                            
                            // 更新数据库
                            updateCourseGoal(conn, studentId, courseId, cgType, cgValue);
                        }
                    }
                }
            } catch (SQLException e) {
                System.err.println("Database connection error: " + e.getMessage());
                System.exit(1);
            }
        }
        
        System.exit(jobSuccess ? 0 : 1);
    }

    private static void updateCourseGoal(Connection conn, String studentId, String courseId, String cgType, double value) throws SQLException {
        try {
            System.out.println("准备更新: 学生ID=" + studentId + ", 课程ID=" + courseId + ", 类型=" + cgType + ", 值=" + value);
            String sql = "UPDATE score SET " + cgType + " = ? WHERE s_id = ? AND c_id = ?";
            try(PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setDouble(1, value);
                pstmt.setString(2, studentId);
                pstmt.setString(3, courseId);
                int rows = pstmt.executeUpdate();
                System.out.println("更新了 " + rows + " 行记录");
            }
        } catch (SQLException e) {
            System.err.println("更新数据库时出错: " + e.getMessage());
            throw e;
        }
    }
}
