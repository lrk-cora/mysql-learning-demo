-- 建立三个表
-- 1. 班级表
DROP TABLE IF EXISTS class;
CREATE TABLE class (
    class_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '班级ID',
    class_name VARCHAR(30) NOT NULL COMMENT '班级名称',
    teacher_name VARCHAR(20) COMMENT '班主任'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. 学生表
DROP TABLE IF EXISTS student;
CREATE TABLE student (
    stu_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '学生ID',
    stu_name VARCHAR(20) NOT NULL COMMENT '姓名',
    gender ENUM('男','女') COMMENT '性别',
    age TINYINT COMMENT '年龄',
    class_id INT COMMENT '所属班级ID',
    FOREIGN KEY (class_id) REFERENCES class(class_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. 成绩表
DROP TABLE IF EXISTS score;
CREATE TABLE score (
    score_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '成绩ID',
    stu_id INT NOT NULL COMMENT '学生ID',
    subject VARCHAR(20) NOT NULL COMMENT '科目',
    score INT COMMENT '分数',
    exam_date DATE COMMENT '考试日期',
    FOREIGN KEY (stu_id) REFERENCES student(stu_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;