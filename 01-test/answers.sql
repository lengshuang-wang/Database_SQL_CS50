Q01. Relational Database
为什么关系型数据库通常将设备、制造商、型号、机房分别存储在不同的数据表中，而不是全部放在一张大表中？

A：便于不同数据表格建立关系，逻辑联系，单一表格的数据冗余，便于在不同的业务数据表中维护数据。

Q02. Primary Key & Foreign Key
判断以下说法是否正确，并解释原因。

编号	说法
A	PK 必须唯一 （正确）
B	FK 必须唯一（不正确，在一对多和多对多的数据关系结果中，FK可以重复）
C	一张表可以有多个 FK （正确）
D	一张表可以有两个独立的 PK （正确，PK可以用不同的字段）
E	FK 可以同时作为 PK 的组成部分 （正确）
F	FK 必须引用另一张表的主键，不能引用其他唯一键（不正确）

Q03. Cardinality
判断以下数据表之间的关系类型：1:1、1:N 或 M:N。
数据表 A	数据表 B
manufacturers	models 1:N
models	devices 1:N
locations	devices 1:N
devices	maintenance_records  M:N
engineers	devices M:N
engineers	maintenance_records M:N

Q04. Junction Table
为什么需要 device_engineers 中间关联表？

A04： 减少 device 表 和 engineers 表的数据冗余。

为什么不能简单地在 devices 表中增加一个 engineer_id 字段来实现相同的业务需求？

A： 会出现非常多的数据冗余。

判断以下记录是否允许插入，并解释原因。假设外键约束已经启用。
device_id	engineer_id
1	2  （允许，因为是 M:N 关系）
1	3 （不允许，和原始记录冲突）
2	3 （允许 因为是 M:N 关系）
99	1 （允许 因为是 M:N 关系）
3	99（允许 因为是 M:N 关系）

Q06. Subquery
解释以下运算符的区别：
WHERE id = (SELECT ...)

A： （）内 是优先计算，其只返回一个结果

WHERE id IN (SELECT ...)

A： （）内 是优先计算，返回多个结果


Q07. JOIN
解释以下连接方式的区别，以及它们如何处理无法匹配的记录。
- INNER JOIN 
A： 用第一个表 链接 第二个表，第一个表优先，要手动指定匹配字段
- LEFT JOIN
A： 用第一个表 链接 第二个表，第一个表优先，要手动指定匹配字段
- RIGHT JOIN
A： 用第二个表 链接 第一个表，第二个表优先，要手动指定匹配字段
- FULL OUTER JOIN
A： 两个表格交叉 链接，要手动指定匹配字段
- NATURAL JOIN
A： 用第一个表 链接 第二个表，自动选择一个共同的字段

Q08. Set Operations
解释 UNION、UNION ALL、INTERSECT、EXCEPT 的区别。

UNION， 并集，出重
UNION ALL，合并两个集合，不去重。
INTERSECT, 交集，去重
EXCEPT，差集，去重

同时说明集合运算与 JOIN 在数据组合方式上的本质区别。

本质差别在于 Set 为 垂直运算/  JOIN 为水平运算。

Part B — SQL 查询结果推导

R02 — Cardinality
一台 Q-SYS Core 可以包含多个网络接口，每个网络接口只能属于一台 Core。

请判断两者的关系类型，并说明 FK 应该放在哪一张表中。

这是一对多关系， FK 应该放到网络接口表中


R03 — Cardinality & Constraints（进阶题）
假设在 HKJC AV Asset Management System 中，有以下业务规则：
- 一台 Core 可以拥有多个网络接口。
- 同一台 Core 不能存在两个名称相同的网络接口。
- 不同 Core 可以拥有名称相同的网络接口，例如 LAN A。
请回答：
1. interface_name 是否可以设置为 UNIQUE？
2. core_id 是否可以设置为 UNIQUE？
3. 应该如何设计约束（Constraint），才能确保同一台 Core 不会出现两个 LAN A 接口？
这道题主要考察 Composite Unique Constraint（复合唯一约束）。