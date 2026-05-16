# 数据库综合编程实验 - 学生信息管理系统 (JSP版)

本项目是为“实验八 数据库综合编程”设计的学生信息管理系统，已从 Java Swing 重构为 **Java JSP/Servlet** B/S 架构，采用了极致简洁的 Clean UI 设计。

## 技术要求实现
1. **数据库连接**：使用纯 Java JDBC 方式连接 MySQL 8.0 数据库。
2. **Web 界面**：使用 Java Server Pages (JSP) 和 Servlet 技术构建 Web 前端。
3. **架构方式**：采用标准的 B/S 架构，部署于 Tomcat 9 容器中。
4. **数据库对象**：
   - 包含 `student` (学生), `department` (系别), `grade` (成绩) 三张关联表。
   - 包含实现级联更新和删除的**触发器**。
   - 包含实现多表关联查询的**存储过程** `GetStudentInfoByGender`。

## 项目结构
- `src/main/java/`：Java 源代码
  - `model/`：封装数据库定义的实体类 (Entity)
  - `dao/`：数据访问对象，封装 JDBC CRUD 逻辑
  - `servlet/`：处理 HTTP 请求的控制器
  - `util/`：数据库连接工具类 `DBUtil.java`
- `src/main/webapp/`：Web 资源
  - `*.jsp`：展示层页面（首页、学生、系别、成绩及实验演示）
  - `WEB-INF/web.xml`：Servlet 路由映射配置
- `db/`：数据库初始化脚本 `init.sql` (含触发器、存储过程及初始数据)
- `Dockerfile` & `docker-compose.yml`：集成化部署配置

## 运行说明

### Docker 一键启动 (推荐)
直接在项目根目录执行：
```bash
docker compose up --build -d
```
启动后，**无需安装任何环境**，直接打开浏览器访问：
[http://localhost:3398](http://localhost:3398)

> [!IMPORTANT]
> **默认登录凭据**：
> - 用户名: `admin`
> - 密码: `123456`

## 实验内容验证
- **系别管理**：支持对院系信息的增删改。演示触发器：修改系号后，学生表对应系号自动同步。
- **学生管理**：支持学生信息的 CRUD。
- **成绩管理**：支持成绩录入与修改。演示触发器：删除学生后，其成绩记录自动清除。
- **综合实验查询**：在“综合实验演示”页面，调用存储过程按性别筛选并展示学生、系别、成绩的联表结果。
