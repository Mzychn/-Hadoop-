package com.example.hadoop;
import org.apache.hadoop.io.DoubleWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Reducer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import java.io.IOException;
import java.text.DecimalFormat;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

public class GradeAnalysisReducer extends Reducer<Text, DoubleWritable, Text, DoubleWritable> {
    private static final Logger logger = LoggerFactory.getLogger(GradeAnalysisReducer.class);
    private Map<String, Double> sumGrades = new HashMap<>();
    private Map<String, Integer> countGrades = new HashMap<>();
    private DecimalFormat decimalFormat = new DecimalFormat("#.00");
    private Set<String> emittedCourses = new HashSet<>();

    @Override
    protected void reduce(Text key, Iterable<DoubleWritable> values, Context context) 
        throws IOException, InterruptedException {
        // 保留原有计算逻辑
        double sum = 0;
        int count = 0;
        for (DoubleWritable val : values) {
            sum += val.get();
            count++;
        }
        if (count > 0) {
            sumGrades.put(key.toString(), sumGrades.getOrDefault(key.toString(), 0.0) + sum);
            countGrades.put(key.toString(), countGrades.getOrDefault(key.toString(), 0) + count);
        } else {
            logger.warn("No grades found for course: {}", key.toString());
        }
    }

    @Override
    protected void cleanup(Context context) throws IOException, InterruptedException {
        // 添加按学生学号计算课程目标
        // 直接从sumGrades获取每个学生的原始成绩数据
        Map<String, Map<String, Double>> studentScores = new HashMap<>();
        for (Map.Entry<String, Double> entry : sumGrades.entrySet()) {
            String[] parts = entry.getKey().split("_");
            if (parts.length == 2) {
                String studentId = parts[0];
                String examType = parts[1];
                if (!studentScores.containsKey(studentId)) {
                    studentScores.put(studentId, new HashMap<>());
                }
                // 直接使用原始分数
                studentScores.get(studentId).put(examType + "Score", entry.getValue());
            }
        }


        // 按课程ID分组计算课程目标
        Map<String, Map<String, Double>> courseScores = new HashMap<>();
        for (Map.Entry<String, Double> entry : sumGrades.entrySet()) {
            String[] parts = entry.getKey().split("_");
            if (parts.length == 3) {  // 格式是学生ID_课程ID_考试类型
                String courseId = parts[1];
                String examType = parts[2];
                
                if (!courseScores.containsKey(courseId)) {
                    courseScores.put(courseId, new HashMap<>());
                }
                courseScores.get(courseId).put(examType + "Score", entry.getValue());
            }
        }


        // 按学生ID和课程ID分组计算课程目标
        // 使用TreeMap按学生ID自动排序
        Map<String, Map<String, Map<String, Double>>> studentCourseScores = new TreeMap<>();
        for (Map.Entry<String, Double> entry : sumGrades.entrySet()) {
            String[] parts = entry.getKey().split("_");
            if (parts.length == 3) {
                String studentId = parts[0];
                String courseId = parts[1];
                String examType = parts[2];
                
                if (!studentCourseScores.containsKey(studentId)) {
// 导入 TreeMap 类
// 修正代码，确保 TreeMap 可用
                studentCourseScores.put(studentId, new TreeMap<>());
                }
                if (!studentCourseScores.get(studentId).containsKey(courseId)) {
                    studentCourseScores.get(studentId).put(courseId, new TreeMap<>());
                }
                studentCourseScores.get(studentId).get(courseId).put(examType + "Score", entry.getValue());
            }
        }

        // 输出每个学生在每个课程上的课程目标
        for (Map.Entry<String, Map<String, Map<String, Double>>> studentEntry : studentCourseScores.entrySet()) {
            String studentId = studentEntry.getKey();
// 为避免变量名重复，将变量名改为 studentCourseScoresMap
            Map<String, Map<String, Double>> studentCourseScoresMap = studentEntry.getValue();
            
            for (Map.Entry<String, Map<String, Double>> courseEntry : studentCourseScoresMap.entrySet()) {
                String courseId = courseEntry.getKey();
                Map<String, Double> scores = courseEntry.getValue();
                
                if (scores.containsKey("finalExamScore") && 
                    scores.containsKey("experimentScore") && 
                    scores.containsKey("usualScore")) {
                    
                    double finalExamScore = scores.get("finalExamScore");
                    double experimentScore = scores.get("experimentScore");
                    double usualScore = scores.get("usualScore");
                    
                    double s_cg1 = (finalExamScore * 0.7 + experimentScore * 0.2 + usualScore * 0.1) / (80 * 0.7 + 20 * 0.2 + 10 * 0.1);
                    double s_cg2 = (finalExamScore * 0.6 + experimentScore * 0.2 + usualScore * 0.2) / (80 * 0.6 + 20 * 0.2 + 10 * 0.2);
                    double s_cg3 = (experimentScore * 0.9 + usualScore * 0.1) / (20 * 0.9 + 10 * 0.1);

                    String outputKey1 = studentId + "_" + courseId + "_s_cg1";
                    String outputKey2 = studentId + "_" + courseId + "_s_cg2";
                    String outputKey3 = studentId + "_" + courseId + "_s_cg3";

                    if (!emittedCourses.contains(outputKey1)) {
                        context.write(new Text(outputKey1), new DoubleWritable(Double.parseDouble(decimalFormat.format(s_cg1))));
                        emittedCourses.add(outputKey1);
                    }
                    if (!emittedCourses.contains(outputKey2)) {
                        context.write(new Text(outputKey2), new DoubleWritable(Double.parseDouble(decimalFormat.format(s_cg2))));
                        emittedCourses.add(outputKey2);
                    }
                    if (!emittedCourses.contains(outputKey3)) {
                        context.write(new Text(outputKey3), new DoubleWritable(Double.parseDouble(decimalFormat.format(s_cg3))));
                        emittedCourses.add(outputKey3);
                    }
                }
            }
        }
        }
    }


