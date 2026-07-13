vue/*
 Navicat Premium Data Transfer

 Source Server         : 本地MySQL
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3306
 Source Schema         : course

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 23/02/2025 14:08:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for rc_admin
-- ----------------------------
DROP TABLE IF EXISTS `rc_admin`;
CREATE TABLE `rc_admin`  (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `admin_username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `admin_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `admin_privilege` int NOT NULL,
  PRIMARY KEY (`admin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_admin
-- ----------------------------
INSERT INTO `rc_admin` VALUES (1, 'admin', '4c4b3a5ca87cfb49b49bdbb83e86bffb', 255);

-- ----------------------------
-- Table structure for rc_class
-- ----------------------------
DROP TABLE IF EXISTS `rc_class`;
CREATE TABLE `rc_class`  (
  `class_id` int NOT NULL AUTO_INCREMENT,
  `class_major_id` int NOT NULL,
  `class_grade` int NOT NULL,
  `class_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`class_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_class
-- ----------------------------
INSERT INTO `rc_class` VALUES (1, 1, 2021, '软件工程1班');
INSERT INTO `rc_class` VALUES (2, 1, 2021, '软件工程2班');
INSERT INTO `rc_class` VALUES (3, 1, 2021, '软件工程3班');
INSERT INTO `rc_class` VALUES (4, 2, 2021, '计算机科学与技术1班');
INSERT INTO `rc_class` VALUES (5, 2, 2021, '计算机科学与技术2班');
INSERT INTO `rc_class` VALUES (6, 2, 2021, '计算机科学与技术3班');
INSERT INTO `rc_class` VALUES (7, 3, 2021, '网络工程1班');
INSERT INTO `rc_class` VALUES (8, 3, 2021, '网络工程2班');
INSERT INTO `rc_class` VALUES (9, 3, 2021, '网络工程3班');
INSERT INTO `rc_class` VALUES (10, 13, 2019, '经济与管理1班');

-- ----------------------------
-- Table structure for rc_course
-- ----------------------------
DROP TABLE IF EXISTS `rc_course`;
CREATE TABLE `rc_course`  (
  `course_id` int NOT NULL AUTO_INCREMENT,
  `course_teacher_id` int NOT NULL,
  `course_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `course_grade` int NOT NULL,
  `course_time` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `course_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `course_credit` int NOT NULL,
  `course_selected_count` int NULL DEFAULT 0,
  `course_max_size` int NOT NULL,
  `course_exam_date` datetime NULL DEFAULT NULL,
  `course_exam_location` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`course_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_course
-- ----------------------------
INSERT INTO `rc_course` VALUES (1, 5, '计算机网络', 2021, '2-1-2', '第一教学楼101', 2, 3, 50, NULL, '实验楼101');
INSERT INTO `rc_course` VALUES (2, 1, '计算机组成原理', 2021, '1-3-2', '第一教学楼201', 2, 7, 50, '2024-12-17 16:00:00', '实验楼201');
INSERT INTO `rc_course` VALUES (3, 3, '经济与管理', 2019, '2-2-2', '经管楼301', 2, 0, 60, '2025-02-28 14:00:00', '经管楼301');

-- ----------------------------
-- Table structure for rc_department
-- ----------------------------
DROP TABLE IF EXISTS `rc_department`;
CREATE TABLE `rc_department`  (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`department_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_department
-- ----------------------------
INSERT INTO `rc_department` VALUES (1, '计算机学院');
INSERT INTO `rc_department` VALUES (2, '外国语学院');
INSERT INTO `rc_department` VALUES (3, '商学院');

-- ----------------------------
-- Table structure for rc_major
-- ----------------------------
DROP TABLE IF EXISTS `rc_major`;
CREATE TABLE `rc_major`  (
  `major_id` int NOT NULL AUTO_INCREMENT,
  `major_department_id` int NOT NULL,
  `major_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`major_id`) USING BTREE,
  INDEX `major_department_id`(`major_department_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_major
-- ----------------------------
INSERT INTO `rc_major` VALUES (1, 1, '软件工程');
INSERT INTO `rc_major` VALUES (2, 1, '计算机科学与技术');
INSERT INTO `rc_major` VALUES (3, 1, '网络工程');
INSERT INTO `rc_major` VALUES (4, 1, '信息管理与信息系统');
INSERT INTO `rc_major` VALUES (5, 2, '英语');
INSERT INTO `rc_major` VALUES (6, 2, '日语');
INSERT INTO `rc_major` VALUES (7, 2, '法语');
INSERT INTO `rc_major` VALUES (8, 2, '朝鲜语');
INSERT INTO `rc_major` VALUES (9, 2, '俄语');
INSERT INTO `rc_major` VALUES (10, 3, '工商管理');
INSERT INTO `rc_major` VALUES (11, 3, '市场营销');
INSERT INTO `rc_major` VALUES (12, 3, '会计学');
INSERT INTO `rc_major` VALUES (13, 3, '财务管理');
INSERT INTO `rc_major` VALUES (14, 3, '人力资源管理');

-- ----------------------------
-- Table structure for rc_semester
-- ----------------------------
DROP TABLE IF EXISTS `rc_semester`;
CREATE TABLE `rc_semester`  (
  `semester_id` int NOT NULL AUTO_INCREMENT,
  `semester_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学期',
  PRIMARY KEY (`semester_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_semester
-- ----------------------------
INSERT INTO `rc_semester` VALUES (1, '22春');
INSERT INTO `rc_semester` VALUES (2, '22秋');

-- ----------------------------
-- Table structure for rc_status
-- ----------------------------
DROP TABLE IF EXISTS `rc_status`;
CREATE TABLE `rc_status`  (
  `student` varchar(6) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `teacher` varchar(6) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_status
-- ----------------------------
INSERT INTO `rc_status` VALUES ('1', '1');

-- ----------------------------
-- Table structure for rc_student
-- ----------------------------
DROP TABLE IF EXISTS `rc_student`;
CREATE TABLE `rc_student`  (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `student_class_id` int NOT NULL,
  `student_number` char(12) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `student_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `student_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `student_email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `student_birthday` date NULL DEFAULT NULL,
  `student_sex` tinyint NOT NULL,
  `student_last_login_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`student_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_student
-- ----------------------------
INSERT INTO `rc_student` VALUES (1, 1, '202109010101', '张三', '4c4b3a5ca87cfb49b49bdbb83e86bffb', '123456789@qq.com', '1999-12-31', 1, '2025-02-23 14:02:13');
INSERT INTO `rc_student` VALUES (2, 1, '202109010102', '李四', '4c4b3a5ca87cfb49b49bdbb83e86bffb', NULL, NULL, 1, '2025-02-23 13:48:11');
INSERT INTO `rc_student` VALUES (3, 1, '202109010103', '王五', '4c4b3a5ca87cfb49b49bdbb83e86bffb', NULL, NULL, 0, '2025-02-23 11:58:17');
INSERT INTO `rc_student` VALUES (4, 1, '202109010104', '张四', '4c4b3a5ca87cfb49b49bdbb83e86bffb', NULL, NULL, 1, NULL);
INSERT INTO `rc_student` VALUES (5, 1, '202109010105', '王一', '4c4b3a5ca87cfb49b49bdbb83e86bffb', NULL, NULL, 0, NULL);
INSERT INTO `rc_student` VALUES (6, 10, '202109010106', '赵六', '4c4b3a5ca87cfb49b49bdbb83e86bffb', NULL, '2025-02-22', 0, '2025-02-23 14:00:26');

-- ----------------------------
-- Table structure for rc_student_course
-- ----------------------------
DROP TABLE IF EXISTS `rc_student_course`;
CREATE TABLE `rc_student_course`  (
  `sc_id` int NOT NULL AUTO_INCREMENT,
  `sc_student_id` int NOT NULL,
  `sc_course_id` int NOT NULL,
  `sc_daily_score` int NULL DEFAULT NULL,
  `sc_exam_score` int NULL DEFAULT NULL,
  `sc_score` int NULL DEFAULT NULL,
  `sc_grade_point` double(2, 1) NULL DEFAULT NULL COMMENT '绩点',
  `sc_semester_id` int NOT NULL,
  PRIMARY KEY (`sc_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_student_course
-- ----------------------------
INSERT INTO `rc_student_course` VALUES (1, 1, 1, 50, 50, 100, 4.0, 0);
INSERT INTO `rc_student_course` VALUES (9, 1, 2, 10, 70, 80, 3.0, 1);
INSERT INTO `rc_student_course` VALUES (11, 2, 2, 10, 85, 95, 4.0, 1);
INSERT INTO `rc_student_course` VALUES (12, 2, 1, NULL, NULL, NULL, NULL, 1);
INSERT INTO `rc_student_course` VALUES (13, 3, 1, NULL, NULL, NULL, NULL, 1);
INSERT INTO `rc_student_course` VALUES (15, 3, 2, NULL, NULL, NULL, NULL, 1);

-- ----------------------------
-- Table structure for rc_teacher
-- ----------------------------
DROP TABLE IF EXISTS `rc_teacher`;
CREATE TABLE `rc_teacher`  (
  `teacher_id` int NOT NULL AUTO_INCREMENT,
  `teacher_department_id` int NOT NULL,
  `teacher_number` char(12) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `teacher_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `teacher_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`teacher_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of rc_teacher
-- ----------------------------
INSERT INTO `rc_teacher` VALUES (1, 1, '202100000001', '王老师', '4c4b3a5ca87cfb49b49bdbb83e86bffb');
INSERT INTO `rc_teacher` VALUES (2, 2, '202100000002', '张老师', '4c4b3a5ca87cfb49b49bdbb83e86bffb');
INSERT INTO `rc_teacher` VALUES (3, 3, '202100000003', '田老师', '4c4b3a5ca87cfb49b49bdbb83e86bffb');
INSERT INTO `rc_teacher` VALUES (4, 1, '202100000004', '陈老师', '4c4b3a5ca87cfb49b49bdbb83e86bffb');
INSERT INTO `rc_teacher` VALUES (5, 1, '202100000005', '李老师', '4c4b3a5ca87cfb49b49bdbb83e86bffb');

-- ----------------------------
-- Procedure structure for CalculateStudentGPA
-- ----------------------------
DROP PROCEDURE IF EXISTS `CalculateStudentGPA`;
delimiter ;;
CREATE PROCEDURE `CalculateStudentGPA`(IN student_id INT, OUT gpa DOUBLE)
BEGIN
    -- 声明变量用于存储总学分绩点和总学分
    DECLARE total_credit_points DOUBLE DEFAULT 0;
    DECLARE total_credits INT DEFAULT 0;

    -- 计算总学分绩点和总学分
    SELECT 
        SUM(rsc.sc_grade_point * rc.course_credit),
        SUM(rc.course_credit)
    INTO 
        total_credit_points,
        total_credits
    FROM 
        rc_student_course rsc
    JOIN 
        rc_course rc ON rsc.sc_course_id = rc.course_id
    WHERE 
        rsc.sc_student_id = student_id;

    -- 计算总均绩点
    IF total_credits > 0 THEN
        SET gpa = total_credit_points / total_credits;
    ELSE
        SET gpa = 0;
    END IF;
		
		SELECT IFNULL(gpa,0);
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
