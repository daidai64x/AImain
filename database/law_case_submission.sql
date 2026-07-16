-- 法律案例提交记录表
CREATE TABLE IF NOT EXISTS law_case_submission (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    law_key VARCHAR(50) NOT NULL COMMENT '所属法律类型（cyber-security/data-security/privacy/copyright）',
    title VARCHAR(255) NOT NULL COMMENT '案例标题',
    url VARCHAR(500) COMMENT '案例链接',
    description TEXT COMMENT '案例说明',
    status TINYINT DEFAULT 0 COMMENT '审核状态：0待审核 1已通过 2已拒绝',
    submitter_id BIGINT COMMENT '提交者ID',
    submitter_name VARCHAR(100) COMMENT '提交者用户名',
    remark VARCHAR(500) COMMENT '审核备注',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_law_key (law_key),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='法律案例提交记录表';
