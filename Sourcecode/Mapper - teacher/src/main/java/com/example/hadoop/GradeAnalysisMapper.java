package com.example.hadoop;

import org.apache.hadoop.io.DoubleWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Mapper;

import java.io.IOException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class GradeAnalysisMapper extends Mapper<Object, Text, Text, DoubleWritable> {
// 导入日志相关类
private static final Logger logger = LoggerFactory.getLogger(GradeAnalysisMapper.class);
    private final DoubleWritable finalExamScore = new DoubleWritable();
    private final DoubleWritable experimentScore = new DoubleWritable();
    private final DoubleWritable usualScore = new DoubleWritable();
    private Text studentId = new Text();
    private Text courseId = new Text();  // 新增课程ID字段

    @Override
    protected void map(Object key, Text value, Context context) throws IOException, InterruptedException {
        logger.info("Processing input record: {}", value.toString());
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
                logger.debug("Emitting record - Key: {}, Value: {}", 
                    fields[0] + "_" + fields[1] + "_finalExam", fields[4]);
            } catch (NumberFormatException e) {
                logger.error("Invalid grade format in record: {}", value.toString(), e);
                context.getCounter("GradeAnalysis", "InvalidGradeFormat").increment(1);
            }
        } else {
            logger.warn("Invalid record format: {}", value.toString());
            context.getCounter("GradeAnalysis", "InvalidRecordFormat").increment(1);
        }
    }
}
