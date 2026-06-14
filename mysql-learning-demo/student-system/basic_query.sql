-- =============================================
-- 1. 基础查询：查询指定字段、查询所有字段
-- =============================================
-- 查询学生表所有字段
SELECT * FROM student;

-- 只查询学生姓名、性别、年龄（指定字段）
SELECT stu_name, gender, age FROM student;

-- 字段别名展示，优化结果可读性
SELECT stu_name AS 姓名, gender AS 性别, age AS 年龄 FROM student;

-- =============================================
-- 2. 条件查询 WHERE：等值、范围、模糊查询
-- =============================================
-- 2.1 等值查询：查询所有女学生
SELECT * FROM student WHERE gender = '女';

-- 2.2 范围查询 BETWEEN ... AND：查询年龄在16~17岁的学生
SELECT * FROM student WHERE age BETWEEN 16 AND 17;

-- 2.3 多条件 AND：查询16岁的女学生
SELECT * FROM student WHERE age = 16 AND gender = '女';

-- 2.4 多条件 OR：查询年龄16岁 或 年龄18岁的学生
SELECT * FROM student WHERE age = 16 OR age = 18;

-- 2.5 IN 集合查询：查询指定班级ID的学生
SELECT * FROM student WHERE class_id IN (1, 3);

-- 2.6 模糊查询 LIKE：查询姓名包含"张"的学生
SELECT * FROM student WHERE stu_name LIKE '%张%';

-- =============================================
-- 3. 空值/非空判断：IS NULL / IS NOT NULL
-- 专门练习缺考场景（分数为NULL）
-- =============================================
-- 查询缺考学生（分数为空）
SELECT * FROM score WHERE score IS NULL;

-- 查询正常参加考试的学生（分数不为空）
SELECT * FROM score WHERE score IS NOT NULL;

-- =============================================
-- 4. 排序 ORDER BY：升序、降序、多字段排序
-- =============================================
-- 单字段排序：分数从高到低（降序 DESC）
SELECT * FROM score WHERE score IS NOT NULL ORDER BY score DESC;

-- 单字段排序：年龄从小到大（升序 ASC，默认可省略）
SELECT * FROM student ORDER BY age ASC;

-- 多字段排序：先按班级升序，同班级再按年龄降序
SELECT * FROM student ORDER BY class_id, age DESC;

-- =============================================
-- 5. 分页 LIMIT：限制查询行数，开发高频用法
-- 语法：LIMIT 起始索引, 条数
-- =============================================
-- 查询前3条学生数据
SELECT * FROM student LIMIT 3;

-- 分页：从第2条开始，查询2条数据
SELECT * FROM student LIMIT 1, 2;

-- 数学成绩排名前3的学生
SELECT stu_id, subject, score 
FROM score 
WHERE subject = '数学' AND score IS NOT NULL
ORDER BY score DESC
LIMIT 3;

-- =============================================
-- 6. 去重 DISTINCT：剔除重复数据
-- =============================================
-- 查询所有出现过的考试科目（去重）
SELECT DISTINCT subject FROM score;

-- 查询所有学生所在的班级ID（去重）
SELECT DISTINCT class_id FROM student;

-- =============================================
-- 7. 基础聚合函数：COUNT / SUM / AVG / MAX / MIN
-- 单独使用聚合，不分组
-- =============================================
-- 统计学生总人数
SELECT COUNT(stu_id) AS 学生总人数 FROM student;

-- 统计有效考试成绩总数（排除缺考NULL）
SELECT COUNT(score) AS 有效成绩数 FROM score;

-- 计算全体学生数学总分、平均分、最高分、最低分
SELECT 
  SUM(score) AS 数学总分,
  AVG(score) AS 数学平均分,
  MAX(score) AS 数学最高分,
  MIN(score) AS 数学最低分
FROM score
WHERE subject = '数学';

-- =============================================
-- 8. 分组查询 GROUP BY + HAVING
-- WHERE：分组前筛选；HAVING：分组后筛选
-- =============================================
-- 按班级分组，统计每个班级的学生人数
SELECT class_id, COUNT(stu_id) AS 班级人数
FROM student
GROUP BY class_id;

-- 按科目分组，统计每科平均分
SELECT subject, AVG(score) AS 科目平均分
FROM score
GROUP BY subject;

-- 分组后筛选：查询平均分大于80分的科目（HAVING）
SELECT subject, AVG(score) AS 科目平均分
FROM score
GROUP BY subject
HAVING AVG(score) > 80;