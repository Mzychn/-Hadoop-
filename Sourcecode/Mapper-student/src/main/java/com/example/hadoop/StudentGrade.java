package com.example.hadoop;

public class StudentGrade {
    private String s_id; // 学生ID
    private String c_id; // 课程ID
    private String t_id; // 教师ID
    private String s_name; // 学生名称
    private String c_name; // 课程名称
    private double finalExamScore; // 期末考试成绩
    private double experimentScore; // 实验成绩
    private double usualScore; // 平时成绩
    private double s_cg1; // 学生课程目标一
    private double s_cg2; // 学生课程目标二
    private double s_cg3; // 学生课程目标三
    private double courseGoal1; // 课程目标一
    private double courseGoal2; // 课程目标二
    private double courseGoal3; // 课程目标三

    public String getS_id() {
        return s_id;
    }

    public void setS_id(String s_id) {
        this.s_id = s_id;
    }

    public String getC_id() {
        return c_id;
    }

    public void setC_id(String c_id) {
        this.c_id = c_id;
    }

    public String getT_id() {
        return t_id;
    }

    public void setT_id(String t_id) {
        this.t_id = t_id;
    }

    public String getS_name() {
        return s_name;
    }

    public void setS_name(String s_name) {
        this.s_name = s_name;
    }

    public String getC_name() {
        return c_name;
    }

    public void setC_name(String c_name) {
        this.c_name = c_name;
    }

    public double getFinalExamScore() {
        return finalExamScore;
    }

    public void setFinalExamScore(double finalExamScore) {
        this.finalExamScore = finalExamScore;
    }

    public double getExperimentScore() {
        return experimentScore;
    }

    public void setExperimentScore(double experimentScore) {
        this.experimentScore = experimentScore;
    }

    public double getUsualScore() {
        return usualScore;
    }

    public void setUsualScore(double usualScore) {
        this.usualScore = usualScore;
    }

    public double getS_cg1() {
        return s_cg1;
    }

    public void setS_cg1(double s_cg1) {
        this.s_cg1 = s_cg1;
    }

    public double getS_cg2() {
        return s_cg2;
    }

    public void setS_cg2(double s_cg2) {
        this.s_cg2 = s_cg2;
    }

    public double getS_cg3() {
        return s_cg3;
    }

    public void setS_cg3(double s_cg3) {
        this.s_cg3 = s_cg3;
    }

    public double getCourseGoal1() {
        return courseGoal1;
    }

    public void setCourseGoal1(double courseGoal1) {
        this.courseGoal1 = courseGoal1;
    }

    public double getCourseGoal2() {
        return courseGoal2;
    }

    public void setCourseGoal2(double courseGoal2) {
        this.courseGoal2 = courseGoal2;
    }

    public double getCourseGoal3() {
        return courseGoal3;
    }

    public void setCourseGoal3(double courseGoal3) {
        this.courseGoal3 = courseGoal3;
    }
}
