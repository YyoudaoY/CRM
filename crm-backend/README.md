# CRM客户管理系统 - 后端

基于 Spring Boot + MyBatis-Plus 的客户管理系统后端应用。

## 技术栈

- **Spring Boot 3.2** - Java应用开发框架
- **MyBatis-Plus 3.5** - MyBatis增强工具
- **Spring Security** - 安全框架
- **MySQL** - 关系型数据库
- **JWT** - Token认证
- **Druid** - 数据库连接池
- **Lombok** - 简化Java代码

## 功能特性

- ✅ 基于JWT的用户认证
- ✅ 用户管理（CRUD、重置密码、状态管理）
- ✅ 角色管理
- ✅ 数据字典管理
- ✅ 操作日志记录
- ✅ 统一响应结果封装
- ✅ 分页查询支持
- ✅ 逻辑删除支持

## 项目结构

```
crm-backend/
├── src/main/java/com/crm
│   ├── config/          # 配置类
│   │   ├── SecurityConfig.java       # Spring Security配置
│   │   └── MyMetaObjectHandler.java  # MyBatis-Plus字段自动填充
│   ├── controller/       # 控制器
│   │   ├── AuthController.java       # 认证控制器
│   │   ├── UserController.java       # 用户控制器
│   │   ├── RoleController.java       # 角色控制器
│   │   └── DictController.java       # 数据字典控制器
│   ├── entity/          # 实体类
│   │   ├── User.java
│   │   ├── Role.java
│   │   ├── Dict.java
│   │   └── OperLog.java
│   ├── mapper/          # MyBatis Mapper
│   │   ├── UserMapper.java
│   │   ├── RoleMapper.java
│   │   ├── DictMapper.java
│   │   └── OperLogMapper.java
│   ├── service/         # Service接口
│   │   ├── UserService.java
│   │   ├── RoleService.java
│   │   └── DictService.java
│   ├── service/impl/    # Service实现
│   │   ├── UserServiceImpl.java
│   │   ├── RoleServiceImpl.java
│   │   └── DictServiceImpl.java
│   ├── security/        # 安全相关
│   │   └── JwtUtil.java
│   ├── common/          # 通用类
│   │   ├── Result.java
│   │   └── PageRequest.java
│   └── CrmApplication.java    # 启动类
└── src/main/resources/
    ├── application.yml               # 应用配置
    └── mapper/sql/init.sql     # 数据库初始化脚本
```

## 快速开始

### 1. 环境要求

- JDK 17+
- Maven 3.8+
- MySQL 8.0+

### 2. 数据库初始化

创建数据库并执行初始化脚本：

```sql
source src/main/resources/mapper/sql/init.sql
```

### 3. 修改配置

修改 `src/main/resources/application.yml` 中的数据库配置：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/crm_db?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

### 4. 运行项目

```bash
# 使用Maven编译
mvn clean package

# 运行项目
java -jar target/crm-backend-1.0.0.jar
```

或直接使用Maven插件运行：

```bash
mvn spring-boot:run
```

### 5. 访问应用

应用启动后，访问：`http://localhost:8080/api`

## API文档

### 认证接口

- `POST /api/auth/login` - 用户登录
- `POST /api/auth/logout` - 用户登出
- `GET /api/auth/user/info` - 获取当前用户信息

### 用户管理接口

- `GET /api/system/users` - 分页查询用户列表
- `GET /api/system/users/{id}` - 获取用户详情
- `POST /api/system/users` - 新增用户
- `PUT /api/system/users/{id}` - 修改用户
- `DELETE /api/system/users/{id}` - 删除用户
- `PUT /api/system/users/{id}/password` - 重置密码
- `PUT /api/system/users/{id}/status` - 修改用户状态

### 角色管理接口

- `GET /api/system/roles` - 分页查询角色列表
- `GET /api/system/roles/{id}` - 获取角色详情
- `POST /api/system/roles` - 新增角色
- `PUT /api/system/roles/{id}` - 修改角色
- `DELETE /api/system/roles/{id}` - 删除角色

### 数据字典接口

- `GET /api/system/dictionaries` - 分页查询字典列表
- `GET /api/system/dictionaries/type/{dictType}` - 按类型获取字典
- `GET /api/system/dictionaries/{id}` - 获取字典详情
- `POST /api/system/dictionaries` - 新增字典
- `PUT /api/system/dictionaries/{id}` - 修改字典
- `DELETE /api/system/dictionaries/{id}` - 删除字典

## 数据库表说明

- `sys_user` - 用户表
- `sys_role` - 角色表
- `sys_dict` - 数据字典表
- `sys_oper_log` - 操作日志表

## 开发规范

### 命名规范
- 包名：小写字母（com.crm）
- 类名：大驼峰（UserController）
- 方法名：小驼峰（getUserList）
- 变量名：小驼峰（userName）
- 常量名：全大写下划线（MAX_SIZE）

### 代码风格
- 使用Lombok简化代码
- 使用@RequiredArgsConstructor注入依赖
- Controller使用@RestController + @RequestMapping
- Service接口继承IService，实现继承ServiceImpl
- Mapper接口继承BaseMapper

## 部署说明

### 打包

```bash
mvn clean package -DskipTests
```

### 运行

```bash
java -jar target/crm-backend-1.0.0.jar
```

### 使用Nginx反向代理

```nginx
server {
    listen 80;
    server_name crm.example.com;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 许可证

MIT License
