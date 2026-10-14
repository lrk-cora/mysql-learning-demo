-- =============================================
-- 1. 视图练习
-- =============================================
-- 视图1：统计每位学生的班级和平均分（含无成绩学生）
DROP VIEW IF EXISTS view_student_avg;
CREATE VIEW view_student_avg AS
SELECT 
    s.stu_name,
    c.class_name,
    IFNULL(AVG(sc.score), 0) AS avg_score  -- 无成绩学生平均分显示为0
FROM student s
JOIN class c ON s.class_id = c.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id
GROUP BY s.stu_id, s.stu_name, c.class_name;

-- 视图2：班级平均分统计
DROP VIEW IF EXISTS view_class_avg;
CREATE VIEW view_class_avg AS
SELECT 
    c.class_name,
    COUNT(s.stu_id) AS student_count,
    AVG(sc.score) AS class_avg_score
FROM class c
LEFT JOIN student s ON c.class_id = s.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id
GROUP BY c.class_id, c.class_name;

-- =============================================
-- 2. 常用函数练习
-- =============================================
-- 日期函数：格式化考试日期，统计每个月的考试次数
SELECT 
    DATE_FORMAT(exam_date, '%Y-%m') AS exam_month,
    COUNT(*) AS exam_count
FROM score
GROUP BY exam_month;

-- 字符串函数：拼接学生姓名和班级，生成显示名
SELECT 
    CONCAT(s.stu_name, ' - ', c.class_name) AS student_display
FROM student s
JOIN class c ON s.class_id = c.class_id;

-- 条件函数：给学生分数评级（A/B/C）
SELECT 
    stu_id,
    subject,
    score,
    CASE 
        WHEN score >= 90 THEN 'A'
        WHEN score >= 80 THEN 'B'
        WHEN score >= 60 THEN 'C'
        ELSE '不及格'
    END AS grade
FROM score;

-- =============================================
-- 3. 子查询练习
-- =============================================
-- 子查询1：查询分数高于数学平均分的学生
SELECT 
    s.stu_name,
    sc.subject,
    sc.score
FROM student s
JOIN score sc ON s.stu_id = sc.stu_id
WHERE sc.subject = '数学' 
  AND sc.score > (SELECT AVG(score) FROM score WHERE subject = '数学');

-- 子查询2：查询平均分最高的学生
SELECT * 
FROM view_student_avg
WHERE avg_score = (SELECT MAX(avg_score) FROM view_student_avg);

-- 子查询3：查询有不及格科目的学生
SELECT DISTINCT s.stu_name
FROM student s
WHERE EXISTS (
    SELECT 1 FROM score sc 
    WHERE sc.stu_id = s.stu_id AND sc.score < 60
);