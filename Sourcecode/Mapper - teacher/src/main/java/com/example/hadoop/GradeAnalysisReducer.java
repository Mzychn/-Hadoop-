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
    protected void reduce(Text key, Iterable<DoubleWritable> values, Context context) throws IOException, InterruptedException {
        logger.info("Processing key: {}", key.toString());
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
        logger.info("Cleanup started");
        // 使用TreeMap按课程ID自动排序
        Map<String, Map<String, Double>> courseAverages = new TreeMap<>();
        
        // 计算各科平均成绩
        for (Map.Entry<String, Double> entry : sumGrades.entrySet()) {
            String key = entry.getKey();
            String[] parts = key.split("_");
            if (parts.length == 3) {  // 修改为匹配"课程ID_考试类型"格式
                String courseId = parts[1];
                String examType = parts[2];
                double sum = entry.getValue();
                int count = countGrades.get(key);
                double average = sum / count;
                
                if (!courseAverages.containsKey(courseId)) {
                    courseAverages.put(courseId, new HashMap<>());
                }
                courseAverages.get(courseId).put(examType + "Score", 
                    Double.parseDouble(decimalFormat.format(average)));
            }
        }
        
        // 计算并输出每个课程的课程目标
        for (Map.Entry<String, Map<String, Double>> entry : courseAverages.entrySet()) {
            String courseId = entry.getKey();
            Map<String, Double> scores = entry.getValue();
            
            if (scores.containsKey("finalExamScore") &&
                scores.containsKey("experimentScore") &&
                scores.containsKey("usualScore")) {
                
                double finalExam = scores.get("finalExamScore");
                double experiment = scores.get("experimentScore");
                double usual = scores.get("usualScore");
                
                // 计算课程目标
                double course1 = (finalExam * 0.7 + experiment * 0.2 + usual * 0.1) / 
                               (80 * 0.7 + 20 * 0.2 + 10 * 0.1);
                double course2 = (finalExam * 0.6 + experiment * 0.2 + usual * 0.2) / 
                               (80 * 0.6 + 20 * 0.2 + 10 * 0.2);
                double course3 = (experiment * 0.9 + usual * 0.1) / 
                               (20 * 0.9 + 10 * 0.1);
                
                // 输出结果（已按课程ID排序）
                context.write(new Text(courseId + "_courseGoal1"), 
                    new DoubleWritable(Double.parseDouble(decimalFormat.format(course1))));
                context.write(new Text(courseId + "_courseGoal2"), 
                    new DoubleWritable(Double.parseDouble(decimalFormat.format(course2))));
                context.write(new Text(courseId + "_courseGoal3"), 
                    new DoubleWritable(Double.parseDouble(decimalFormat.format(course3))));
            }
        }
    }
}
