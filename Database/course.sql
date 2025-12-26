/*
 Navicat Premium Data Transfer

 Source Server         : hadoop
 Source Server Type    : MySQL
 Source Server Version : 50728
 Source Host           : 192.168.43.186:3306
 Source Schema         : course

 Target Server Type    : MySQL
 Target Server Version : 50728
 File Encoding         : 65001

 Date: 08/06/2025 23:34:30
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `a_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `a_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`a_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES ('admin', '123456');

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `c_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `t_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_room` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_point` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`c_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES ('C01', 'T001', 'C', '001C', '1-8周', 3);
INSERT INTO `course` VALUES ('C02', 'T001', 'Java', '001J', '1-8周', 2);
INSERT INTO `course` VALUES ('C03', 'T001', 'Python', '001P', '9-16周', 3);
INSERT INTO `course` VALUES ('C04', 'T004', '大数据技术', '001D', '9-16周', 4);
INSERT INTO `course` VALUES ('C05', 'T005', '数据处理', '001E', '9-16周', 2);

-- ----------------------------
-- Table structure for score
-- ----------------------------
DROP TABLE IF EXISTS `score`;
CREATE TABLE `score`  (
  `s_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `t_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `finalExamScore` double(5, 2) NULL DEFAULT NULL,
  `experimentScore` double(5, 2) NULL DEFAULT NULL,
  `usualScore` double(5, 2) NULL DEFAULT NULL,
  `s_cg1` double(10, 2) NULL DEFAULT NULL,
  `s_cg2` double(10, 2) NULL DEFAULT NULL,
  `s_cg3` double(10, 2) NULL DEFAULT NULL,
  `courseGoal1` double(5, 2) NULL DEFAULT NULL,
  `courseGoal2` double(5, 2) NULL DEFAULT NULL,
  `courseGoal3` double(5, 2) NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of score
-- ----------------------------
INSERT INTO `score` VALUES ('S01', 'C01', 'T001', 'C', 53.00, 63.39, 57.94, 0.91, 1.04, 3.31, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S01', 'C02', 'T001', 'Java', 99.55, 73.94, 71.03, 1.50, 1.64, 3.88, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S01', 'C03', 'T001', 'Python', 83.35, 53.65, 68.21, 1.24, 1.38, 2.90, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S01', 'C04', 'T004', '大数据技术', 80.11, 95.90, 89.16, 1.38, 1.58, 5.01, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S01', 'C05', 'T005', '数据处理', 58.11, 73.05, 90.95, 1.06, 1.25, 3.94, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S02', 'C01', 'T001', 'C', 88.09, 92.33, 97.35, 1.47, 1.68, 4.89, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S02', 'C02', 'T001', 'Java', 59.77, 56.78, 54.62, 0.96, 1.08, 2.98, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S02', 'C03', 'T001', 'Python', 52.75, 99.87, 91.11, 1.08, 1.29, 5.21, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S02', 'C04', 'T004', '大数据技术', 55.95, 56.40, 64.16, 0.93, 1.07, 3.01, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S02', 'C05', 'T005', '数据处理', 51.61, 65.55, 72.91, 0.93, 1.09, 3.49, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S03', 'C01', 'T001', 'C', 76.80, 57.30, 56.13, 1.16, 1.27, 3.01, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S03', 'C02', 'T001', 'Java', 58.72, 75.23, 50.00, 1.00, 1.12, 3.83, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S03', 'C03', 'T001', 'Python', 74.30, 71.50, 84.62, 1.23, 1.40, 3.83, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S03', 'C04', 'T004', '大数据技术', 58.57, 89.00, 69.27, 1.08, 1.24, 4.58, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S03', 'C05', 'T005', '数据处理', 79.37, 89.05, 57.12, 1.30, 1.42, 4.52, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S04', 'C01', 'T001', 'C', 92.87, 52.11, 81.96, 1.37, 1.53, 2.90, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S04', 'C02', 'T001', 'Java', 53.44, 71.35, 96.42, 1.01, 1.22, 3.89, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S04', 'C03', 'T001', 'Python', 68.05, 50.98, 50.77, 1.03, 1.13, 2.68, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S04', 'C04', 'T004', '大数据技术', 50.88, 52.12, 57.95, 0.85, 0.97, 2.77, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S04', 'C05', 'T005', '数据处理', 83.38, 93.05, 65.12, 1.37, 1.51, 4.75, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S05', 'C01', 'T001', 'C', 65.76, 63.08, 68.14, 1.07, 1.22, 3.35, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S05', 'C02', 'T001', 'Java', 51.47, 52.93, 60.23, 0.86, 0.99, 2.82, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S05', 'C03', 'T001', 'Python', 92.36, 81.13, 78.54, 1.45, 1.62, 4.26, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S05', 'C04', 'T004', '大数据技术', 99.30, 60.92, 56.66, 1.43, 1.54, 3.18, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S05', 'C05', 'T005', '数据处理', 50.57, 82.87, 62.63, 0.95, 1.10, 4.26, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S06', 'C01', 'T001', 'C', 50.78, 88.47, 90.02, 1.02, 1.23, 4.66, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S06', 'C02', 'T001', 'Java', 84.68, 53.35, 62.68, 1.25, 1.37, 2.86, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S06', 'C03', 'T001', 'Python', 53.38, 78.83, 84.04, 1.01, 1.20, 4.18, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S06', 'C04', 'T004', '大数据技术', 83.72, 66.45, 81.11, 1.31, 1.48, 3.57, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S06', 'C05', 'T005', '数据处理', 56.18, 87.59, 69.38, 1.05, 1.21, 4.51, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S07', 'C01', 'T001', 'C', 93.31, 83.32, 86.69, 1.49, 1.67, 4.40, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S07', 'C02', 'T001', 'Java', 83.47, 57.27, 85.94, 1.29, 1.46, 3.17, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S07', 'C03', 'T001', 'Python', 57.92, 81.75, 85.02, 1.07, 1.26, 4.32, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S07', 'C04', 'T004', '大数据技术', 79.83, 94.07, 80.89, 1.36, 1.53, 4.88, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S07', 'C05', 'T005', '数据处理', 72.25, 68.56, 76.04, 1.18, 1.34, 3.65, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S08', 'C01', 'T001', 'C', 79.52, 61.55, 69.18, 1.23, 1.37, 3.28, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S08', 'C02', 'T001', 'Java', 61.24, 98.68, 59.69, 1.12, 1.27, 4.99, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S08', 'C03', 'T001', 'Python', 52.40, 82.94, 57.51, 0.97, 1.10, 4.23, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S08', 'C04', 'T004', '大数据技术', 88.73, 71.11, 89.36, 1.40, 1.58, 3.84, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S08', 'C05', 'T005', '数据处理', 83.48, 99.32, 96.16, 1.44, 1.65, 5.21, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S09', 'C01', 'T001', 'C', 71.70, 86.34, 66.59, 1.22, 1.36, 4.44, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S09', 'C02', 'T001', 'Java', 73.92, 69.83, 77.38, 1.20, 1.37, 3.72, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S09', 'C03', 'T001', 'Python', 77.41, 54.91, 92.31, 1.22, 1.41, 3.09, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S09', 'C04', 'T004', '大数据技术', 96.85, 57.30, 95.94, 1.46, 1.64, 3.22, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S09', 'C05', 'T005', '数据处理', 57.80, 51.19, 82.56, 0.97, 1.14, 2.86, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S10', 'C01', 'T001', 'C', 61.62, 98.85, 59.39, 1.13, 1.27, 4.99, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S10', 'C02', 'T001', 'Java', 50.41, 73.89, 68.21, 0.93, 1.09, 3.86, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S10', 'C03', 'T001', 'Python', 69.39, 92.29, 53.30, 1.19, 1.31, 4.65, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S10', 'C04', 'T004', '大数据技术', 89.64, 88.28, 72.49, 1.44, 1.59, 4.56, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S10', 'C05', 'T005', '数据处理', 97.60, 70.56, 59.96, 1.45, 1.57, 3.66, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S11', 'C01', 'T001', 'C', 64.41, 69.80, 55.77, 1.06, 1.18, 3.60, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S11', 'C02', 'T001', 'Java', 69.44, 79.87, 91.05, 1.21, 1.40, 4.26, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S11', 'C03', 'T001', 'Python', 65.66, 55.13, 78.66, 1.06, 1.23, 3.03, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S11', 'C04', 'T004', '大数据技术', 77.92, 53.64, 84.41, 1.21, 1.38, 2.99, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S11', 'C05', 'T005', '数据处理', 61.16, 52.54, 79.22, 1.00, 1.17, 2.91, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S12', 'C01', 'T001', 'C', 72.14, 86.93, 68.26, 1.22, 1.38, 4.48, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S12', 'C02', 'T001', 'Java', 80.49, 97.68, 96.94, 1.40, 1.62, 5.14, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S12', 'C03', 'T001', 'Python', 91.66, 67.49, 62.45, 1.38, 1.50, 3.53, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S12', 'C04', 'T004', '大数据技术', 59.78, 61.55, 78.42, 1.02, 1.18, 3.33, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S12', 'C05', 'T005', '数据处理', 57.46, 52.04, 87.80, 0.97, 1.16, 2.93, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S13', 'C01', 'T001', 'C', 64.05, 69.28, 54.24, 1.05, 1.17, 3.57, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S13', 'C02', 'T001', 'Java', 63.37, 54.12, 80.48, 1.04, 1.20, 2.99, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S13', 'C03', 'T001', 'Python', 90.05, 58.80, 73.86, 1.35, 1.49, 3.17, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S13', 'C04', 'T004', '大数据技术', 92.91, 92.98, 86.17, 1.51, 1.70, 4.86, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S13', 'C05', 'T005', '数据处理', 51.90, 51.01, 99.32, 0.93, 1.13, 2.94, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S14', 'C01', 'T001', 'C', 88.26, 72.09, 95.68, 1.41, 1.60, 3.92, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S14', 'C02', 'T001', 'Java', 62.12, 73.57, 81.47, 1.09, 1.26, 3.91, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S14', 'C03', 'T001', 'Python', 86.67, 88.93, 84.62, 1.42, 1.61, 4.66, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S14', 'C04', 'T004', '大数据技术', 56.34, 77.81, 70.03, 1.02, 1.17, 4.05, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S14', 'C05', 'T005', '数据处理', 66.73, 73.57, 67.67, 1.12, 1.26, 3.84, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S15', 'C01', 'T001', 'C', 81.04, 93.61, 74.95, 1.36, 1.52, 4.83, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S15', 'C02', 'T001', 'Java', 93.92, 94.75, 92.00, 1.54, 1.74, 4.97, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S15', 'C03', 'T001', 'Python', 75.75, 52.74, 86.47, 1.18, 1.36, 2.95, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S15', 'C04', 'T004', '大数据技术', 74.11, 61.13, 83.32, 1.19, 1.36, 3.33, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S15', 'C05', 'T005', '数据处理', 83.20, 66.05, 80.67, 1.30, 1.47, 3.55, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S16', 'C01', 'T001', 'C', 66.09, 98.20, 92.74, 1.23, 1.44, 5.14, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S16', 'C02', 'T001', 'Java', 69.11, 67.31, 79.22, 1.14, 1.31, 3.61, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S16', 'C03', 'T001', 'Python', 94.16, 83.14, 83.21, 1.49, 1.66, 4.38, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S16', 'C04', 'T004', '大数据技术', 66.64, 83.56, 67.87, 1.15, 1.30, 4.32, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S16', 'C05', 'T005', '数据处理', 88.70, 89.89, 83.33, 1.45, 1.63, 4.70, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S17', 'C01', 'T001', 'C', 59.86, 59.74, 69.14, 1.00, 1.14, 3.19, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S17', 'C02', 'T001', 'Java', 66.47, 74.93, 75.23, 1.13, 1.29, 3.95, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S17', 'C03', 'T001', 'Python', 51.36, 81.12, 51.54, 0.94, 1.06, 4.11, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S17', 'C04', 'T004', '大数据技术', 64.31, 66.93, 91.74, 1.11, 1.30, 3.65, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S17', 'C05', 'T005', '数据处理', 57.88, 64.20, 97.37, 1.03, 1.24, 3.55, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S18', 'C01', 'T001', 'C', 70.24, 90.77, 93.15, 1.26, 1.46, 4.79, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S18', 'C02', 'T001', 'Java', 93.44, 87.76, 58.45, 1.46, 1.58, 4.46, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S18', 'C03', 'T001', 'Python', 78.99, 69.58, 60.92, 1.23, 1.36, 3.62, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S18', 'C04', 'T004', '大数据技术', 95.88, 96.62, 95.48, 1.57, 1.78, 5.08, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S18', 'C05', 'T005', '数据处理', 87.53, 51.22, 93.50, 1.33, 1.51, 2.92, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S19', 'C01', 'T001', 'C', 73.25, 69.68, 78.65, 1.20, 1.36, 3.71, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S19', 'C02', 'T001', 'Java', 84.20, 85.04, 72.60, 1.36, 1.52, 4.41, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S19', 'C03', 'T001', 'Python', 57.87, 71.55, 84.13, 1.04, 1.22, 3.83, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S19', 'C04', 'T004', '大数据技术', 56.03, 77.73, 70.56, 1.01, 1.17, 4.05, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S19', 'C05', 'T005', '数据处理', 69.64, 86.49, 73.55, 1.20, 1.37, 4.48, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S20', 'C01', 'T001', 'C', 61.59, 61.52, 72.82, 1.03, 1.18, 3.30, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S20', 'C02', 'T001', 'Java', 79.56, 79.36, 58.08, 1.27, 1.39, 4.06, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S20', 'C03', 'T001', 'Python', 52.35, 87.50, 80.47, 1.02, 1.20, 4.57, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S20', 'C04', 'T004', '大数据技术', 89.82, 57.69, 69.02, 1.33, 1.47, 3.10, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S20', 'C05', 'T005', '数据处理', 72.00, 52.93, 98.66, 1.16, 1.36, 3.03, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S21', 'C01', 'T001', 'C', 99.39, 67.96, 91.61, 1.51, 1.70, 3.70, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S21', 'C02', 'T001', 'Java', 54.20, 96.14, 68.12, 1.05, 1.21, 4.91, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S21', 'C03', 'T001', 'Python', 52.19, 56.57, 76.28, 0.91, 1.07, 3.08, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S21', 'C04', 'T004', '大数据技术', 61.71, 79.71, 63.40, 1.07, 1.22, 4.11, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S21', 'C05', 'T005', '数据处理', 77.89, 99.26, 62.62, 1.32, 1.47, 5.03, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S22', 'C01', 'T001', 'C', 94.60, 95.29, 92.63, 1.55, 1.75, 5.00, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S22', 'C02', 'T001', 'Java', 77.29, 58.57, 60.97, 1.18, 1.30, 3.10, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S22', 'C03', 'T001', 'Python', 79.12, 62.71, 76.21, 1.24, 1.39, 3.37, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S22', 'C04', 'T004', '大数据技术', 92.89, 85.84, 50.50, 1.43, 1.54, 4.33, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S22', 'C05', 'T005', '数据处理', 95.01, 73.55, 82.72, 1.47, 1.63, 3.92, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S23', 'C01', 'T001', 'C', 53.60, 97.40, 76.20, 1.06, 1.24, 5.01, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S23', 'C02', 'T001', 'Java', 88.80, 65.38, 60.50, 1.33, 1.45, 3.42, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S23', 'C03', 'T001', 'Python', 56.37, 50.33, 82.55, 0.95, 1.12, 2.82, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S23', 'C04', 'T004', '大数据技术', 61.78, 61.24, 70.87, 1.03, 1.18, 3.27, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S23', 'C05', 'T005', '数据处理', 70.64, 90.57, 90.93, 1.26, 1.46, 4.77, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S24', 'C01', 'T001', 'C', 57.52, 71.73, 86.10, 1.04, 1.22, 3.85, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S24', 'C02', 'T001', 'Java', 65.32, 68.30, 95.53, 1.13, 1.33, 3.74, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S24', 'C03', 'T001', 'Python', 72.76, 77.22, 67.82, 1.20, 1.35, 4.01, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S24', 'C04', 'T004', '大数据技术', 57.44, 83.73, 96.34, 1.09, 1.31, 4.47, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S24', 'C05', 'T005', '数据处理', 80.49, 63.46, 75.82, 1.26, 1.41, 3.41, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S25', 'C01', 'T001', 'C', 74.09, 70.46, 80.02, 1.21, 1.38, 3.76, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S25', 'C02', 'T001', 'Java', 88.73, 53.59, 51.78, 1.28, 1.38, 2.81, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S25', 'C03', 'T001', 'Python', 98.10, 85.19, 81.64, 1.54, 1.71, 4.47, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S25', 'C04', 'T004', '大数据技术', 52.61, 68.15, 82.90, 0.96, 1.14, 3.66, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S25', 'C05', 'T005', '数据处理', 60.06, 51.58, 77.75, 0.99, 1.15, 2.85, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S26', 'C01', 'T001', 'C', 88.04, 76.01, 65.94, 1.37, 1.50, 3.95, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S26', 'C02', 'T001', 'Java', 51.65, 60.42, 97.18, 0.95, 1.16, 3.37, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S26', 'C03', 'T001', 'Python', 54.64, 81.67, 94.42, 1.05, 1.26, 4.37, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S26', 'C04', 'T004', '大数据技术', 77.09, 52.20, 79.70, 1.19, 1.35, 2.89, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S26', 'C05', 'T005', '数据处理', 91.93, 70.55, 76.96, 1.41, 1.57, 3.75, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S27', 'C01', 'T001', 'C', 61.55, 93.72, 83.93, 1.15, 1.34, 4.88, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S27', 'C02', 'T001', 'Java', 88.48, 90.65, 87.78, 1.46, 1.64, 4.76, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S27', 'C03', 'T001', 'Python', 66.94, 71.36, 56.01, 1.09, 1.22, 3.68, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S27', 'C04', 'T004', '大数据技术', 65.94, 61.70, 60.67, 1.06, 1.19, 3.24, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S27', 'C05', 'T005', '数据处理', 68.27, 59.30, 91.72, 1.13, 1.32, 3.29, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S28', 'C01', 'T001', 'C', 95.90, 74.98, 87.19, 1.49, 1.67, 4.01, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S28', 'C02', 'T001', 'Java', 61.02, 93.52, 84.54, 1.15, 1.34, 4.87, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S28', 'C03', 'T001', 'Python', 92.16, 57.15, 59.29, 1.34, 1.46, 3.02, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S28', 'C04', 'T004', '大数据技术', 74.99, 97.07, 60.41, 1.28, 1.42, 4.92, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S28', 'C05', 'T005', '数据处理', 60.82, 72.87, 81.90, 1.07, 1.25, 3.88, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S29', 'C01', 'T001', 'C', 95.66, 86.16, 93.81, 1.53, 1.73, 4.58, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S29', 'C02', 'T001', 'Java', 60.56, 71.39, 75.28, 1.05, 1.22, 3.78, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S29', 'C03', 'T001', 'Python', 62.22, 85.25, 89.62, 1.14, 1.34, 4.51, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S29', 'C04', 'T004', '大数据技术', 92.32, 92.74, 86.74, 1.51, 1.69, 4.85, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S29', 'C05', 'T005', '数据处理', 55.50, 67.29, 69.94, 0.97, 1.12, 3.56, 1.24, 1.42, 4.57);
INSERT INTO `score` VALUES ('S30', 'C01', 'T001', 'C', 95.66, 96.54, 95.72, 1.57, 1.77, 5.08, 1.25, 1.40, 3.65);
INSERT INTO `score` VALUES ('S30', 'C02', 'T001', 'Java', 88.99, 57.80, 72.04, 1.33, 1.47, 3.12, 1.26, 1.39, 4.80);
INSERT INTO `score` VALUES ('S30', 'C03', 'T001', 'Python', 86.77, 67.74, 78.39, 1.35, 1.51, 3.62, 0.99, 1.12, 4.65);
INSERT INTO `score` VALUES ('S30', 'C04', 'T004', '大数据技术', 88.72, 58.44, 76.06, 1.33, 1.48, 3.17, 1.35, 1.53, 2.97);
INSERT INTO `score` VALUES ('S30', 'C05', 'T005', '数据处理', 54.96, 96.64, 68.29, 1.06, 1.22, 4.94, 1.24, 1.42, 4.57);

-- ----------------------------
-- Table structure for select
-- ----------------------------
DROP TABLE IF EXISTS `select`;
CREATE TABLE `select`  (
  `s_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `c_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `point` int(11) NOT NULL,
  PRIMARY KEY (`s_id`, `c_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of select
-- ----------------------------
INSERT INTO `select` VALUES ('S01', 'C01', 1);
INSERT INTO `select` VALUES ('S01', 'C02', 1);
INSERT INTO `select` VALUES ('S01', 'C03', 1);
INSERT INTO `select` VALUES ('S01', 'C04', 1);
INSERT INTO `select` VALUES ('S01', 'C05', 1);
INSERT INTO `select` VALUES ('S02', 'C02', 100);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `s_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `s_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `s_password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `s_sex` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `s_major` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `s_point` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`s_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES ('S01', '张三', '123456', '男', '数据科学与大数据技术', 195);
INSERT INTO `student` VALUES ('S02', '李四', '654321', '女', '软件工程', 80);
INSERT INTO `student` VALUES ('S03', '王五', 'abcdef', '男', '信息安全', 90);

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `t_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `t_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `t_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `t_sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `t_major` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`t_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teacher
-- ----------------------------
INSERT INTO `teacher` VALUES ('T001', '王老师', '123456', '男', '计算机科学与技术');
INSERT INTO `teacher` VALUES ('T002', '李老师', '123456', '女', '软件工程');

-- ----------------------------
-- Table structure for vcourse
-- ----------------------------
DROP TABLE IF EXISTS `vcourse`;
CREATE TABLE `vcourse`  (
  `c_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `c_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_room` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `c_point` int(11) NULL DEFAULT NULL,
  `point` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`c_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vcourse
-- ----------------------------
INSERT INTO `vcourse` VALUES ('C01', 'C', '001C', '1-8周', 3, 100);
INSERT INTO `vcourse` VALUES ('C02', 'Java', '001J', '1-8周', 2, 100);
INSERT INTO `vcourse` VALUES ('C03', 'Python', '001A', '1-8周', 3, 100);

-- ----------------------------
-- Procedure structure for InsertStudentCourseData
-- ----------------------------
DROP PROCEDURE IF EXISTS `InsertStudentCourseData`;
delimiter ;;
CREATE PROCEDURE `InsertStudentCourseData`()
BEGIN
    DECLARE student_num INT DEFAULT 1;
    DECLARE course_num INT DEFAULT 1;
    DECLARE s_id_val VARCHAR(10);
    DECLARE c_id_val VARCHAR(10);
    DECLARE c_name_val VARCHAR(50);
    DECLARE courseGoal1_val DECIMAL(5, 2);
    DECLARE courseGoal2_val DECIMAL(5, 2);
    DECLARE courseGoal3_val DECIMAL(5, 2);
    DECLARE finalExamScore_val DECIMAL(5, 2);
    DECLARE experimentScore_val DECIMAL(5, 2);
    DECLARE usualScore_val DECIMAL(5, 2);

    WHILE student_num <= 30 DO
        SET s_id_val = CONCAT('S', LPAD(student_num, 2, '0'));
        SET course_num = 1;
        WHILE course_num <= 5 DO
            SET c_id_val = CONCAT('C', LPAD(course_num, 2, '0'));
            SET c_name_val = SUBSTRING_INDEX(SUBSTRING_INDEX(@courses, ',', course_num), ',', -1);
            SET courseGoal1_val = SUBSTRING_INDEX(SUBSTRING_INDEX(@course_goals1, ',', course_num), ',', -1);
            SET courseGoal2_val = SUBSTRING_INDEX(SUBSTRING_INDEX(@course_goals2, ',', course_num), ',', -1);
            SET courseGoal3_val = SUBSTRING_INDEX(SUBSTRING_INDEX(@course_goals3, ',', course_num), ',', -1);
            SET finalExamScore_val = ROUND(RAND() * 100, 2);
            SET experimentScore_val = ROUND(RAND() * 100, 2);
            SET usualScore_val = ROUND(RAND() * 100, 2);

            INSERT INTO score (s_id, c_id, c_name, finalExamScore, experimentScore, usualScore, courseGoal1, courseGoal2, courseGoal3)
            VALUES (s_id_val, c_id_val, c_name_val, finalExamScore_val, experimentScore_val, usualScore_val, courseGoal1_val, courseGoal2_val, courseGoal3_val);

            SET course_num = course_num + 1;
        END WHILE;
        SET student_num = student_num + 1;
    END WHILE;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for UpdateRandomScores
-- ----------------------------
DROP PROCEDURE IF EXISTS `UpdateRandomScores`;
delimiter ;;
CREATE PROCEDURE `UpdateRandomScores`()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE v_s_id VARCHAR(255);
  DECLARE cur CURSOR FOR SELECT s_id FROM score;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;
  read_loop: LOOP
    FETCH cur INTO v_s_id;
    IF done THEN
      LEAVE read_loop;
    END IF;
    
    UPDATE score
    SET 
      finalExamScore = ROUND(50 + RAND() * 50, 2),  -- 保留两位小数
      experimentScore = ROUND(50 + RAND() * 50, 2),
      usualScore = ROUND(50 + RAND() * 50, 2)
    WHERE s_id = v_s_id;
  END LOOP;
  CLOSE cur;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
