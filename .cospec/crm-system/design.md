# 架构设计文档 - CRM客户管理系统

## 1. 架构概述

### 1.1 架构目标

- **可扩展性**: 系统采用分层架构和模块化设计，方便后续功能模块的扩展和第三方系统集成
- **可维护性**: 代码结构清晰，职责分离明确，降低维护成本
- **易用性**: 前端界面友好，操作流程符合用户习惯，支持PC和移动端访问

### 1.2 架构原则

- **单一职责原则**: 每个模块只负责单一业务功能
- **开闭原则**: 对扩展开放，对修改关闭
- **依赖倒置原则**: 高层模块不依赖低层模块，依赖于抽象
- **分层隔离原则**: 前后端分离，通过接口API进行交互

## 2. 系统总体架构

### 2.1 整体架构图

```mermaid
graph TB
    subgraph 客户端层
        A[PC浏览器]
        B[移动浏览器]
    end
    
    subgraph 前端应用层
        C[Vue3 SPA应用]
        D[路由管理<br/>Vue Router]
        E[状态管理<br/>Pinia]
        F[UI组件库<br/>Element Plus]
    end
    
    subgraph 网关层
        G[Nginx反向代理]
    end
    
    subgraph 后端服务层
        H[SpringBoot应用]
        I[Controller层]
        J[Service业务层]
        K[DAO数据访问层<br/>MyBatis-Plus]
    end
    
    subgraph 数据存储层
        L[MySQL数据库]
        M[文件存储]
    end
    
    A --> C
    B --> C
    C --> D
    C --> E
    C --> F
    G --> C
    G --> H
    H --> I
    I --> J
    J --> K
    K --> L
    H --> M
```

### 2.2 架构分层

#### 2.2.1 客户端层
- **PC浏览器**: 支持Chrome、Edge、Firefox等现代浏览器
- **移动浏览器**: 支持iOS Safari、Android Chrome等

#### 2.2.2 前端应用层
- **Vue3应用**: 单页应用(SPA)架构
- **路由管理**: Vue Router实现页面路由和导航
- **状态管理**: Pinia管理应用全局状态
- **UI组件库**: Element Plus提供基础UI组件

#### 2.2.3 网关层
- **Nginx**: 反向代理、静态资源服务、请求转发

#### 2.2.4 后端服务层
- **SpringBoot**: 后端业务服务框架
- **Controller层**: 接收HTTP请求，参数验证，响应封装
- **Service层**: 业务逻辑处理
- **DAO层**: MyBatis-Plus数据访问

#### 2.2.5 数据存储层
- **MySQL**: 关系型数据库存储业务数据
- **文件存储**: 存储合同附件等文件

### 2.3 技术栈选择

| 层级 | 技术选型 | 选择理由 |
|------|---------|---------|
| 前端框架 | Vue3 | 渐进式框架，生态系统成熟，开发效率高 |
| 构建工具 | Vite | 开发服务器启动快，热更新性能优秀 |
| UI组件库 | Element Plus | Vue3官方推荐，组件丰富，文档完善 |
| 状态管理 | Pinia | Vue3官方推荐，类型支持好，使用更简单 |
| 路由管理 | Vue Router | Vue官方路由方案，功能完善 |
| 后端框架 | SpringBoot | 企业级框架，生态成熟，快速开发 |
| ORM框架 | MyBatis-Plus | 基于MyBatis增强开发，减少CRUD代码 |
| 数据库 | MySQL | 开源关系型数据库，稳定可靠 |
| Web服务器 | Nginx | 高性能反向代理，静态资源服务 |

## 3. 前端架构设计

### 3.1 项目结构

```
crm-frontend/
├── public/                 # 静态资源
├── src/
│   ├── api/               # API接口定义
│   │   ├── customer.js    # 客户相关接口
│   │   ├── lead.js       # 线索相关接口
│   │   ├── opportunity.js # 商机相关接口
│   │   ├── follow.js      # 跟进记录接口
│   │   ├── product.js     # 产品相关接口
│   │   ├── contract.js    # 合同订单接口
│   │   ├── report.js      # 统计报表接口
│   │   └── system.js      # 系统管理接口
│   ├── assets/            # 资源文件
│   │   ├── images/        # 图片
│   │   ├── styles/        # 全局样式
│   │   └── icons/         # 图标
│   ├── components/        # 公共组件
│   │   ├── common/        # 通用组件
│   │   ├── business/      # 业务组件
│   │   └── layout/        # 布局组件
│   ├── router/            # 路由配置
│   │   └── index.js
│   ├── stores/            # Pinia状态管理
│   │   ├── user.js        # 用户状态
│   │   ├── app.js         # 应用状态
│   │   └── permission.js  # 权限状态
│   ├── utils/             # 工具函数
│   │   ├── request.js     # HTTP请求封装
│   │   ├── validate.js    # 表单验证
│   │   └── format.js      # 数据格式化
│   ├── views/             # 页面组件
│   │   ├── login/         # 登录页
│   │   ├── dashboard/     # 工作台
│   │   ├── customer/      # 客户管理
│   │   ├── lead/          # 线索管理
│   │   ├── opportunity/   # 商机管理
│   │   ├── follow/        # 跟进记录
│   │   ├── product/       # 产品管理
│   │   ├── contract/      # 合同订单
│   │   ├── report/        # 统计报表
│   │   └── system/        # 系统管理
│   ├── App.vue            # 根组件
│   └── main.js            # 入口文件
├── .env.development       # 开发环境配置
├── .env.production        # 生产环境配置
├── package.json
├── vite.config.js
└── index.html
```

