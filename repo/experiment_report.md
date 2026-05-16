# 实验八 数据库综合编程 实验报告

## 一、实验目的
1. 掌握通过控件与直接编程方式建立应用界面与数据库的连接。
2. 掌握综合利用SQL语言的数据定义、查询、修改、删除等语句和各种常用函数实现数据库相关对象的创建及各种约束的实现（触发器、存储过程）。
3. 掌握在应用界面中对数据库数据进行各种操作的方法。

## 二、实验内容及步骤
### 1. **数据库连接**：使用纯 Java JDBC 方式连接 MySQL 8.0 数据库（原生 `DriverManager`，非封装框架）。，创建了 `student` (学生表), `department` (系别表), `grade` (成绩表)。
定义了主键、外键约束，并通过触发器增强了业务逻辑。

### 2. 存储过程设计
设计了 `GetStudentInfoByGender` 和 `UpdateStudentScoreAndShow` 存储过程。
- **功能**: 可以根据性别查询学生基本信息、成绩及所在系名称；也可以专门为某学生修改成绩并返回最新结果。
- **优势**: 封装了逻辑，减少了应用层与数据库的交互次数。

### 3. 触发器设计
- **trg_dept_delete / trg_dept_update**: 当系别被删除或ID修改时，自动同步至学生表（级联更新或置空），确保数据一致性。
- **trg_student_update / trg_student_delete**: 学生学号修改或删除时，成绩表自动同步，防止出现“孤儿”成绩记录。

### 4. 数据库连接实现 (JDBC) 及 项目运行 (Docker)
项目采用 **Docker** 容器化一键部署方案：
通过 `docker-compose up -d --build` 命令，将同时启动 Tomcat 容器（Java Web 应用）和 MySQL 容器。
- **连接配置**: 在 `DBUtil.java` 中实现了标准的 JDBC 连接。
- **安全加固**: 系统加入了完整的**登录验证机制**，所有受保护页面由 `AuthFilter` 进行拦截，确保只有授权管理员（默认 `admin/123456`）方可访问。

### 5. Java Web 前台界面设计 (Clean UI)
项目采用 **B/S 架构**，基于 **JSP/Servlet** 设计了现代化且简洁的前端界面：
- **高效布局**：引入侧边栏导航，支持模块快速切换。
- **现代化组件**：使用 Glassmorphism（磨砂玻璃）特效、Inter 字体系列，以及响应式卡片布局，专注于清晰的数据展示。
- **会话管理**：通过 HttpSession 维护用户登录状态，支持安全推出功能。

### 6. 测试数据生成方式
在系统第一次通过 Docker 启动时，MySQL 容器会自动加载 `db/init.sql` 脚本，自动创建 `users` 用户表并生成初始测试数据，实现了极简的“零配置”测试体验。

```sql
INSERT IGNORE INTO department (Dno, Dname) VALUES ('D01', '计算机系'), ('D02', '数学系'), ('D03', '物理系');
INSERT IGNORE INTO student (Sno, Sname, Ssex, Sage, Dno) VALUES 
('2023001', '张三', '男', 20, 'D01'),
('2023002', '李四', '女', 19, 'D02'),
('2023003', '王五', '男', 21, 'D01');
INSERT IGNORE INTO grade (Sno, Cno, Score) VALUES 
('2023001', 'C01', 85),
('2023001', 'C02', 90),
('2023002', 'C01', 78),
('2023003', 'C01', 92);
```

## 三、实验思考题
### 1. 数据库与开发工具的连接方式有哪些？
常见的连接方式包括：
- **JDBC (Java Database Connectivity)**: Java 的标准数据库连接方式。
- **ODBC (Open Database Connectivity)**: 跨语言的通用数据库访问接口。
- **ORM 框架 (如 Hibernate, MyBatis)**: 在 JDBC 基础上封装，实现对象与关系的映射。
- **特定的数据库驱动连接池 (如 HikariCP, Druid)**: 提升了短连接高频请求的性能。

### 2. 如何实现 Java 与 MySQL 的连接？
步骤如下：
1. 项目中导入 MySQL JDBC 驱动（如 `mysql-connector-java-8.0.x.jar`）。
2. 使用 `Class.forName("com.mysql.cj.jdbc.Driver")` 加载驱动类名。
3. 调用 `DriverManager.getConnection(url, user, password)` 传入含主机名及数据库名的 URL 字符串、用户名("root")以及密码("5214521")，获取 `Connection` 原生连接对象。
4. 创建 `Statement` 或 `PreparedStatement` 对象用来向MySQL发送并执行 SQL语句。
5. 处理返回的 `ResultSet` 结果集并依次关闭各个资源释放连接。

## 四、实验总结与心得
通过本次综合实验，我不仅深入理解了数据库完整性约束、触发器及存储过程在实际业务逻辑中保持数据一致性所起的关键作用；更学会了如何将原有的 Java 桌面应用重构为 Java Web (JSP/Servlet) 应用模式。结合 Docker 技术，使应用做到了跨平台“一键部署与运行”，进一步锻炼了工程化能力与项目整体架构构建思维。

## 五、运行测试及截图 (请在测试完成后补充)
- 成功访问 `http://localhost:3398` 并看到系统首页。
- 触发器：在“系别管理”中修改系号后可以在“学生管理”中观察到学生对应系号自动同步更新。
- 存储过程：在“综合实验演示”页面，根据下拉框选择不同性别进行调用，成功返回该性别所有人员汇总及相关课程成绩的联表数据显示。
