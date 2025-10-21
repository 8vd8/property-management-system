#!/bin/bash

# 物业管理系统数据库停止脚本
# Author: xzc
# Date: 2025-10-21

set -e

echo "========================================"
echo "  物业管理系统 - 数据库停止工具"
echo "========================================"
echo ""

# 检查容器是否运行
if ! docker ps | grep -q property-management-mysql; then
    echo "ℹ️  数据库容器未运行"
    exit 0
fi

# 询问用户操作
echo "请选择操作："
echo "1) 停止容器（保留容器和数据）"
echo "2) 停止并删除容器（保留数据）"
echo "3) 停止并删除容器及数据（危险！）"
echo "4) 取消"
echo ""
read -p "请输入选项 (1-4): " choice

case $choice in
    1)
        echo ""
        echo "🛑 正在停止容器..."
        docker-compose stop
        echo "✅ 容器已停止"
        echo "💡 使用 docker-compose start 可以重新启动"
        ;;
    2)
        echo ""
        echo "🛑 正在停止并删除容器..."
        docker-compose down
        echo "✅ 容器已删除（数据已保留）"
        echo "💡 使用 docker-compose up -d 可以重新创建并启动"
        ;;
    3)
        echo ""
        echo "⚠️  警告：此操作将删除所有数据库数据！"
        read -p "确认要继续吗？输入 'yes' 确认: " confirm
        if [ "$confirm" = "yes" ]; then
            echo "🗑️  正在删除容器和数据..."
            docker-compose down -v
            echo "✅ 容器和数据已全部删除"
        else
            echo "❌ 操作已取消"
        fi
        ;;
    4)
        echo "❌ 操作已取消"
        ;;
    *)
        echo "❌ 无效的选项"
        exit 1
        ;;
esac

echo ""
echo "========================================"

