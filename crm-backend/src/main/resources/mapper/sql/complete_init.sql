-- CRM系统完整数据库初始化脚本

USE crm_db;

-- 插入业务表（简化版）-- 线索表
CREATE TABLE IF NOT EXISTS crm_lead (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '线索ID',
    name VARCHAR(100) NOT NULL COMMENT '线索名称',
    company VARCHAR(200) NOT NULL COMMENT '公司名称',
    industry VARCHAR(50) COMMENT '行业',
    position VARCHAR(50) COMMENT '职位',
    phone VARCHAR(20) COMMENT '电话',
    email VARCHAR(100) COMMENT '邮箱',
    stage INT DEFAULT 1 COMMENT '阶段：1-初步接触，2-需求确认，3-方案报价，4-商务谈判，5-合同签署',
    source VARCHAR(50) COMMENT '来源',
    owner_id BIGINT COMMENT '负责人ID',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='线索表';

-- 商机表
CREATE TABLE IF NOT EXISTS crm_opportunity (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '商机ID',
    name VARCHAR(100) NOT NULL COMMENT '商机名称',
    customer_id BIGINT NOT NULL COMMENT '客户ID',
    amount DECIMAL(15,2) COMMENT '商机金额',
    stage INT DEFAULT 1 COMMENT '阶段：1-初步接触，2-需求确认，3-方案报价，4-商务谈判，5-合同签署',
    owner_id BIGINT COMMENT '负责人ID',
    source VARCHAR(50) COMMENT '来源',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商机表';

-- 跟进记录表
CREATE TABLE IF NOT EXISTS crm_follow_up (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '跟进ID',
    customer_id BIGINT COMMENT '客户ID',
    lead_id BIGINT COMMENT '线索ID',
    opportunity_id BIGINT COMMENT '商机ID',
    title VARCHAR(200) NOT NULL COMMENT '跟进标题',
    content TEXT COMMENT '跟进内容',
    follow_up_time DATETIME NOT NULL COMMENT '跟进时间',
    owner_id BIGINT COMMENT '负责人ID',
    status VARCHAR(50) DEFAULT 'pending' COMMENT '状态',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='跟进记录表';

-- 产品表
CREATE TABLE IF NOT EXISTS crm_product (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '产品ID',
    name VARCHAR(100) NOT NULL COMMENT '产品名称',
    code VARCHAR(50) NOT NULL COMMENT '产品编码',
    category_id BIGINT COMMENT '分类ID',
    price DECIMAL(15,2) NOT NULL COMMENT '单价',
    unit VARCHAR(20) COMMENT '单位',
    description TEXT COMMENT '产品描述',
    status TINYINT DEFAULT 1 COMMENT '状态：0-停用，1-启用',
    sort INT DEFAULT 0 COMMENT '排序',
    remark VARCHAR(500) COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='产品表';

-- 合同表
CREATE TABLE IF NOT EXISTS crm_contract (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '合同ID',
    name VARCHAR(100) NOT NULL COMMENT '合同名称',
    contract_no VARCHAR(50) NOT NULL COMMENT '合同编号',
    customer_id BIGINT NOT NULL COMMENT '客户ID',
    amount DECIMAL(15,2) NOT NULL COMMENT '合同金额',
    start_date DATETIME COMMENT '开始日期',
    end_date DATETIME COMMENT '结束日期',
    status TINYINT DEFAULT 1 COMMENT '状态：1-草稿，2-执行中，3-已完成，4-已取消',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='合同表';

-- 订单表
CREATE TABLE IF NOT EXISTS crm_order (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
    order_no VARCHAR(50) NOT NULL COMMENT '订单编号',
    contract_id BIGINT NOT NULL COMMENT '合同ID',
    customer_id BIGINT NOT NULL COMMENT '客户ID',
    amount DECIMAL(15,2) NOT NULL COMMENT '订单金额',
    paid_amount DECIMAL(15,2) DEFAULT 0 COMMENT '已付金额',
    payment_status TINYINT DEFAULT 1 COMMENT '付款状态：1-未付款，2-部分付款，3-已付清',
    remark TEXT COMMENT '备注',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0-未删除，1-已删除'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';
