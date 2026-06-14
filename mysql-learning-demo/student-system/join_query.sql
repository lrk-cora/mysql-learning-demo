-- =============================================
-- 1. INNER JOIN 内连接：只返回匹配上的数据
-- 适用场景：只需要同时存在于两张表的数据
-- =============================================

-- 1.1 查询有成绩的学生信息（无成绩的学生不显示）
SELECT 
    s.stu_name,
    c.class_name,
    sc.subject,
    sc.score
FROM student s
INNER JOIN class c ON s.class_id = c.class_id
INNER JOIN score sc ON s.stu_id = sc.stu_id;

-- 1.2 查询每个班级的平均分（只统计有成绩的学生）
SELECT 
    c.class_name,
    AVG(sc.score) AS class_avg_score
FROM class c
INNER JOIN student s ON c.class_id = s.class_id
INNER JOIN score sc ON s.stu_id = sc.stu_id
GROUP BY c.class_id, c.class_name;

-- =============================================
-- 2. LEFT JOIN 左连接：保留左表所有数据，右表匹配不到则补NULL
-- 适用场景：需要展示左表全部数据，关联表数据可有可无
-- =============================================

-- 2.1 查询所有学生及其成绩（无成绩的学生也显示）
SELECT 
    s.stu_name,
    c.class_name,
    sc.subject,
    sc.score
FROM student s
JOIN class c ON s.class_id = c.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id;

-- 2.2 查询所有班级及其学生人数（无学生的班级也显示）
SELECT 
    c.class_name,
    COUNT(s.stu_id) AS student_count
FROM class c
LEFT JOIN student s ON c.class_id = s.class_id
GROUP BY c.class_id, c.class_name;

-- 2.3 找出没有任何成绩的学生
SELECT 
    s.stu_name,
    c.class_name
FROM student s
JOIN class c ON s.class_id = c.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id
WHERE sc.score_id IS NULL;

-- =============================================
-- 3. RIGHT JOIN 右连接：保留右表所有数据，左表匹配不到则补NULL
-- 适用场景：以右表为主表查询，日常开发用得较少，通常可改为LEFT JOIN
-- =============================================

-- 3.1 等价于 2.1：查询所有成绩及对应学生（无学生的成绩数据也会显示，一般不会出现）
SELECT 
    s.stu_name,
    sc.subject,
    sc.score
FROM student s
RIGHT JOIN score sc ON s.stu_id = sc.stu_id;

-- 3.2 等价于 2.2：查询所有学生及其所属班级（无学生的班级也会显示）
SELECT 
    c.class_name,
    s.stu_name
FROM student s
RIGHT JOIN class c ON s.class_id = c.class_id;

-- =============================================
-- 4. 多表复杂连接：同时连接多张表，处理多维度关联
-- =============================================

-- 4.1 三张表全关联：学生+班级+成绩，显示完整信息
SELECT 
    s.stu_id,
    s.stu_name,
    c.class_name,
    c.teacher_name,
    sc.subject,
    sc.score,
    sc.exam_date
FROM student s
JOIN class c ON s.class_id = c.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id;

-- 4.2 统计每个班主任所带班级的平均分和学生人数
SELECT 
    c.teacher_name,
    c.class_name,
    COUNT(s.stu_id) AS student_count,
    AVG(sc.score) AS avg_score
FROM class c
LEFT JOIN student s ON c.class_id = s.class_id
LEFT JOIN score sc ON s.stu_id = sc.stu_id
GROUP BY c.class_id, c.class_name, c.teacher_name;

-- =============================================
-- 5. 自连接练习（同一张表内的关联）
-- 适用场景：表内有层级/关联关系（这里用学生表举例对比）
-- =============================================

-- 5.1 查询同班的学生对（自己不与自己配对）
SELECT 
    a.stu_name AS student1,
    b.stu_name AS student2,
    c.class_name
FROM student a
JOIN student b ON a.class_id = b.class_id AND a.stu_id < b.stu_id
JOIN class c ON a.class_id = c.class_id;