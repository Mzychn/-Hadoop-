package com.example.hadoop;

import org.apache.hadoop.io.DoubleWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Mapper;

import java.io.IOException;

public class GradeAnalysisMapper extends Mapper<Object, Text, Text, DoubleWritable> {
    private final DoubleWritable finalExamScore = new DoubleWritable();
    private final DoubleWritable experimentScore = new DoubleWritable();
    private final DoubleWritable usualScore = new DoubleWritable();
    private Text studentId = new Text();
    private Text courseId = new Text();  // 新增课程ID字段

    @Override
    protected void map(Object key, Text value, Context context) throws IOException, InterruptedException {
        String line = value.toString();
        String[] fields = line.split(",");
        if (fields.length >= 5) {
            try {
                studentId.set(fields[0]);
                courseId.set(fields[1]);  // 假设课程ID在第二个字段
                finalExamScore.set(Double.parseDouble(fields[4]));
                experimentScore.set(Double.parseDouble(fields[5]));
                usualScore.set(Double.parseDouble(fields[6]));

                // 修改输出键格式：学生ID_课程ID_考试类型
                context.write(new Text(fields[0] + "_" + fields[1] + "_finalExam"), finalExamScore);
                context.write(new Text(fields[0] + "_" + fields[1] + "_experiment"), experimentScore);
                context.write(new Text(fields[0] + "_" + fields[1] + "_usual"), usualScore);
            } catch (NumberFormatException e) {
                context.getCounter("GradeAnalysis", "InvalidGradeFormat").increment(1);
            }
        } else {
            context.getCounter("GradeAnalysis", "InvalidRecordFormat").increment(1);
        }
    }
}
