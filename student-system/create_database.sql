-- 创建数据库（如果不存在则创建）
-- 字符集 utf8mb4：支持所有Unicode字符，包括emoji
-- 排序规则 utf8mb4_unicode_ci：大小写不敏感，通用场景兼容性好
CREATE DATABASE IF NOT EXISTS mysql_student_demo 
DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 切换到该数据库，后续操作都在此库中执行
USE mysql_student_demo;