-- CRM系统数据库初始化脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS crm_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE crm_db;

-- 用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) NOT NULL COMMENT '姓名',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    avatar VARCHAR(255) COMMENT '头像',
    role_id BIGINT COMMENT '角色ID',
    department_id BIGINT COMMENT '部门ID',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID',
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_key VARCHAR(50) NOT NULL UNIQUE COMMENT '权限标识',
    sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    remark VARCHAR(500) COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 数据字典表
CREATE TABLE IF NOT EXISTS sys_dict (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '字典ID',
    dict_type VARCHAR(100) NOT NULL COMMENT '字典类型',
    dict_label VARCHAR(100) NOT NULL COMMENT '字典标签',
    dict_value VARCHAR(100) NOT NULL COMMENT '字典值',
    dict_sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    remark VARCHAR(500) COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据字典表';

-- 操作日志表
CREATE TABLE IF NOT EXISTS sys_oper_log (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '日志ID',
    username VARCHAR(50) COMMENT '用户名',
    operation VARCHAR(50) COMMENT '操作',
    method VARCHAR(100) COMMENT '方法',
    params TEXT COMMENT '参数',
    ip VARCHAR(50) COMMENT 'IP',
    user_agent VARCHAR(500) COMMENT '用户代理',
    status TINYINT COMMENT '状态：0-失败，1-成功',
    cost_time BIGINT COMMENT '耗时（毫秒）',
    error_msg VARCHAR(500) COMMENT '错误信息',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- 插入系统管理员
INSERT INTO sys_user (username, password, real_name, email, role_id, status) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZSRZyQe1q7q4G3l3l7y2', '系统管理员', 'admin@crm.com', 1, 1);

-- 插入角色数据
INSERT INTO sys_role (role_name, role_key, sort, status) VALUES
('系统管理员', 'admin', 1, 1),
('销售总监', 'sales_director', 2, 1),
('销售经理', 'sales_manager', 3, 1),
('销售人员', 'sales_staff', 4, 1),
('客服人员', 'customer_service', 5, 1);

-- 插入客户状态字典
INSERT INTO sys_dict (dict_type, dict_label, dict_value, dict_sort, status) VALUES
('customer_status', '潜在客户', 'potential', 1, 1),
('customer_status', '意向客户', 'interested', 2, 1),
('customer_status', '成交客户', 'signed', 3, 1),
('customer_status', '流失客户', 'lost', 4, 1);

-- 插入客户级别字典
INSERT INTO sys_dict (dict_type, dict_label, dict_value, dict_sort, status) VALUES
('customer_level', '普通客户', 'normal', 1, 1),
('customer_level', '重要客户', 'important', 2, 1),
('customer_level', '核心客户', 'core', 3, 1);

-- 插入线索来源字典
INSERT INTO sys_dict (dict_type, dict_label, dict_value, dict_sort, status) VALUES
('lead_source', '网站推广', 'website', 1, 1),
('lead_source', '社交媒体', 'social', 2, 1),
('lead_source', '电话咨询', 'phone', 3, 1),
('lead_source', '参加展会', 'exhibition', 4, 1),
('lead_source', '客户推荐', 'referral', 5, 1);

-- 客户表
CREATE TABLE IF NOT EXISTS crm_customer (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '客户ID',
    name VARCHAR(100) NOT NULL COMMENT '客户名称',
    company VARCHAR(200) NOT NULL COMMENT '公司名称',
    industry VARCHAR(50) COMMENT '行业',
    scale VARCHAR(50) COMMENT '公司规模',
    status VARCHAR(50) DEFAULT 'potential' COMMENT '客户状态',
    level VARCHAR(50) DEFAULT 'normal' COMMENT '客户级别',
    source VARCHAR(50) COMMENT '客户来源',
    owner_id BIGINT COMMENT '负责人ID',
    address VARCHAR(500) COMMENT '地址',
    website VARCHAR(255) COMMENT '网站',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户表';

-- 联系人表
CREATE TABLE IF NOT EXISTS crm_contact (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '联系人ID',
    customer_id BIGINT NOT NULL COMMENT '客户ID',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    position VARCHAR(50) COMMENT '职位',
    phone VARCHAR(20) COMMENT '电话',
    email VARCHAR(100) COMMENT '邮箱',
    is_primary TINYINT DEFAULT 0 COMMENT '是否主联系人：0-否，1-是',
    remark VARCHAR(500) COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='联系人表';

-- 插入商机阶段字典
INSERT INTO sys_dict (dict_type, dict_label, dict_value, dict_sort, status) VALUES
('opportunity_stage', '初步接触', 'initial', 1, 1),
('opportunity_stage', '需求确认', 'requirement', 2, 1),
('opportunity_stage', '方案报价', 'proposal', 3, 1),
('opportunity_stage', '商务谈判', 'negotiation', 4, 1),
('opportunity_stage', '合同签署', 'contract', 5, 1);
