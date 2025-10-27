# 推送项目到 GitHub 指南

## 📋 准备工作

✅ Git 仓库已初始化  
✅ 代码已提交到本地仓库  
✅ 包含 162 个文件，7535 行代码

## 🚀 推送步骤

### 方式一：通过 GitHub 网站创建（推荐）

#### 1. 在 GitHub 上创建新仓库

访问 https://github.com/new

填写以下信息：
- **Repository name**: `property-management-system`
- **Description**: 一个基于 Spring Boot + MyBatis + Vue 的现代化物业管理系统，支持 Docker 一键部署
- **Visibility**: 选择 Public（公开）或 Private（私有）
- **⚠️ 重要**: 不要勾选 "Initialize this repository with"，保持全部不选

点击 **Create repository** 按钮

#### 2. 推送本地代码到 GitHub

在 GitHub 创建仓库后，会看到快速设置页面。执行以下命令：

```bash
# 添加远程仓库（将 YOUR_USERNAME 替换为您的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/property-management-system.git

# 推送代码
git push -u origin main
```

**示例**（假设您的 GitHub 用户名是 `xuzhichao`）：
```bash
git remote add origin https://github.com/xuzhichao/property-management-system.git
git push -u origin main
```

如果遇到认证问题，使用以下命令：
```bash
# 使用 Personal Access Token 进行认证
git push -u origin main
# 按提示输入用户名和 Personal Access Token（不是密码）
```

#### 3. 获取 Personal Access Token（如果需要）

如果推送时提示需要认证：

1. 访问 GitHub Settings: https://github.com/settings/tokens
2. 点击 **Generate new token** → **Generate new token (classic)**
3. 设置 Token 名称: `property-management-system`
4. 勾选权限: `repo` (完整的仓库访问权限)
5. 点击 **Generate token**
6. **⚠️ 重要**: 复制生成的 token（只显示一次！）
7. 推送时使用 token 作为密码

### 方式二：使用 GitHub CLI（如已安装）

```bash
# 登录 GitHub
gh auth login

# 创建仓库并推送
gh repo create property-management-system --public --source=. --remote=origin --push
```

## 🔍 验证推送成功

推送完成后，访问您的 GitHub 仓库：
```
https://github.com/YOUR_USERNAME/property-management-system
```

您应该能看到：
- ✅ 完整的项目代码
- ✅ README.md 显示项目介绍
- ✅ Docker 配置文件
- ✅ 提交历史

## 📝 后续操作

### 1. 添加协作者

如果需要添加其他开发者：
1. 进入仓库页面
2. Settings → Collaborators → Add people

### 2. 设置 GitHub Pages（可选）

如果想部署文档站点：
1. Settings → Pages
2. Source 选择 main 分支

### 3. 添加项目主题标签

在仓库页面右侧点击 ⚙️（设置），添加标签：
- `spring-boot`
- `mybatis`
- `vue`
- `property-management`
- `docker`
- `mysql`

### 4. 启用 Issues 和 Projects

Settings → Features → 勾选：
- ✅ Issues
- ✅ Projects
- ✅ Wiki（可选）

## 🛠️ 常用 Git 命令

```bash
# 查看远程仓库
git remote -v

# 查看提交历史
git log --oneline

# 推送新的更改
git add .
git commit -m "更新说明"
git push

# 拉取远程更改
git pull origin main

# 查看当前状态
git status
```

## ⚠️ 常见问题

### 1. 推送被拒绝（rejected）

```bash
# 如果远程仓库有你本地没有的提交
git pull origin main --rebase
git push origin main
```

### 2. 认证失败

GitHub 已不再支持密码认证，必须使用：
- Personal Access Token
- SSH Key
- GitHub CLI

### 3. 修改远程仓库地址

```bash
# 查看当前远程地址
git remote -v

# 修改远程地址
git remote set-url origin https://github.com/NEW_USERNAME/property-management-system.git
```

### 4. 使用 SSH 代替 HTTPS

```bash
# 生成 SSH Key（如果还没有）
ssh-keygen -t ed25519 -C "your_email@example.com"

# 添加 SSH Key 到 GitHub
# 1. 复制公钥: cat ~/.ssh/id_ed25519.pub
# 2. GitHub Settings → SSH and GPG keys → New SSH key

# 修改远程地址为 SSH
git remote set-url origin git@github.com:YOUR_USERNAME/property-management-system.git
```

## 📊 项目统计

- **总文件数**: 162
- **代码行数**: 7,535+
- **语言**: Java, XML, YAML, SQL
- **框架**: Spring Boot, MyBatis Plus
- **部署**: Docker Compose

## 🎉 完成！

推送成功后，您的项目就在 GitHub 上了！

可以分享链接：
```
https://github.com/YOUR_USERNAME/property-management-system
```

---

**作者**: xzc  
**更新时间**: 2025-10-21


