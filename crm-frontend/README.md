# CRM客户管理系统 - 前端

基于 Vue3 + Vite + Element Plus 的客户管理系统前端应用。

## 技术栈

- **Vue 3** - 渐进式 JavaScript 框架
- **Vite** - 新一代前端构建工具
- **Element Plus** - 基于 Vue 3 的组件库
- **Pinia** - Vue 状态管理库
- **Vue Router** - Vue 官方路由管理器
- **Axios** - HTTP 客户端
- **TypeScript** - JavaScript 的超集

## 功能特性

- ✅ 响应式设计，支持PC端和移动端
- ✅ 完善的权限管理系统（用户、角色、数据字典）
- ✅ 丰富的通用组件（DataTable、FormDialog、SearchBar等）
- ✅ 统一的HTTP请求封装和错误处理
- ✅ JWT Token 认证机制
- ✅ 动态路由和权限控制

## 项目结构

```
crm-frontend/
├── public/                 # 静态资源
├── src/
│   ├── api/               # API接口
│   ├── assets/            # 资源文件
│   ├── components/        # 公共组件
│   │   └── common/        # 通用业务组件
│   ├── composables/       # 组合式函数
│   ├── layouts/           # 布局组件
│   ├── router/            # 路由配置
│   ├── stores/            # Pinia状态管理
│   ├── types/             # TypeScript类型定义
│   ├── utils/             # 工具函数
│   ├── views/             # 页面组件
│   ├── App.vue            # 根组件
│   ├── main.ts            # 入口文件
│   └── env.d.ts           # 环境变量类型声明
├── index.html             # HTML模板
├── vite.config.ts         # Vite配置
├── tsconfig.json          # TypeScript配置
├── package.json           # 项目依赖
└── README.md              # 项目说明
```

## 快速开始

### 安装依赖

```bash
npm install
```

### 开发模式

```bash
npm run dev
```

应用将在 `http://localhost:3000` 启动

### 构建生产版本

```bash
npm run build
```

### 预览生产构建

```bash
npm run preview
```

## 通用组件说明

### DataTable
数据表格组件，支持分页、选择、操作列等功能。

### FormDialog
表单对话框组件，支持多种表单类型和验证规则。

### SearchBar
搜索栏组件，支持多种搜索条件组合。

### FilterPanel
筛选面板组件，支持展开/收起。

### PageHeader
页面头部组件，支持返回按钮和自定义操作。

## 状态管理

- **user** - 用户状态（登录信息、权限）
- **permission** - 权限路由
- **app** - 应用状态（侧边栏、设备类型）
- **dict** - 数据字典

## 路由结构

- `/login` - 登录页
- `/dashboard` - 工作台
- `/system/users` - 用户管理
- `/system/roles` - 角色管理
- `/system/dictionaries` - 数据字典

## 开发规范

### 命名规范
- 组件文件：PascalCase（如 `DataTable.vue`）
- 工具文件：camelCase（如 `request.ts`）
- 类型文件：camelCase（如 `user.ts`）

### 代码风格
- 使用 `<script setup>` 语法糖
- 使用 TypeScript 类型注解
- 遵循 Vue 3 Composition API 最佳实践

## 响应式设计

项目采用移动优先的响应式设计策略，断点设置：
- 手机：< 768px
- 平板：768px - 1024px
- 桌面：> 1024px

## 浏览器支持

- Chrome >= 87
- Firefox >= 78
- Safari >= 14
- Edge >= 88

## 许可证

MIT License
