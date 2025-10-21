# Docker 一键部署指南

## 📋 前置要求

- 安装 Docker (版本 >= 20.10)
- 安装 Docker Compose (版本 >= 2.0)

## 🚀 快速启动

### 1. 启动数据库

在项目根目录执行：

```bash
# 启动 MySQL 容器
docker-compose up -d

# 查看容器状态
docker-compose ps

# 查看日志
docker-compose logs -f mysql
```

### 2. 验证数据库

```bash
# 进入 MySQL 容器
docker exec -it property-management-mysql mysql -uroot -p123456

# 在 MySQL 中执行
USE grad_wygl;
SHOW TABLES;
```

### 3. 停止服务

```bash
# 停止容器
docker-compose stop

# 停止并删除容器（保留数据）
docker-compose down

# 停止并删除容器及数据卷（慎用！）
docker-compose down -v
```

## ⚙️ 配置说明

### 环境变量配置

编辑 `.env` 文件修改数据库配置：

```env
# MySQL 数据库配置
MYSQL_ROOT_PASSWORD=123456      # root密码
MYSQL_DATABASE=grad_wygl        # 数据库名称
MYSQL_PORT=3307                 # 映射到宿主机的端口（默认3307，如3306被占用）
```

### 端口映射

- MySQL: `3307` (可在 .env 中修改，默认使用 3307 避免与本地 MySQL 冲突)

### 数据持久化

数据保存在 Docker 卷中，容器删除后数据不会丢失（除非使用 `docker-compose down -v`）：

- MySQL 数据：`mysql-data` 卷

## 📁 目录结构

```
property-management-system/
├── docker-compose.yml              # Docker Compose 配置文件
├── .env                            # 环境变量配置
├── docker/
│   └── mysql/
│       └── conf/
│           └── my.cnf             # MySQL 配置文件
└── base-web/
    └── src/
        └── main/
            └── resources/
                └── sql/
                    └── grad_wygl.sql  # 数据库初始化脚本
```

## 🔧 常用命令

```bash
# 查看容器状态
docker-compose ps

# 查看日志
docker-compose logs -f mysql

# 重启容器
docker-compose restart mysql

# 进入容器
docker exec -it property-management-mysql bash

# 备份数据库
docker exec property-management-mysql mysqldump -uroot -p123456 grad_wygl > backup.sql

# 恢复数据库
docker exec -i property-management-mysql mysql -uroot -p123456 grad_wygl < backup.sql
```

## 🛠️ 故障排查

### 容器启动失败

1. 检查端口是否被占用：
   ```bash
   lsof -i :3306
   ```

2. 查看容器日志：
   ```bash
   docker-compose logs mysql
   ```

### 无法连接数据库

1. 确认容器正在运行：
   ```bash
   docker-compose ps
   ```

2. 检查健康状态：
   ```bash
   docker inspect property-management-mysql | grep -A 10 Health
   ```

3. 测试连接：
   ```bash
   docker exec property-management-mysql mysqladmin ping -h localhost -uroot -p123456
   ```

### 数据库初始化失败

1. 查看初始化日志：
   ```bash
   docker-compose logs mysql | grep -i init
   ```

2. 手动执行初始化脚本：
   ```bash
   docker exec -i property-management-mysql mysql -uroot -p123456 < base-web/src/main/resources/sql/grad_wygl.sql
   ```

## 📝 注意事项

1. **首次启动**：容器首次启动时会自动执行 SQL 初始化脚本，请耐心等待
2. **数据安全**：生产环境请修改默认密码
3. **性能调优**：根据实际需求调整 `docker/mysql/conf/my.cnf` 中的配置
4. **网络配置**：容器使用 `property-network` 桥接网络，便于后续扩展其他服务

## 🔗 应用配置

启动数据库后，需要修改应用配置连接到 Docker 中的数据库：

### 如果应用在宿主机运行

使用 `application-test.yml` 中的配置（已更新为 3307 端口）：
```yaml
url: jdbc:mysql://localhost:3307/grad_wygl?...
```

### 如果应用也在 Docker 中运行

修改连接地址为容器名称：
```yaml
url: jdbc:mysql://property-management-mysql:3306/grad_wygl?...
```

## 📮 技术支持

如遇问题，请检查：
1. Docker 和 Docker Compose 版本
2. 系统防火墙设置
3. 容器日志信息

---

**作者**: xzc  
**更新日期**: 2025-10-21

