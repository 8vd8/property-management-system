# 员工登录密码问题修复说明

## 📋 问题描述

**现象**：在员工管理中新增员工后，使用新增的账号无法登录系统。

**原因**：Spring Security 配置中缺少密码编码器（PasswordEncoder）的配置，导致：
- 新增员工时，密码使用 BCryptPasswordEncoder 加密并保存到数据库
- 登录验证时，Spring Security 没有使用 BCryptPasswordEncoder 来验证密码
- 两者不匹配，导致登录失败

## 🔧 修复内容

### 1. 修复 Spring Security 配置

**文件**：`base-web/src/main/java/com/itmk/config/security/SpringSecurityConfig.java`

**修改内容**：

#### 修改 1：注入 PasswordEncoder
```java
// 在类成员变量中添加
@Autowired
private PasswordEncoder passwordEncoder;
```

#### 修改 2：配置 AuthenticationManagerBuilder
```java
// 修改前
@Override
protected void configure(AuthenticationManagerBuilder auth) throws Exception {
    auth.userDetailsService(custometUserDetailService);
}

// 修改后
@Override
protected void configure(AuthenticationManagerBuilder auth) throws Exception {
    auth.userDetailsService(custometUserDetailService).passwordEncoder(passwordEncoder);
}
```

**说明**：告诉 Spring Security 在验证用户密码时使用 BCryptPasswordEncoder，这样才能正确验证加密后的密码。

### 2. 优化登录方法

**文件**：`base-web/src/main/java/com/itmk/web/user/controller/UserController.java`

**修改内容**：删除登录方法中多余的密码加密代码

```java
// 删除这行多余的代码
String encode = passwordEncoder.encode(parm.getPassword());
```

**说明**：登录时不需要手动加密密码，Spring Security 会自动使用配置的 passwordEncoder 进行密码验证。

## ✅ 修复后的工作流程

### 新增员工流程
1. 前端提交原始密码（如：`123456`）
2. 后端接收后使用 BCryptPasswordEncoder 加密
3. 加密后的密码保存到数据库（如：`$2a$10$...`）

### 登录验证流程
1. 前端提交原始密码（如：`123456`）
2. Spring Security 使用 BCryptPasswordEncoder 验证
3. BCryptPasswordEncoder 将原始密码与数据库中的密文比对
4. 验证通过，登录成功

## 🧪 测试步骤

### 1. 重启应用

修改代码后，需要重新启动 Spring Boot 应用：

```bash
# 停止应用（如果正在运行）
# 重新编译并启动
cd base-web
mvn clean package
mvn spring-boot:run
```

### 2. 测试新增员工

#### 步骤 1：新增员工
1. 登录系统（使用现有的管理员账号）
2. 进入「系统管理」->「员工管理」
3. 点击「新增」按钮
4. 填写员工信息：
   - 姓名：测试员工
   - 登录账号：test001
   - 登录密码：123456
   - 电话：13800138000
   - 其他必填项
5. 点击「确定」
6. 确认提示「新增员工成功」

#### 步骤 2：验证数据库
```sql
-- 查看新增的员工
SELECT user_id, username, login_name, password 
FROM sys_user 
WHERE username = 'test001';

-- 确认密码是加密的（以 $2a$10$ 开头）
```

#### 步骤 3：测试登录
1. 退出当前账号
2. 使用新增的账号登录：
   - 账号：test001
   - 密码：123456
   - 用户类型：管理员
3. 应该能成功登录系统

### 3. 测试现有员工登录

确保之前的员工账号仍然可以正常登录：
- 账号：admin
- 密码：admin（或其他已知密码）

### 4. 测试密码修改

1. 登录后进入「个人中心」
2. 修改密码：
   - 旧密码：123456
   - 新密码：654321
3. 退出登录
4. 使用新密码登录，应该成功

## 📊 密码加密说明

### BCrypt 算法特点

- **安全性高**：每次加密同一密码，结果都不同
- **不可逆**：无法从密文还原原始密码
- **自带盐值**：防止彩虹表攻击

### 示例

```java
// 原始密码
String password = "123456";

// 加密后（每次结果都不同）
$2a$10$/mDcuIn2la6FmjaC6lJfEeOV9ZORcHpuxT3O1yJwh6I6KHyt6YrBO
$2a$10$rC3XamFeeH6eUa0uTnjf7.fVj.hI/M2z/VVu/GDRKCY5yIvuQNPlS

// 验证方式
boolean matches = passwordEncoder.matches("123456", encodedPassword);
// 返回 true 表示密码正确
```

## 🔍 问题排查

### 如果仍然无法登录

#### 1. 检查数据库密码格式
```sql
SELECT username, password 
FROM sys_user 
WHERE username = 'test001';
```
- ✅ 正确格式：`$2a$10$...`（60位字符）
- ❌ 错误格式：`e10adc3949ba59abbe56e057f20f883e`（MD5格式）

#### 2. 检查日志
查看应用日志中是否有认证相关的错误信息：
```
# Spring Security 相关日志
org.springframework.security.authentication
org.springframework.security.core
```

#### 3. 验证配置
确认 `SpringSecurityConfig.java` 中：
```java
// 1. passwordEncoder Bean 已定义
@Bean
public PasswordEncoder passwordEncoder(){
    return new BCryptPasswordEncoder();
}

// 2. passwordEncoder 已注入
@Autowired
private PasswordEncoder passwordEncoder;

// 3. configure 方法已配置
protected void configure(AuthenticationManagerBuilder auth) throws Exception {
    auth.userDetailsService(custometUserDetailService).passwordEncoder(passwordEncoder);
}
```

#### 4. 重置密码（临时方案）
如果某个员工密码有问题，可以手动重置：

```java
// 生成新密码（在任意 main 方法中执行）
PasswordEncoder encoder = new BCryptPasswordEncoder();
String newPassword = encoder.encode("123456");
System.out.println(newPassword);
```

然后更新数据库：
```sql
UPDATE sys_user 
SET password = '$2a$10$生成的密码' 
WHERE username = 'test001';
```

## 📝 相关文件清单

修改的文件：
1. `base-web/src/main/java/com/itmk/config/security/SpringSecurityConfig.java`
2. `base-web/src/main/java/com/itmk/web/user/controller/UserController.java`

## 🎯 总结

修复后，系统将：
- ✅ 新增员工时密码正确加密
- ✅ 登录时密码正确验证
- ✅ 修改密码功能正常工作
- ✅ 密码安全性得到保障

所有密码操作都使用 BCryptPasswordEncoder 进行统一处理，确保系统安全性和一致性。

---

**修复时间**：2025-10-21  
**修复人员**：xzc  
**验证状态**：待测试

