/*

 一、
 题目：175 组合两个表
 链接：https://leetcode.cn/problems/combine-two-tables/
 核心：
 - LEFT JOIN

*/

SELECT FirstName, LastName, City, State 
FROM Person
LEFT JOIN Address
ON Person.personID = Address.personID;



/*

 二、
 题目：182 查找重复的电子邮箱
 链接：https://leetcode.cn/problems/duplicate-emails/description/
 核心：
 - GROUP BY 和 HAVING
 - COUNT(*)：统计当前这个组里面一共有多少行。

*/

SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;



/*

 三、
 题目：183 从不订购的客户
 链接：https://leetcode.cn/problems/customers-who-never-order/
 核心：
 - Customers c可以重命名（给个代号）
 - IS NULL判断为NULL
 - 用o.id判断，因为o.id是Orders的主键，主键本身**不可能为 NULL**

*/

SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o
ON c.id = o.customerID
WHERE o.id IS NULL;



/*

 四、
 题目：196 删除重复的电子邮箱
 链接：https://leetcode.cn/problems/delete-duplicate-emails/
 核心：
 - 需要两个表比较（自连接），不能一个表不同行之间比较
 - `PARTITION BY email`：**按邮箱分组**，相同 email 的放在一个小组里（分区）
 - `ORDER BY id`：在同一个邮箱小组内部，按照 id 从小到大排序
 - `ROW_NUMBER()`：在组内，给每一行按顺序分配一个**连续不重复的编号 rn**

*/

-- 方法一：自连接
DELETE p1
FROM Person p1, Person p2
WHERE p1.email = p2.email
AND p1.id > p2.id;

-- 方法二：窗口函数
DELETE FROM Person
WHERE id IN (
    SELECT id 
    FROM (
        SELECT id,
        ROW_NUMBER() OVER (PARTITION BY email ORDER BY id) AS rn 
        FROM Person
    ) t
    WHERE rn > 1
);



/*

 五、
 题目：197 上升的温度
 链接：https://leetcode.cn/problems/rising-temperature/
 核心：
 - 需要两个表比较（自连接），不能一个表不同行之间比较
 - DATEDIFF(A, B) = 1表示A比B多一天

*/

-- 写法1
SELECT w1.id 
FROM Weather w1, Weather w2
WHERE DATEDIFF(w1.recordDate, w2.recordDate) = 1 
AND w1.Temperature > w2.Temperature;

-- 写法2
SELECT w1.id
FROM Weather w1
JOIN Weather w2
ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.Temperature > w2.Temperature;



/*

 六、
 题目：511 游戏玩法分析I
 链接：https://leetcode.cn/problems/game-play-analysis-i/
 核心：
 - `MIN(event_date)`：取这个玩家**最早的登录日期**

*/

SELECT player_id, MIN(event_date) first_login
FROM Activity
GROUP BY player_id;