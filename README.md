# 物业管理系统

[![Java](https://img.shields.io/badge/Java-8+-orange.svg)](https://www.oracle.com/java/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.x-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue.svg)](https://www.mysql.com/)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED.svg)](https://www.docker.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

一个基于 Spring Boot + MyBatis + Vue 的现代化物业管理系统，支持 Docker 一键部署。

## 📋 项目简介

本系统是一个功能完善的物业管理系统，提供了物业费用管理、房屋管理、住户管理、报修投诉等核心功能。系统采用前后端分离架构，后端使用 Spring Boot 框架，前端使用 Vue.js，数据库使用 MySQL。

## ✨ 主要功能

### 系统管理
- 👤 用户管理：系统用户的增删改查
- 🔐 角色管理：角色权限配置
- 📋 菜单管理：系统菜单配置
- 📢 公告管理：系统公告发布

### 房屋管理
- 🏢 楼栋管理：小区楼栋信息管理
- 🏠 房屋管理：房屋信息录入与维护
- 🚗 车位管理：停车位信息管理

### 业主管理
- 👥 业主信息：业主基本信息管理
- 🏡 入住管理：业主入住登记
- 🅿️ 车位绑定：业主车位关系管理

### 费用管理
- 💧 水费管理：水费账单生成与缴费
- ⚡ 电费管理：电费账单生成与缴费
- 🅿️ 停车费管理：停车费收取管理

### 服务管理
- 🔧 报修管理：业主报修工单处理
- 📝 投诉管理：业主投诉建议处理

## 🛠️ 技术栈

### 后端技术
- **核心框架**: Spring Boot 2.x
- **持久层**: MyBatis Plus
- **数据库**: MySQL 8.0
- **连接池**: Druid
- **安全认证**: JWT
- **日志**: SLF4J + Logback
- **工具类**: Hutool

### 前端技术
- **框架**: Vue.js
- **UI组件**: Element UI
- **HTTP客户端**: Axios

### 开发工具
- **构建工具**: Maven
- **容器化**: Docker + Docker Compose
- **版本控制**: Git

## 🚀 快速开始

### 前置要求

- JDK 8+
- Maven 3.6+
- Docker & Docker Compose（用于数据库部署）

### 1. 克隆项目

```bash
git clone https://github.com/your-username/property-management-system.git
cd property-management-system
```

### 2. 启动数据库（Docker 方式 - 推荐）

```bash
# 使用一键启动脚本
./start-database.sh

# 或使用 docker-compose
docker-compose up -d
```

数据库将自动初始化并导入测试数据。

**数据库连接信息：**
- 主机: `localhost`
- 端口: `3307`
- 数据库: `grad_wygl`
- 用户名: `root`
- 密码: `123456`

> 📖 详细的 Docker 部署文档请参考：[DOCKER_DEPLOY.md](DOCKER_DEPLOY.md)

### 3. 编译项目

```bash
mvn clean install
```

### 4. 运行后端服务

```bash
cd base-web
mvn spring-boot:run
```

后端服务将在 `http://localhost:8099` 启动。

### 5. 访问系统

打开浏览器访问前端页面（需要单独部署前端项目）。

**默认管理员账号：**
- 用户名: `admin`
- 密码: `admin` （首次登录请修改密码）

## 📦 项目结构

```
property-management-system/
├── base-common/              # 公共模块
│   └── src/main/java/
├── base-web/                 # Web 模块（主应用）
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/        # Java 源代码
│   │   │   │   └── com/itmk/web/
│   │   │   │       ├── controller/    # 控制器层
│   │   │   │       ├── service/       # 服务层
│   │   │   │       │   └── impl/      # 服务实现
│   │   │   │       ├── mapper/        # 数据访问层
│   │   │   │       ├── entity/        # 实体类
│   │   │   │       └── config/        # 配置类
│   │   │   └── resources/
│   │   │       ├── application.yml    # 主配置文件
│   │   │       ├── application-test.yml  # 测试环境配置
│   │   │       ├── sql/               # 数据库脚本
│   │   │       │   └── grad_wygl.sql  # 初始化脚本
│   │   │       └── mapper/            # MyBatis XML
│   │   └── test/
│   └── pom.xml
├── docker/                   # Docker 配置
│   └── mysql/
│       └── conf/
│           └── my.cnf        # MySQL 配置文件
├── docker-compose.yml        # Docker Compose 配置
├── .env                      # 环境变量配置
├── .gitignore               # Git 忽略配置
├── start-database.sh        # 数据库启动脚本
├── stop-database.sh         # 数据库停止脚本
├── DOCKER_DEPLOY.md         # Docker 部署文档
├── pom.xml                  # Maven 父 POM
└── README.md                # 项目说明文档
```

## 🔧 配置说明

### 数据库配置

编辑 `base-web/src/main/resources/application-test.yml`：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3307/grad_wygl?useUnicode=true&characterEncoding=utf8
    username: root
    password: 123456
```

### Docker 配置

编辑 `.env` 文件修改数据库配置：

```env
MYSQL_ROOT_PASSWORD=123456
MYSQL_DATABASE=grad_wygl
MYSQL_PORT=3307
```

## 📚 开发规范

本项目遵循严格的编码规范，详见 [.cursorrules](.cursorrules)：

- 使用 4 个空格缩进
- Service 接口以 `I` 开头
- 实现类放在 `impl` 包下
- Controller 统一返回 `Result<T>` 对象
- 使用 SLF4J 的 `@Slf4j` 注解记录日志
- Service 方法必须添加 `@Transactional` 注解
- 优先使用 MyBatis 和 Hutool 工具类

## 🐳 Docker 部署

### 快速部署数据库

```bash
# 启动
./start-database.sh

# 停止
./stop-database.sh
```

### 手动部署

```bash
# 启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f mysql

# 停止服务
docker-compose down
```

详细文档：[DOCKER_DEPLOY.md](DOCKER_DEPLOY.md)

## 🧪 测试

```bash
# 运行测试
mvn test
```

## 📝 API 文档

启动项目后，访问 Swagger 文档（如果已集成）：
```
http://localhost:8099/swagger-ui.html
```

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 提交 Pull Request

## 📄 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 👥 作者

- **xzc** - *初始开发* 

## 🙏 致谢

- Spring Boot 社区
- MyBatis Plus 团队
- Vue.js 社区
- 所有贡献者

## 📞 联系方式

如有问题或建议，欢迎通过以下方式联系：

- 提交 Issue
- 发送邮件

## 📈 更新日志

### v1.0.0 (2025-10-21)
- ✨ 初始版本发布
- 🐳 添加 Docker Compose 支持
- 📝 完善项目文档
- 🔧 优化数据库配置

---

**Star ⭐ 本项目以支持我们的工作！**