### 3.2 路由设计

#### 3.2.1 路由结构

```mermaid
graph TB
    ROOT[/]
    --> Login[/login]
    --> Layout
    Layout --> Dashboard[/dashboard]
    Layout --> Customer[/customer]
    Layout --> CustomerList[/customer/list]
    Layout --> CustomerDetail[/customer/detail/:id]
    Layout --> Lead[/lead]
    Layout --> LeadList[/lead/list]
    Layout --> LeadPool[/lead/pool]
    Layout --> Opportunity[/opportunity]
    Layout --> OpportunityList[/opportunity/list]
    Layout --> Follow[/follow]
    Layout --> Product[/product]
    Layout --> Contract[/contract]
    Layout --> Report[/report]
    Layout --> System[/system]
    Layout --> User管理[/system/user]
    Layout --> Role管理[/system/role]
    Layout --> Dictionary[/system/dict]
    Layout --> Log[/system/log]
```

#### 3.2.2 路由配置说明

| 路由路径 | 页面名称 | 功能描述 | 权限要求 |
|---------|---------|---------|---------|
| /login | 登录页 | 用户登录 | 无 |
| /dashboard | 工作台 | 数据概览、待办事项 | 登录用户 |
| /customer/list | 客户列表 | 客户信息管理 | 客户查看权限 |
| /customer/detail/:id | 客户详情 | 客户详细信息和关联数据 | 客户查看权限 |
| /lead/list | 线索列表 | 我的线索管理 | 线索查看权限 |
| /lead/pool | 线索池 | 公共线索池 | 线索管理权限 |
| /opportunity/list | 商机列表 | 商机管理 | 商机查看权限 |
| /follow | 跟进记录 | 跟进记录查看和添加 | 跟进查看权限 |
| /product/list | 产品列表 | 产品管理 | 产品查看权限 |
| /contract/list | 合同列表 | 合同订单管理 | 合同查看权限 |
| /report/* | 统计报表 | 各种数据统计 | 报表查看权限 |
| /system/user | 用户管理 | 用户账号管理 | 系统管理员 |
| /system/role | 角色管理 | 角色权限配置 | 系统管理员 |
| /system/dict | 数据字典 | 基础数据维护 | 系统管理员 |
| /system/log | 操作日志 | 日志查询 | 系统管理员 |

### 3.3 状态管理

#### 3.3.1 状态模块划分

| 模块名称 | 状态内容 | 用途 |
|---------|---------|------|
| user | 用户信息、token、权限 | 存储登录用户信息和认证状态 |
| app | 侧边栏状态、主题、语言 | 存储应用UI状态 |
| permission | 动态路由、菜单列表 | 存储动态生成的路由和菜单 |
| customer | 当前客户、客户缓存 | 存储客户详细信息缓存 |
| dict | 数据字典缓存 | 缓存系统数据字典数据 |

#### 3.3.2 数据流向

```mermaid
graph LR
    A[用户操作] --> B[组件]
    B --> C[Pinia Store]
    C --> D[API调用]
    D --> E[后端接口]
    E --> D
    D --> C
    C --> B
    B --> F[视图更新]
```

### 3.4 组件设计

#### 3.4.1 组件层次划分

```
布局组件 (Layout Components)
├── MainLayout           # 主布局框架（侧边栏+顶部栏+内容区）
├── AuthLayout           # 登录页布局
└── BlankLayout          # 空白布局

业务组件 (Business Components)
├── CustomerCard         # 客户卡片
├── CustomerTable        # 客户列表表格
├── LeadPool             # 线索池组件
├── OpportunityStage     # 商机阶段组件
├── FollowTimeline       # 跟进记录时间轴
├── ContractForm         # 合同表单组件
└── ReportChart          # 报表图表组件

通用组件 (Common Components)
├── PageHeader           # 页面头部
├── SearchBar            # 搜索栏
├── FilterPanel          # 筛选面板
├── DataTable            # 数据表格封装
├── FormDialog           # 表单弹窗
├── UploadFile           # 文件上传
├── TreeSelect           # 树形选择器
└── StatusTag            # 状态标签
```

#### 3.4.2 组件通信方式

| 通信场景 | 使用方式 | 说明 |
|---------|---------|------|
| 父子组件 | props/emit | 父传子用props，子传父用emit |
| 跨层级组件 | provide/inject | 适合深层嵌套通信 |
| 任意组件 | Pinia Store | 全局状态管理 |
| 兄弟组件 | Pinia Store / 事件总线 | 通过共享状态或事件通信 |

## 4. 后端架构设计

### 4.1 项目结构

```
crm-backend/
├── src/main/java/com/crm/
│   ├── CrmApplication.java        # 应用启动类
│   ├── common/                    # 公共模块
│   │   ├── config/                # 配置类
│   │   │   ├── MyBatisPlusConfig.java
│   │   │   └── WebConfig.java
│   │   ├── constant/              # 常量定义
│   │   ├── enums/                 # 枚举类
│   │   ├── exception/             # 异常处理
│   │   │   ├── GlobalExceptionHandler.java
│   │   │   └── BusinessException.java
│   │   └── util/                  # 工具类
│   │       ├── JwtUtil.java
│   │       └── PasswordUtil.java
│   ├── controller/                # 控制器层
│   │   ├── CustomerController.java
│   │   ├── LeadController.java
│   │   ├── OpportunityController.java
│   │   ├── FollowRecordController.java
│   │   ├── ProductController.java
│   │   ├── ContractController.java
│   │   ├── ReportController.java
│   │   ├── SystemController.java
│   │   └── LoginController.java
│   ├── dto/                       # 数据传输对象
│   │   ├── request/               # 请求DTO
│   │   └── response/              # 响应DTO
│   ├── entity/                    # 实体类
│   │   ├── Customer.java
│   │   ├── Contact.java
│   │   ├── Lead.java
│   │   ├── Opportunity.java
│   │   ├── FollowRecord.java
│   │   ├── Product.java
│   │   ├── Contract.java
│   │   ├── Order.java
│   │   ├── User.java
│   │   └── Role.java
│   ├── mapper/                    # MyBatis-Plus Mapper
│   │   ├── CustomerMapper.java
│   │   ├── LeadMapper.java
│   │   ├── OpportunityMapper.java
│   │   ├── FollowRecordMapper.java
│   │   ├── ProductMapper.java
│   │   ├── ContractMapper.java
│   │   ├── UserMapper.java
│   │   └── RoleMapper.java
│   ├── service/                   # 服务层接口
│   │   ├── CustomerService.java
│   │   ├── LeadService.java
│   │   ├── OpportunityService.java
│   │   ├── FollowRecordService.java
│   │   ├── ProductService.java
│   │   ├── ContractService.java
│   │   ├── ReportService.java
│   │   ├── UserService.java
│   │   └── RoleService.java
│   ├── service/impl/              # 服务层实现
│   │   ├── CustomerServiceImpl.java
│   │   ├── LeadServiceImpl.java
│   │   ├── OpportunityServiceImpl.java
│   │   ├── FollowRecordServiceImpl.java
│   │   ├── ProductServiceImpl.java
│   │   ├── ContractServiceImpl.java
│   │   ├── ReportServiceImpl.java
│   │   ├── UserServiceImpl.java
│   │   └── RoleServiceImpl.java
│   └── vo/                        # 视图对象
│       ├── CustomerVO.java
│       ├── CustomerDetailVO.java
│       └── ReportVO.java
├── src/main/resources/
│   ├── application.yml            # 应用配置
│   ├── application-dev.yml        # 开发环境配置
│   ├── application-prod.yml       # 生产环境配置
│   ├── mapper/                    # MyBatis XML(如需自定义SQL)
│   └── static/                    # 静态资源
└── pom.xml                        # Maven依赖
```

### 4.2 分层设计

#### 4.2.1 Controller层职责

- 接收HTTP请求
- 参数校验（使用@Valid注解）
- 调用Service层处理业务
- 封装统一响应格式
- 异常处理（由全局处理器统一处理）

#### 4.2.2 Service层职责

- 业务逻辑处理
- 事务控制（使用@Transactional注解）
- 数据组装和转换
- 调用Mapper层操作数据库
- 权限校验（基于当前用户）

#### 4.2.3 Mapper层职责

- 数据库CRUD操作
- 使用MyBatis-Plus提供的BaseMapper
- 自定义复杂SQL查询（如有必要）
- 数据库交互

### 4.3 模块划分

| 模块名 | 功能职责 | 核心类 |
|-------|---------|-------|
| 客户管理模块 | 客户和联系人的增删改查、查重、导出 | CustomerService, ContactService |
| 线索管理模块 | 线索录入、分配、跟进、转化、回收 | LeadService |
| 商机管理模块 | 商机创建、阶段管理、审批流程 | OpportunityService |
| 跟进管理模块 | 跟进计划、跟进记录、附件管理 | FollowRecordService |
| 产品管理模块 | 产品信息、产品分类管理 | ProductService |
| 合同订单模块 | 合同创建、订单管理、收款记录 | ContractService, OrderService |
| 统计报表模块 | 销售业绩、漏斗分析、客户分析 | ReportService |
| 系统管理模块 | 用户管理、角色权限、数据字典、操作日志 | UserService, RoleService, DictService |

## 5. 数据库设计

### 5.1 数据库表设计

#### 5.1.1 用户相关表

**sys_user (用户表)**
```sql
- user_id          BIGINT        主键
- username         VARCHAR(50)   用户名(唯一)
- password         VARCHAR(100)  密码(加密)
- real_name        VARCHAR(50)   真实姓名
- phone            VARCHAR(20)   手机号
- email            VARCHAR(100)  邮箱
- role_id          BIGINT        角色ID(外键)
- department       VARCHAR(100)  部门
- status           TINYINT       状态(1启用 0禁用)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- last_login_time  DATETIME      最后登录时间

索引:
- PRIMARY KEY (user_id)
- UNIQUE KEY (username)
- INDEX (role_id)
```

**sys_role (角色表)**
```sql
- role_id          BIGINT        主键
- role_name        VARCHAR(50)   角色名称(唯一)
- role_code        VARCHAR(50)   角色编码
- role_desc        VARCHAR(200)  角色描述
- data_scope       TINYINT       数据权限范围(1全部 2部门 3个人)
- status           TINYINT       状态(1启用 0禁用)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间

索引:
- PRIMARY KEY (role_id)
- UNIQUE KEY (role_name)
```

**sys_permission (权限表)**
```sql
- permission_id    BIGINT        主键
- permission_name  VARCHAR(50)   权限名称
- permission_code  VARCHAR(100)  权限编码
- permission_type  TINYINT       类型(1菜单 2按钮)

索引:
- PRIMARY KEY (permission_id)
- UNIQUE KEY (permission_code)
```

**sys_role_permission (角色权限关联表)**
```sql
- id               BIGINT        主键
- role_id          BIGINT        角色ID(外键)
- permission_id    BIGINT        权限ID(外键)

索引:
- PRIMARY KEY (id)
- UNIQUE KEY (role_id, permission_id)
- INDEX (role_id)
- INDEX (permission_id)
```

**sys_dict_type (字典类型表)**
```sql
- type_id          BIGINT        主键
- type_code        VARCHAR(50)   类型编码(唯一)
- type_name        VARCHAR(50)   类型名称
- status           TINYINT       状态(1启用 0禁用)
- create_time      DATETIME      创建时间

索引:
- PRIMARY KEY (type_id)
- UNIQUE KEY (type_code)
```

**sys_dict_data (字典数据表)**
```sql
- data_id          BIGINT        主键
- type_id          BIGINT        类型ID(外键)
- data_label       VARCHAR(50)   数据标签
- data_value       VARCHAR(50)   数据值
- sort_order       INT           排序
- status           TINYINT       状态(1启用 0禁用)
- create_time      DATETIME      创建时间

索引:
- PRIMARY KEY (data_id)
- INDEX (type_id)
```

**sys_oper_log (操作日志表)**
```sql
- log_id           BIGINT        主键
- user_id          BIGINT        用户ID(外键)
- username         VARCHAR(50)   用户名
- module           VARCHAR(50)   模块名称
- operate_type     VARCHAR(20)   操作类型
- request_url      VARCHAR(200)  请求URL
- request_method   VARCHAR(10)   请求方法
- request_param    TEXT          请求参数
- response_data    TEXT          响应数据
- operate_time     DATETIME      操作时间
- ip_address       VARCHAR(50)   IP地址

索引:
- PRIMARY KEY (log_id)
- INDEX (user_id)
- INDEX (operate_time)
```

#### 5.1.2 客户相关表

**crm_customer (客户表)**
```sql
- customer_id      BIGINT        主键
- customer_code    VARCHAR(50)   客户编号(唯一)
- customer_name    VARCHAR(100)  客户名称
- industry         VARCHAR(50)   行业
- scale            VARCHAR(50)   规模
- region           VARCHAR(100)  地区
- source           VARCHAR(50)   来源
- status           VARCHAR(20)   状态(潜在 意向 成交 流失)
- level            VARCHAR(20)   级别
- address          VARCHAR(200)  地址
- phone            VARCHAR(20)   电话
- email            VARCHAR(100)  邮箱
- tags             VARCHAR(500)  标签(逗号分隔)
- owner_id         BIGINT        所属销售用户ID(外键)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- remark           TEXT          备注

索引:
- PRIMARY KEY (customer_id)
- UNIQUE KEY (customer_code)
- INDEX (customer_name)
- INDEX (status)
- INDEX (owner_id)
- INDEX (create_time)
```

**crm_contact (联系人表)**
```sql
- contact_id       BIGINT        主键
- customer_id      BIGINT        客户ID(外键)
- contact_name     VARCHAR(50)   联系人姓名
- position         VARCHAR(50)   职位
- department       VARCHAR(50)   部门
- phone            VARCHAR(20)   手机
- telephone        VARCHAR(20)   固定电话
- email            VARCHAR(100)  邮箱
- wechat           VARCHAR(50)   微信号
- is_main          TINYINT       是否主联系人(1是 0否)
- gender           TINYINT       性别(1男 2女)
- birthday         DATE          生日
- remark           TEXT          备注
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间

索引:
- PRIMARY KEY (contact_id)
- INDEX (customer_id)
- INDEX (contact_name)
```

#### 5.1.3 线索相关表

**crm_lead (线索表)**
```sql
- lead_id          BIGINT        主键
- lead_code        VARCHAR(50)   线索编号(唯一)
- company_name     VARCHAR(100)  公司名称
- contact_name     VARCHAR(50)   联系人
- phone            VARCHAR(20)   联系电话
- email            VARCHAR(100)  联系邮箱
- demand           TEXT          客户需求
- source           VARCHAR(50)   来源
- status           VARCHAR(20)   状态(未处理 跟进中 已转化 已无效)
- owner_id         BIGINT        所属销售用户ID(外键)
- assign_time      DATETIME      分配时间
- follow_time      DATETIME      最后跟进时间
- customer_id      BIGINT        转化客户ID(外键)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- remark           TEXT          备注

索引:
- PRIMARY KEY (lead_id)
- UNIQUE KEY (lead_code)
- INDEX (status)
- INDEX (owner_id)
- INDEX (company_name)
- INDEX (follow_time)
```

#### 5.1.4 商机相关表

**crm_opportunity (商机表)**
```sql
- opportunity_id   BIGINT        主键
- opportunity_code VARCHAR(50)   商机编号(唯一)
- opportunity_name VARCHAR(100) 商机名称
- customer_id      BIGINT        客户ID(外键)
- source           VARCHAR(50)   来源
- stage            VARCHAR(20)   阶段
- forecast_amount  DECIMAL(15,2) 预计金额
- actual_amount    DECIMAL(15,2) 实际金额
- forecast_date    DATE          预计成交日期
- actual_date      DATE          实际成交日期
- probability      INT           赢单概率
- competitor       VARCHAR(100)  竞争对手
- owner_id         BIGINT        所属销售用户ID(外键)
- approval_status  VARCHAR(20)   审批状态(待审批 已通过 已驳回)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- remark           TEXT          备注

索引:
- PRIMARY KEY (opportunity_id)
- UNIQUE KEY (opportunity_code)
- INDEX (customer_id)
- INDEX (stage)
- INDEX (owner_id)
- INDEX (create_time)
```

**crm_opportunity_product (商机产品关联表)**
```sql
- id               BIGINT        主键
- opportunity_id   BIGINT        商机ID(外键)
- product_id       BIGINT        产品ID(外键)
- quantity         INT           数量
- unit_price       DECIMAL(15,2) 单价
- discount_rate    DECIMAL(5,2)  折扣率
- subtotal         DECIMAL(15,2) 小计

索引:
- PRIMARY KEY (id)
- INDEX (opportunity_id)
- INDEX (product_id)
```

**crm_opportunity_stage_history (商机阶段历史表)**
```sql
- id               BIGINT        主键
- opportunity_id   BIGINT        商机ID(外键)
- old_stage        VARCHAR(20)   旧阶段
- new_stage        VARCHAR(20)   新阶段
- operator_id      BIGINT        操作人ID(外键)
- operate_time     DATETIME      操作时间

索引:
- PRIMARY KEY (id)
- INDEX (opportunity_id)
```

#### 5.1.5 跟进记录表

**crm_follow_record (跟进记录表)**
```sql
- record_id        BIGINT        主键
- target_type      VARCHAR(20)   关联对象类型(customer/lead/opportunity)
- target_id        BIGINT        关联对象ID
- follow_type      VARCHAR(20)   跟进方式(电话 微信 邮件 上门)
- follow_time      DATETIME      跟进时间
- content          TEXT          跟进内容
- next_plan        TEXT          下一步计划
- follower_id      BIGINT        跟进人ID(外键)
- contact_id       BIGINT        联系人ID(外键)
- attachment       VARCHAR(200)  附件路径
- create_time      DATETIME      创建时间

索引:
- PRIMARY KEY (record_id)
- INDEX (target_type, target_id)
- INDEX (follower_id)
- INDEX (follow_time)
```

**crm_follow_plan (跟进计划表)**
```sql
- plan_id          BIGINT        主键
- target_type      VARCHAR(20)   关联对象类型
- target_id        BIGINT        关联对象ID
- plan_type        VARCHAR(20)   计划类型
- plan_time        DATETIME      计划时间
- content          TEXT          计划内容
- status           VARCHAR(20)   状态(未执行 已完成 已延期)
- owner_id         BIGINT        所属人ID(外键)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间

索引:
- PRIMARY KEY (plan_id)
- INDEX (target_type, target_id)
- INDEX (owner_id)
- INDEX (plan_time)
```

#### 5.1.6 产品相关表

**crm_product (产品表)**
```sql
- product_id       BIGINT        主键
- product_code     VARCHAR(50)   产品编号(唯一)
- product_name     VARCHAR(100)  产品名称
- category_id      BIGINT        产品分类ID(外键)
- unit             VARCHAR(20)   单位
- standard_price   DECIMAL(15,2) 标准价格
- min_discount     DECIMAL(5,2)  最低折扣率
- description      TEXT          产品描述
- status           VARCHAR(20)   状态(在售 停售 即将上市)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间

索引:
- PRIMARY KEY (product_id)
- UNIQUE KEY (product_code)
- INDEX (category_id)
- INDEX (status)
```

**crm_product_category (产品分类表)**
```sql
- category_id      BIGINT        主键
- category_name    VARCHAR(50)   分类名称
- parent_id        BIGINT        父分类ID
- level            INT           层级
- sort_order       INT           排序
- create_time      DATETIME      创建时间

索引:
- PRIMARY KEY (category_id)
- INDEX (parent_id)
```

#### 5.1.7 合同订单表

**crm_contract (合同表)**
```sql
- contract_id      BIGINT        主键
- contract_code    VARCHAR(50)   合同编号(唯一)
- contract_name    VARCHAR(100)  合同名称
- customer_id      BIGINT        客户ID(外键)
- opportunity_id   BIGINT        商机ID(外键)
- contract_amount  DECIMAL(15,2) 合同金额
- payment_method   VARCHAR(50)   付款方式
- sign_date        DATE          签约日期
- effective_date   DATE          生效日期
- expire_date      DATE          到期日期
- status           VARCHAR(20)   状态(草稿 审批中 生效 已完成 已终止)
- party_a          VARCHAR(50)   甲方签署人
- party_b          VARCHAR(50)   乙方签署人
- attachment       VARCHAR(200)  附件路径
- owner_id         BIGINT        所属销售用户ID(外键)
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- remark           TEXT          备注

索引:
- PRIMARY KEY (contract_id)
- UNIQUE KEY (contract_code)
- INDEX (customer_id)
- INDEX (opportunity_id)
- INDEX (status)
- INDEX (owner_id)
```

**crm_order (订单表)**
```sql
- order_id         BIGINT        主键
- order_code       VARCHAR(50)   订单编号(唯一)
- contract_id      BIGINT        合同ID(外键)
- customer_id      BIGINT        客户ID(外键)
- order_amount     DECIMAL(15,2) 订单金额
- paid_amount      DECIMAL(15,2) 已收金额
- status           VARCHAR(20)   状态(待付款 已付款 已发货 已完成)
- order_date       DATE          下单日期
- payment_date     DATE          付款日期
- delivery_date   DATE          发货日期
- payment_account  VARCHAR(100)  收款账户
- create_time      DATETIME      创建时间
- update_time      DATETIME      更新时间
- remark           TEXT          备注

索引:
- PRIMARY KEY (order_id)
- UNIQUE KEY (order_code)
- INDEX (contract_id)
- INDEX (customer_id)
- INDEX (status)
- INDEX (order_date)
```

**crm_order_item (订单明细表)**
```sql
- item_id          BIGINT        主键
- order_id         BIGINT        订单ID(外键)
- product_id       BIGINT        产品ID(外键)
- product_name     VARCHAR(100)  产品名称
- quantity         INT           数量
- unit_price       DECIMAL(15,2) 单价
- discount_rate    DECIMAL(5,2)  折扣率
- subtotal         DECIMAL(15,2) 小计

索引:
- PRIMARY KEY (item_id)
- INDEX (order_id)
- INDEX (product_id)
```

### 5.2 数据库ER关系说明

```mermaid
graph TB
    User[用户表] -->|1:N| Role[角色表]
    Role -->|1:N| RolePermission[角色权限关联表]
    Permission[权限表] -->|1:N| RolePermission
    RolePermission -.->.N. User
    RolePermission -.->.N. Permission
    
    User -->|1:N| Customer[客户表]
    User -->|1:N| Lead[线索表]
    User -->|1:N| Opportunity[商机表]
    
    Customer -->|1:N| Contact[联系人表]
    Lead -.->|1:1| Customer
    Customer -->|1:N| Opportunity
    Customer -->|1:N| Contract[合同表]
    Opportunity -->|1:N| Contract
    Contract -->|1:N| Order[订单表]
    Order -->|1:N| OrderItem[订单明细表]
    
    Opportunity -->|1:N| OpportunityProduct[商机产品关联表]
    Opportunity -->|1:N| OpportunityStageHistory[商机阶段历史表]
    
    Customer -->|1:N| FollowRecord[跟进记录表]
    Lead -->|1:N| FollowRecord
    Opportunity -->|1:N| FollowRecord
    
    ProductCategory[产品分类表] -->|1:N| Product[产品表]
    Product -->|1:N| OpportunityProduct
    Product -->|1:N| OrderItem
    
    Contact -->|1:N| FollowRecord
    
    DictType[字典类型表] -->|1:N| DictData[字典数据表]
    
    User -->|1:N| OperLog[操作日志表]
```

### 5.3 索引设计原则

- **主键索引**: 所有表自增主键
- **唯一索引**: 编号类字段（customer_code、lead_code等）
- **普通索引**: 外键字段、状态字段、时间字段、名称字段
- **联合索引**: 查询频繁的字段组合（如target_type + target_id）

## 6. 接口设计规范

### 6.1 RESTful API规范

#### 6.1.1 URL设计规范

| 资源 | URL格式 | HTTP方法 | 说明 |
|-----|---------|---------|------|
| 客户列表 | /api/customers | GET | 查询客户列表，支持分页和筛选 |
| 客户详情 | /api/customers/{id} | GET | 根据ID查询客户详情 |
| 新增客户 | /api/customers | POST | 创建新客户 |
| 修改客户 | /api/customers/{id} | PUT | 更新客户信息 |
| 删除客户 | /api/customers/{id} | DELETE | 删除客户 |
| 线索领取 | /api/leads/{id}/claim | POST | 领取线索 |
| 线索转化 | /api/leads/{id}/convert | POST | 将线索转化为客户 |
| 商机审批 | /api/opportunities/{id}/approve | POST | 审批商机 |

#### 6.1.2 HTTP方法使用规范

- **GET**: 查询资源，幂等操作
- **POST**: 创建资源，非幂等操作
- **PUT**: 完整更新资源，幂等操作
- **PATCH**: 部分更新资源，幂等操作
- **DELETE**: 删除资源，幂等操作

### 6.2 请求响应格式

#### 6.2.1 统一响应格式

**成功响应**:
```json
{
  "code": 200,
  "message": "操作成功",
  "data": {
    // 业务数据
  },
  "timestamp": 1699999999999
}
```

**分页响应**:
```json
{
  "code": 200,
  "message": "查询成功",
  "data": {
    "records": [
      // 数据列表
    ],
    "total": 100,
    "current": 1,
    "size": 10
  },
  "timestamp": 1699999999999
}
```

**错误响应**:
```json
{
  "code": 400,
  "message": "请求参数错误",
  "data": null,
  "timestamp": 1699999999999
}
```

#### 6.2.2 响应码定义

| 响应码 | 说明 |
|-------|------|
| 200 | 操作成功 |
| 400 | 请求参数错误 |
| 401 | 未登录或登录已过期 |
| 403 | 无访问权限 |
| 404 | 资源不存在 |
| 500 | 服务器内部错误 |

#### 6.2.3 分页参数规范

**请求参数**:
```json
{
  "current": 1,      // 当前页码
  "size": 10,        // 每页大小
  "keyword": "",     // 搜索关键词
  "status": "",      // 状态筛选
  "startTime": "",   // 开始时间
  "endTime": ""      // 结束时间
}
```

### 6.3 鉴权机制

#### 6.3.1 认证方式

采用JWT（JSON Web Token）进行用户认证：

1. 用户登录后服务器生成JWT Token
2. 客户端在每次请求的Header中携带Token
3. 服务器拦截器验证Token有效性

**请求头格式**:
```
Authorization: Bearer {token}
```

#### 6.3.2 接口权限控制

- **接口级权限**: 基于角色和权限编码控制，使用Spring Security或自定义拦截器
- **数据级权限**: 基于用户ID和部门ID控制数据可见范围

**权限控制流程**:
```mermaid
graph LR
    A[请求接口] --> B{验证Token}
    B -->|无效| C[返回401]
    B -->|有效| D{检查接口权限}
    D -->|无权限| E[返回403]
    D -->|有权限| F{过滤数据范围}
    F --> G[返回数据]
```

### 6.4 接口示例

#### 6.4.1 客户管理接口

**查询客户列表**:
```
GET /api/customers
Query Params:
- current: 页码
- size: 每页大小
- customerName: 客户名称(模糊查询)
- status: 客户状态
- industry: 行业
```

**创建客户**:
```
POST /api/customers
Content-Type: application/json

Request Body:
{
  "customerName": "某某公司",
  "industry": "互联网",
  "scale": "100-500人",
  "region": "北京",
  "source": "市场活动",
  "status": "潜在",
  "phone": "010-12345678",
  "contacts": [
    {
      "contactName": "张三",
      "phone": "13800138000",
      "position": "经理"
    }
  ]
}
```

**更新客户**:
```
PUT /api/customers/{id}
Content-Type: application/json

Request Body:
{
  "customerId": 1,
  "customerName": "更新后的公司名",
  "industry": "金融",
  "status": "意向"
}
```

#### 6.4.2 客户详情接口

```
GET /api/customers/{id}

Response:
{
  "code": 200,
  "message": "查询成功",
  "data": {
    "customerId": 1,
    "customerName": "某某公司",
    "industry": "互联网",
    "status": "成交",
    "contacts": [
      {
        "contactId": 1,
        "contactName": "张三",
        "phone": "13800138000"
      }
    ],
    "opportunities": [
      {
        "opportunityId": 1,
        "opportunityName": "项目采购",
        "stage": "商务谈判",
        "forecastAmount": 500000
      }
    ],
    "followRecords": [
      {
        "recordId": 1,
        "followType": "电话",
        "followTime": "2024-01-15 10:00:00",
        "content": "沟通产品需求"
      }
    ]
  }
}
```

## 7. 系统集成方案

### 7.1 前后端交互流程

#### 7.1.1 数据请求流程

```mermaid
sequenceDiagram
    participant U as 用户
    participant V as Vue前端
    participant N as Nginx
    participant S as SpringBoot后端
    participant M as MySQL数据库

    U->>V: 操作页面
    V->>V: 调用API方法
    V->>N: 发送HTTP请求
    N->>S: 转发请求
    S->>S: 验证Token和权限
    S->>M: 查询数据库
    M-->>S: 返回数据
    S->>S: 业务处理和数据封装
    S-->>N: 返回响应
    N-->>V: 返回响应
    V->>V: 更新状态
    V-->>U: 更新页面视图
```

#### 7.1.2 文件上传流程

```mermaid
sequenceDiagram
    participant U as 用户
    participant V as Vue前端
    participant N as Nginx
    participant S as SpringBoot后端
    participant F as 文件存储

    U->>V: 选择文件
    V->>N: FormData上传文件
    N->>S: 转发文件
    S->>S: 验证文件类型和大小
    S->>F: 保存文件
    F-->>S: 返回文件路径
    S-->>N: 返回文件URL
    N-->>V: 返回文件URL
    V->>V: 提交表单时附带文件URL
    S->>S: 保存文件URL到数据库
```

### 7.2 核心业务数据流转

#### 7.2.1 线索转化客户流程

```mermaid
graph TB
    Start[开始] --> Input[录入线索]
    Input --> Pool[进入线索池]
    Pool --> Assign[分配销售]
    Assign --> Follow{跟进}
    Follow -->|有效| Convert{转化?}
    Follow -->|无效| Invalid[标记无效]
    Convert -->|是| CreateCustomer[创建客户]
    Convert -->|否| NextFollow[继续跟进]
    CreateCustomer --> CreateOpp[创建商机]
    CreateOpp --> End[结束]
    NextFollow --> Follow
```

#### 7.2.2 商机成交流程

```mermaid
graph TB
    Start[创建商机] --> Stage1[初步接洽]
    Stage1 --> Stage2[需求分析]
    Stage2 --> Stage3[方案报价]
    Stage3 --> Approve{需要审批?}
    Approve -->|是| WaitApprove[等待审批]
    Approve -->|否| Stage4[商务谈判]
    WaitApprove --> ApproveResult{审批结果}
    ApproveResult -->|通过| Stage4
    ApproveResult -->|驳回| Revise[修改方案]
    Revise --> Approve
    Stage4 --> Stage5[成交赢单]
    Stage5 --> CreateContract[创建合同]
    CreateContract --> CreateOrder[创建订单]
    CreateOrder --> End[完成]
```

#### 7.2.3 跟进记录流转

```mermaid
graph TB
    User[用户] --> Plan[创建跟进计划]
    Plan --> Reminder{到提醒时间}
    Reminder --> Execute[执行跟进]
    Execute --> Type{跟进方式}
    Type -->|电话| Record1[记录内容和结果]
    Type -->|邮件| Record2[记录内容和附件]
    Type -->|上门| Record3[记录内容、纪要、照片]
    Record1 --> NextPlan[制定下次计划]
    Record2 --> NextPlan
    Record3 --> NextPlan
    NextPlan --> UpdateRelated[更新关联对象状态]
    UpdateRelated --> End[结束]
```

### 7.3 前端状态管理

#### 7.3.1 用户登录流程

```mermaid
stateDiagram-v2
    [*] --> 未登录
    未登录 --> 输入密码: 打开登录页
    输入密码 --> 验证: 提交登录表单
    验证 --> 登录成功: 验证通过
    验证 --> 登录失败: 验证失败
    登录失败 --> 输入密码
    登录成功 --> 已登录: 存储Token和用户信息
    已登录 --> 加载用户权限: 获取用户权限
    加载用户权限 --> 生成动态路由
    生成动态路由 --> [*]
```

#### 7.3.2 数据字典缓存策略

- **加载时机**: 用户登录成功后加载
- **存储位置**: Pinia Store
- **更新机制**: 管理员修改字典后通知前端刷新
- **使用方式**: 组件通过computed获取字典数据

### 7.4 异常处理机制

#### 7.4.1 前端异常处理

| 异常类型 | 处理方式 | 用户提示 |
|---------|---------|---------|
| 网络错误 | Axios拦截器捕获 | "网络异常，请检查网络连接" |
| 401未登录 | 跳转登录页 | "登录已过期，请重新登录" |
| 403无权限 | 返回上一页 | "您没有权限访问该页面" |
| 500服务器错误 | 显示错误提示 | "服务器错误，请稍后重试" |
| 业务异常 | 提示具体错误信息 | 显示后端返回的错误信息 |

#### 7.4.2 后端异常处理

```mermaid
graph TB
    A[Controller接口] --> B{是否抛出异常}
    B -->|否| C[返回正常响应]
    B -->|是| D[全局异常处理器]
    D --> E{异常类型}
    E -->|BusinessException| F[业务异常]
    E -->|MethodArgumentNotValidException| G[参数校验异常]
    E -->|Exception| H[系统异常]
    F --> I[返回业务错误码和消息]
    G --> J[返回参数错误提示]
    H --> K[返回500错误]
```

## 8. 数据一致性设计

### 8.1 事务控制

- **声明式事务**: 使用@Transactional注解控制
- **事务传播**: REQUIRED默认传播行为
- **事务隔离**: READ_COMMITTED默认隔离级别
- **回滚策略**: RuntimeException自动回滚

### 8.2 数据一致性场景

| 场景 | 保证方式 |
|-----|---------|
| 删除客户前检查关联数据 | 软删除或级联检查 |
| 商机阶段流转 | 事务包装阶段更新和历史记录插入 |
| 合同金额与订单金额一致性 | 合同保存时校验订单总金额 |
| 用户删除 | 软删除，保留历史数据不丢失 |

## 9. 总结

本架构设计文档基于需求文档，详细规划了CRM客户管理系统的技术架构，包括:

- **系统总体架构**: 采用前后端分离的分层架构，技术栈明确（Vue3+Vite+SpringBoot+MySQL）
- **前端架构设计**: 详细的项目结构、路由设计、状态管理、组件划分
- **后端架构设计**: 清晰的分层设计、模块划分、职责定义
- **数据库设计**: 完整的表结构设计、字段定义、索引设计、ER关系说明
- **接口设计规范**: RESTful规范、请求响应格式、鉴权机制
- **系统集成方案**: 前后端交互流程、核心业务数据流转、异常处理机制

设计方案覆盖了需求文档中的所有功能需求，包括客户管理、线索管理、商机管理、跟进记录、产品管理、合同订单、统计报表、系统管理等八大核心模块。

该设计方案为后续的编码实施提供了清晰的指导，可以进入任务拆解和开发阶段。
