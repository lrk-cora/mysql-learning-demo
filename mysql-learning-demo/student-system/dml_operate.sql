-- =============================================
-- 1. INSERT 新增数据
-- =============================================
-- 新增一名学生
INSERT INTO student(stu_name, gender, age, class_id)
VALUES ('周八', '女', 18, 3);

-- 新增一条成绩记录
INSERT INTO score(stu_id, subject, score, exam_date)
VALUES (6, '英语', 88, '2026-06-01');

-- =============================================
-- 2. UPDATE 修改数据
-- =============================================
-- 修改某学生的数学成绩（先核对再修改）
SELECT * FROM score WHERE stu_id = 1 AND subject = '数学';

UPDATE score 
SET score = 95 
WHERE stu_id = 1 AND subject = '数学';

-- 批量更新：将所有缺考分数设为0
UPDATE score 
SET score = 0 
WHERE score IS NULL;

-- =============================================
-- 3. DELETE 删除数据
-- =============================================
-- 删除一条成绩记录（先核对再删除）
SELECT * FROM score WHERE score_id = 7;

DELETE FROM score WHERE score_id = 7;

-- 删除无成绩的学生
DELETE FROM student 
WHERE stu_id NOT IN (SELECT DISTINCT stu_id FROM score);