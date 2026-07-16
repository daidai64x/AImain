-- 讨论话题表
CREATE TABLE IF NOT EXISTS `discussion_topic` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL COMMENT '所属能力分类ID（5=AI应用能力）',
  `user_id` bigint NOT NULL COMMENT '发布者ID',
  `title` varchar(200) NOT NULL COMMENT '话题标题',
  `content` text NOT NULL COMMENT '话题内容（富文本HTML）',
  `view_count` int DEFAULT 0 COMMENT '浏览数',
  `reply_count` int DEFAULT 0 COMMENT '回复数',
  `last_reply_time` datetime DEFAULT NULL COMMENT '最后回复时间',
  `status` tinyint DEFAULT 1 COMMENT '1正常 0隐藏',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_category_id` (`category_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='讨论话题表';

-- 讨论回复表
CREATE TABLE IF NOT EXISTS `discussion_reply` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `topic_id` bigint NOT NULL COMMENT '话题ID',
  `user_id` bigint NOT NULL COMMENT '回复者ID',
  `parent_id` bigint DEFAULT 0 COMMENT '父回复ID（0=直接回复话题）',
  `reply_to_user_id` bigint DEFAULT 0 COMMENT '被回复用户ID',
  `content` text NOT NULL COMMENT '回复内容',
  `status` tinyint DEFAULT 1 COMMENT '1正常 0隐藏',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_topic_id` (`topic_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_reply_to_user_id` (`reply_to_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='讨论回复表';
