package com.example.service;

import com.example.hadoop.StudentGrade;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.FileSystem;
import org.apache.hadoop.fs.Path;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class HdfsToMysqlService {

    private static final Logger logger = LoggerFactory.getLogger(HdfsToMysqlService.class);

    private static final String DB_URL = "jdbc:mysql://192.168.43.186:3306/course?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC&useSSL=false";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "000000";
    private static final String DB_DRIVER = "com.mysql.jdbc.Driver";

    public void importDataFromHdfsToMysql(String hdfsFilePath) throws IOException {
        Configuration conf = new Configuration();
        conf.set("fs.defaultFS", "hdfs://Hadoop:9000");
        try (FileSystem fs = FileSystem.get(conf);
             BufferedReader br = new BufferedReader(new InputStreamReader(fs.open(new Path(hdfsFilePath))));
             Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

            String line;
            boolean isHeader = true;
            while ((line = br.readLine()) != null) {
                if (isHeader) {
                    isHeader = false;
                    continue;
                }
                String[] fields = line.split(",");
                if (fields.length >= 9) {
                    try {
                        StudentGrade grade = new StudentGrade();
                        grade.setS_id(fields[0]);
                        grade.setFinalExamScore(Double.parseDouble(fields[5]));
                        grade.setExperimentScore(Double.parseDouble(fields[6]));
                        grade.setUsualScore(Double.parseDouble(fields[7]));

                        if (!isGradeExists(conn, grade.getS_id())) {
                            insertGrade(conn, grade);
                        }
                    } catch (NumberFormatException | SQLException e) {
                        logger.error("Error processing record: {}", line, e);
                    }
                }
            }
        } catch (SQLException e) {
            logger.error("Database connection error", e);
        }
    }

    private boolean isGradeExists(Connection conn, String sId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM score WHERE s_id = ? ";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, sId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    private void insertGrade(Connection conn, StudentGrade grade) throws SQLException {
        String sql = "INSERT INTO score (s_id, c_id, t_id, c_name, finalExamScore, experimentScore, usualScore, s_cg1, s_cg2, s_cg3, courseGoal1, courseGoal2, courseGoal3) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE " +
                     "c_id = VALUES(c_id), " +
                     "t_id = VALUES(t_id), " +
                     "c_name = VALUES(c_name), " +
                     "finalExamScore = VALUES(finalExamScore), " +
                     "experimentScore = VALUES(experimentScore), " +
                     "usualScore = VALUES(usualScore), " +
                     "s_cg1 = VALUES(s_cg1), " +
                     "s_cg2 = VALUES(s_cg2), " +
                     "s_cg3 = VALUES(s_cg3)";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, grade.getS_id());
            pstmt.setString(2, grade.getC_id());
            pstmt.setString(3, grade.getT_id());
            pstmt.setString(4, grade.getC_name());
            pstmt.setDouble(5, grade.getFinalExamScore());
            pstmt.setDouble(6, grade.getExperimentScore());
            pstmt.setDouble(7, grade.getUsualScore());
            pstmt.setDouble(8, grade.getS_cg1());
            pstmt.setDouble(9, grade.getS_cg2());
            pstmt.setDouble(10, grade.getS_cg3());
            pstmt.setDouble(11, grade.getCourseGoal1());
            pstmt.setDouble(12, grade.getCourseGoal2());
            pstmt.setDouble(13, grade.getCourseGoal3());
            pstmt.executeUpdate();
        }
    }
}
