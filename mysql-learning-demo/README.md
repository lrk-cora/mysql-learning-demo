# MySQL 学习练习 Demo
个人 MySQL 入门实战练习项目，基于**学生成绩管理系统**搭建，覆盖常用 SQL 语法与业务查询。

## 项目结构
```
student-system/
├── 01_create_table.sql # 建表语句（班级、学生、成绩三张表）
├── 02_insert_data.sql # 导入测试数据，含正常数据与缺考 NULL 数据
├── 03_basic_query.sql # 单表基础查询：条件、排序、分页、聚合、分组
├── 04_join_query.sql # 多表连接：内连接、左连接、右连接、自连接
├── 05_view_func.sql # 视图、常用函数、各类子查询练习
└── 06_dml_operate.sql # DML 增删改操作练习
```

## 运行环境
- MySQL 8.0 及以上
- 推荐客户端：Navicat / DBeaver / MySQL Workbench

## 运行步骤（按顺序执行）
1. 执行 `01_create_table.sql`：创建数据库与数据表
2. 执行 `02_insert_data.sql`：插入模拟测试数据
3. 依次运行其余 SQL 文件，分模块练习对应知识点

## 练习知识点
1. 建表、约束、字符集配置
2. 单表查询、条件筛选、排序、分页、去重、空值处理
3. 聚合函数、`GROUP BY` + `HAVING` 分组筛选
4. 多表关联：INNER JOIN / LEFT JOIN / RIGHT JOIN / 自连接
5. 视图、日期/字符串/条件函数、各类子查询
6. INSERT / UPDATE / DELETE 增删改操作

## 注意事项
- 执行 `UPDATE` / `DELETE` 前，建议先用 `SELECT` 核对数据，避免误操作
- 部分数据特意设置 `NULL`，用于练习缺考、空值匹配场景