# 教务评教管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/50508) · [GitHub](https://github.com/ouyangxiaobai/teaching-evaluation-struts) · [Gitee](https://gitee.com/asdfasdasdfe/teaching-evaluation-struts)

系统使用 Struts 处理教务评价请求。班级、用户和评价分别保存在 clazz、user 和 evaluate 表中，后台提供查询和导出功能。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 系统登录

![系统登录](docs/login.png)

### 评价指标与选项

![评价指标与选项](docs/evaluation.png)

### 评价记录查询

![评价记录查询](docs/records.png)

### 后台列表

![后台列表](docs/management.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 3 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE stu_evaluate2 CHARACTER SET utf8mb4;
USE stu_evaluate2;
SOURCE schema.sql;
~~~

## 部署应用

将项目导入为动态 Web 工程，添加 src 到构建路径，将 WebContent 设为 Web 根目录。在 [database.properties](src/prop/database.properties) 中配置 username 和 password。检查驱动版本与 driverClassName 是否匹配。管理入口为 /StuManage/admin/login.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/StuManage`，访问 `http://localhost:8080/StuManage/`。请勿将本机数据库口令提交到仓库。

## 功能检查

先创建测试班级和师生账号，用学生账号提交一份评价。按班级查询并核实结果，导出前确认文件中只有虚构数据。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
activation.jar
antlr.jar
commons-beanutils.jar
commons-collections-3.2.jar
commons-dbcp-1.2.2.jar
commons-digester.jar
commons-fileupload-1.2.1.jar
commons-jexl-2.1.1.jar
commons-jwn.jar
commons-logging-1.0.4.jar
commons-logging-api-1.1.jar
commons-logging.jar
commons-pool-1.1.jar
commons-validator.jar
freemarker-2.3.15.jar
jakarta-oro.jar
jstl.jar
jxl-2.6.6.jar
jxls-core-1.0.jar
jxls-reader-1.0.jar
log4j-1.2.14.jar
mysql-connector-java-5.0.4-bin.jar
poi-3.8-20120326.jar
poi-examples-3.8-20120326.jar
poi-excelant-3.8-20120326.jar
poi-ooxml-3.8-20120326.jar
poi-ooxml-schemas-3.8-20120326.jar
poi-scratchpad-3.8-20120326.jar
standard.jar
struts2-core-2.1.8.jar
struts2-json-plugin-2.1.8.jar
xwork-core-2.1.6.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
