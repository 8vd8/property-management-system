#!/bin/bash

# 物业管理系统数据库一键启动脚本
# Author: xzc
# Date: 2025-10-21

set -e

echo "========================================"
echo "  物业管理系统 - 数据库一键部署工具"
echo "========================================"
echo ""

# 检查 Docker 是否安装
if ! command -v docker &> /dev/null; then
    echo "❌ 错误：未检测到 Docker，请先安装 Docker"
    exit 1
fi

# 检查 Docker Compose 是否安装
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ 错误：未检测到 Docker Compose，请先安装 Docker Compose"
    exit 1
fi

# 检查是否存在 .env 文件，如果不存在则创建
if [ ! -f .env ]; then
    echo "📝 创建 .env 配置文件..."
    cat > .env << EOF
# MySQL 数据库配置
MYSQL_ROOT_PASSWORD=123456
MYSQL_DATABASE=grad_wygl
MYSQL_PORT=3306
EOF
    echo "✅ .env 文件创建成功"
fi

# 检查端口是否被占用
MYSQL_PORT=$(grep MYSQL_PORT .env | cut -d '=' -f2)
if lsof -Pi :${MYSQL_PORT:-3306} -sTCP:LISTEN -t >/dev/null 2>&1; then
    echo "⚠️  警告：端口 ${MYSQL_PORT:-3306} 已被占用"
    echo "请修改 .env 文件中的 MYSQL_PORT 或停止占用该端口的进程"
    read -p "是否继续启动？(y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# 启动 Docker Compose
echo ""
echo "🚀 正在启动 MySQL 数据库容器..."
docker-compose up -d

# 等待数据库就绪
echo ""
echo "⏳ 等待数据库初始化..."
sleep 5

# 检查容器状态
echo ""
echo "📊 容器状态："
docker-compose ps

# 等待健康检查通过
echo ""
echo "🔍 检查数据库健康状态..."
RETRY_COUNT=0
MAX_RETRIES=30

while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
    if docker exec property-management-mysql mysqladmin ping -h localhost -uroot -p123456 &> /dev/null; then
        echo "✅ 数据库已就绪！"
        break
    fi
    
    RETRY_COUNT=$((RETRY_COUNT + 1))
    echo "   等待中... ($RETRY_COUNT/$MAX_RETRIES)"
    sleep 2
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
    echo "❌ 数据库启动超时，请检查日志："
    echo "   docker-compose logs mysql"
    exit 1
fi

# 显示连接信息
echo ""
echo "========================================"
echo "  ✅ 数据库部署成功！"
echo "========================================"
echo ""
echo "📌 连接信息："
echo "   主机: localhost"
echo "   端口: ${MYSQL_PORT:-3306}"
echo "   数据库: grad_wygl"
echo "   用户名: root"
echo "   密码: 123456"
echo ""
echo "📝 常用命令："
echo "   查看日志: docker-compose logs -f mysql"
echo "   停止服务: docker-compose stop"
echo "   重启服务: docker-compose restart"
echo "   删除容器: docker-compose down"
echo ""
echo "🔗 应用配置："
echo "   确保 application-test.yml 中的数据库地址为："
echo "   url: jdbc:mysql://localhost:${MYSQL_PORT:-3306}/grad_wygl?..."
echo ""
echo "========================================"

