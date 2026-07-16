USE ai_course_system;

-- Repair discussion tables to match current backend entities/mappers.
DROP TABLE IF EXISTS discussion_reply;
DROP TABLE IF EXISTS discussion_topic;

CREATE TABLE discussion_topic (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    user_id BIGINT NOT NULL,
    title VARCHAR(100) NOT NULL,
    content TEXT,
    view_count INT DEFAULT 0,
    reply_count INT DEFAULT 0,
    last_reply_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status TINYINT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_discussion_topic_category (category_id, status),
    KEY idx_discussion_topic_user (user_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE discussion_reply (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    topic_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    parent_id BIGINT DEFAULT NULL,
    reply_to_user_id BIGINT DEFAULT NULL,
    content TEXT,
    status TINYINT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    KEY idx_discussion_reply_topic (topic_id, status),
    KEY idx_discussion_reply_user (user_id, status),
    KEY idx_discussion_reply_reply_to (reply_to_user_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Repair knowledge-graph schema required by current backend.
CREATE TABLE IF NOT EXISTS kg_root (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(500),
    icon VARCHAR(100),
    color VARCHAR(20) DEFAULT '#667eea',
    status TINYINT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO kg_root (id, name, description, icon, color, status)
SELECT 1, '人工智能导论', '课程知识图谱根节点', 'el-icon-cpu', '#667eea', 1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM kg_root WHERE id = 1);

SET @has_root_id := (
    SELECT COUNT(*)
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = 'kg_big_module'
      AND column_name = 'root_id'
);
SET @sql := IF(
    @has_root_id = 0,
    'ALTER TABLE kg_big_module ADD COLUMN root_id BIGINT DEFAULT 1 AFTER id',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

UPDATE kg_big_module SET root_id = 1 WHERE root_id IS NULL OR root_id = 0;

CREATE TABLE IF NOT EXISTS kg_knowledge_point (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    small_module_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    content TEXT,
    resource_type VARCHAR(50),
    external_links TEXT,
    introduction TEXT,
    evaluation TEXT,
    video_url VARCHAR(500),
    video_title VARCHAR(100),
    resource_url VARCHAR(500),
    code_example TEXT,
    difficulty TINYINT DEFAULT 1,
    estimated_time INT DEFAULT 20,
    order_num INT DEFAULT 0,
    status TINYINT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_kg_point_small_module (small_module_id, status),
    KEY idx_kg_point_order (order_num)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET @has_kp_id := (
    SELECT COUNT(*)
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = 'study_progress'
      AND column_name = 'knowledge_point_id'
);
SET @sql := IF(
    @has_kp_id = 0,
    'ALTER TABLE study_progress ADD COLUMN knowledge_point_id BIGINT NULL AFTER small_module_id',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @has_progress_user_idx := (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'study_progress'
      AND index_name = 'idx_study_progress_user'
);
SET @sql := IF(
    @has_progress_user_idx = 0,
    'ALTER TABLE study_progress ADD INDEX idx_study_progress_user (user_id)',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @has_progress_module_idx := (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'study_progress'
      AND index_name = 'idx_study_progress_small_module'
);
SET @sql := IF(
    @has_progress_module_idx = 0,
    'ALTER TABLE study_progress ADD INDEX idx_study_progress_small_module (small_module_id)',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @has_old_progress_key := (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'study_progress'
      AND index_name = 'uk_user_module'
);
SET @sql := IF(
    @has_old_progress_key > 0,
    'ALTER TABLE study_progress DROP INDEX uk_user_module',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SET @has_new_progress_key := (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'study_progress'
      AND index_name = 'uk_user_progress'
);
SET @sql := IF(
    @has_new_progress_key = 0,
    'ALTER TABLE study_progress ADD UNIQUE KEY uk_user_progress (user_id, small_module_id, knowledge_point_id)',
    'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

INSERT INTO kg_knowledge_point (
    small_module_id,
    name,
    description,
    content,
    introduction,
    evaluation,
    difficulty,
    estimated_time,
    order_num,
    status
)
SELECT
    sm.id,
    CONCAT(sm.name, '基础'),
    CONCAT('围绕 ', sm.name, ' 的核心概念与典型方法。'),
    CONCAT('## ', sm.name, '\n\n本节梳理该模块的核心概念、常用方法与实践建议。'),
    CONCAT('学习 ', sm.name, ' 前建议先浏览模块概览，再结合课程资源完成练习。'),
    '建议结合课程资料、实验任务和讨论区进行综合学习。',
    1,
    20,
    1,
    1
FROM kg_small_module sm
WHERE NOT EXISTS (
    SELECT 1 FROM kg_knowledge_point kp WHERE kp.small_module_id = sm.id
);
