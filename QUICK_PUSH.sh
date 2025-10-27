#!/bin/bash

# 物业管理系统 - GitHub 快速推送脚本
# Author: xzc
# Date: 2025-10-21

echo "========================================="
echo "  物业管理系统 - GitHub 推送向导"
echo "========================================="
echo ""

# 检查是否已有远程仓库
if git remote | grep -q origin; then
    echo "✅ 已配置远程仓库："
    git remote -v
    echo ""
    read -p "是否要推送到此远程仓库？(y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🚀 正在推送到 GitHub..."
        git push -u origin main
        if [ $? -eq 0 ]; then
            echo ""
            echo "========================================="
            echo "  ✅ 推送成功！"
            echo "========================================="
            echo ""
            echo "您的项目已成功推送到 GitHub！"
            echo "访问您的仓库查看：$(git remote get-url origin | sed 's/\.git$//')"
        else
            echo ""
            echo "❌ 推送失败，请检查："
            echo "1. GitHub 认证信息是否正确"
            echo "2. 是否有推送权限"
            echo "3. 网络连接是否正常"
            echo ""
            echo "详细指南请查看：PUSH_TO_GITHUB.md"
        fi
    else
        echo "❌ 已取消推送"
    fi
else
    echo "📝 请先配置 GitHub 远程仓库"
    echo ""
    read -p "请输入您的 GitHub 用户名: " username
    
    if [ -z "$username" ]; then
        echo "❌ 用户名不能为空"
        exit 1
    fi
    
    REPO_URL="https://github.com/$username/property-management-system.git"
    
    echo ""
    echo "将要添加的远程仓库："
    echo "$REPO_URL"
    echo ""
    echo "⚠️  请确保您已在 GitHub 上创建了该仓库！"
    echo "   如果还没创建，请访问: https://github.com/new"
    echo ""
    read -p "确认添加此远程仓库？(y/n): " -n 1 -r
    echo
    
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote add origin "$REPO_URL"
        echo "✅ 远程仓库已添加"
        echo ""
        echo "🚀 正在推送到 GitHub..."
        git push -u origin main
        
        if [ $? -eq 0 ]; then
            echo ""
            echo "========================================="
            echo "  ✅ 推送成功！"
            echo "========================================="
            echo ""
            echo "您的项目已成功推送到 GitHub！"
            echo "访问您的仓库: https://github.com/$username/property-management-system"
        else
            echo ""
            echo "❌ 推送失败"
            echo ""
            echo "可能的原因："
            echo "1. GitHub 仓库尚未创建"
            echo "2. 需要 Personal Access Token 认证"
            echo "3. 网络连接问题"
            echo ""
            echo "📖 详细解决方案请查看: PUSH_TO_GITHUB.md"
        fi
    else
        echo "❌ 已取消操作"
    fi
fi

echo ""
echo "========================================="
