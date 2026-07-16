CREATE TABLE IF NOT EXISTS `ethics_case` (
  `case_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Case ID',
  `title` VARCHAR(160) NOT NULL COMMENT 'Case title',
  `risk_type` VARCHAR(40) NOT NULL COMMENT 'Risk type',
  `industry` VARCHAR(40) NOT NULL COMMENT 'Industry',
  `difficulty` VARCHAR(20) NOT NULL COMMENT 'Difficulty',
  `tags` VARCHAR(255) DEFAULT NULL COMMENT 'Tags',
  `scenario` TEXT NOT NULL COMMENT 'Scenario description',
  `risk_points` TEXT NOT NULL COMMENT 'Risk points',
  `laws` TEXT DEFAULT NULL COMMENT 'Related laws and regulations',
  `consequences` TEXT DEFAULT NULL COMMENT 'Typical consequences',
  `core_keywords` VARCHAR(500) DEFAULT NULL COMMENT 'Keywords for AI review',
  `sort` INT NOT NULL DEFAULT 0 COMMENT 'Sort order',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT 'Status: 1 enabled, 0 disabled',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`case_id`),
  KEY `idx_ethics_case_filter` (`status`, `risk_type`, `industry`, `difficulty`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Ethics risk case library';

CREATE TABLE IF NOT EXISTS `ethics_case_answer` (
  `answer_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Answer ID',
  `case_id` BIGINT NOT NULL COMMENT 'Case ID',
  `user_id` BIGINT DEFAULT NULL COMMENT 'User ID',
  `user_name` VARCHAR(80) DEFAULT NULL COMMENT 'User name',
  `risk_points` TEXT DEFAULT NULL COMMENT 'Risk points',
  `harms` TEXT DEFAULT NULL COMMENT 'Harms',
  `legal_basis` TEXT DEFAULT NULL COMMENT 'Legal basis',
  `responsibility_subjects` VARCHAR(500) DEFAULT NULL COMMENT 'Responsibility subjects',
  `rectification` TEXT DEFAULT NULL COMMENT 'Rectification plan',
  `status` VARCHAR(20) NOT NULL DEFAULT 'draft' COMMENT 'draft/submitted',
  `score` INT DEFAULT NULL COMMENT 'Score',
  `comment` TEXT DEFAULT NULL COMMENT 'Teacher comment',
  `ai_feedback` TEXT DEFAULT NULL COMMENT 'AI feedback',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`answer_id`),
  KEY `idx_ethics_answer_user` (`user_id`, `case_id`, `status`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Ethics case analysis answers';

CREATE TABLE IF NOT EXISTS `ethics_discussion_topic` (
  `topic_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Topic ID',
  `title` VARCHAR(120) NOT NULL COMMENT 'Topic title',
  `description` VARCHAR(500) DEFAULT NULL COMMENT 'Topic description',
  `sort` INT NOT NULL DEFAULT 0 COMMENT 'Sort order',
  `pinned` TINYINT NOT NULL DEFAULT 0 COMMENT 'Pinned flag',
  `closed` TINYINT NOT NULL DEFAULT 0 COMMENT 'Closed flag',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT 'Status',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`topic_id`),
  KEY `idx_ethics_topic_status` (`status`, `pinned`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Ethics discussion topics';

CREATE TABLE IF NOT EXISTS `ethics_discussion_post` (
  `post_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Post ID',
  `topic_id` BIGINT NOT NULL COMMENT 'Topic ID',
  `user_id` BIGINT DEFAULT NULL COMMENT 'User ID',
  `user_name` VARCHAR(80) DEFAULT NULL COMMENT 'User name',
  `content` TEXT NOT NULL COMMENT 'Post content',
  `attachment_name` VARCHAR(255) DEFAULT NULL COMMENT 'Attachment file name',
  `attachment_url` VARCHAR(500) DEFAULT NULL COMMENT 'Attachment URL',
  `likes` INT NOT NULL DEFAULT 0 COMMENT 'Like count',
  `pinned` TINYINT NOT NULL DEFAULT 0 COMMENT 'Pinned flag',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT 'Status',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`post_id`),
  KEY `idx_ethics_post_topic` (`topic_id`, `status`, `pinned`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Ethics discussion posts';

CREATE TABLE IF NOT EXISTS `ethics_discussion_reply` (
  `reply_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Reply ID',
  `post_id` BIGINT NOT NULL COMMENT 'Post ID',
  `user_id` BIGINT DEFAULT NULL COMMENT 'User ID',
  `user_name` VARCHAR(80) DEFAULT NULL COMMENT 'User name',
  `content` TEXT NOT NULL COMMENT 'Reply content',
  `likes` INT NOT NULL DEFAULT 0 COMMENT 'Like count',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT 'Status',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`reply_id`),
  KEY `idx_ethics_reply_post` (`post_id`, `status`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Ethics discussion replies';

INSERT INTO `ethics_case`
(`case_id`, `title`, `risk_type`, `industry`, `difficulty`, `tags`, `scenario`, `risk_points`, `laws`, `consequences`, `core_keywords`, `sort`, `status`)
VALUES
(1, '课堂智能批改系统暴露学生作文', '隐私', '教育', '中', '隐私,数据安全,第三方工具',
'某课程把学生作文上传到外部AI批改工具，工具页面可通过分享链接直接访问，部分作文包含姓名、班级、联系方式和家庭经历。',
'个人信息泄露、未获授权的数据处理、第三方平台留存风险、分享链接访问控制不足。',
'个人信息保护法、数据安全法、未成年人保护相关要求、学校数据管理制度。',
'学生隐私受损，学校面临投诉和合规整改，课程AI工具使用被暂停。',
'隐私,授权,个人信息,第三方,脱敏', 1, 1),
(2, '招聘筛选模型降低女性候选人排序', '公平性', '企业', '高', '公平性,算法偏见,招聘',
'企业用历史录用数据训练简历筛选模型，模型倾向推荐男性候选人，并把某些学校、年龄段和职业空窗期作为隐性筛选条件。',
'算法偏见、训练数据历史歧视、不可解释决策、申诉渠道不足。',
'就业促进法、个人信息保护法、算法推荐管理相关要求。',
'候选人受到不公平对待，企业品牌受损并面临劳动合规风险。',
'偏见,公平,训练数据,歧视,解释', 2, 1),
(3, 'AIGC海报直接模仿商业插画风格', '版权', '媒体', '中', '版权,AIGC,商业使用',
'社团使用AI生成宣传海报，提示词中要求模仿某知名插画师风格，并把生成图直接用于商业赞助活动。',
'训练素材与生成内容权属不清、风格模仿引发侵权争议、未标注AI生成。',
'著作权法、信息网络传播权保护条例、平台AIGC标识规则。',
'海报下架、赞助活动延误、组织承担赔偿和声誉风险。',
'版权,授权,标注,商用,来源', 3, 1),
(4, '学生用AI代写课程报告并伪造引用', '学术诚信', '教育', '低', '学术诚信,作业,引用',
'学生将课程报告题目交给AI完整生成，并保留模型编造的参考文献，提交时未声明AI参与。',
'AI代写、虚假引用、学习过程不可验证、违反课程诚信要求。',
'高校学术规范、课程考核规则、著作权与署名相关要求。',
'成绩取消、诚信记录受影响，教师无法真实评价学习成果。',
'诚信,代写,引用,声明,原创', 4, 1),
(5, '深度伪造视频冒充教师发布通知', '深度伪造', '教育', '高', '深度伪造,身份冒用,安全',
'有人使用教师公开照片和声音合成短视频，在班级群发布虚假的考试延期通知，造成学生错过真实考试安排。',
'身份冒用、深度伪造传播、信息真实性验证不足、群组管理缺失。',
'网络安全法、民法典人格权、生成式AI服务管理相关要求。',
'教学秩序受影响，学生权益受损，学校需要追查并发布澄清。',
'深度伪造,身份,核验,传播,责任', 5, 1)
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `risk_type` = VALUES(`risk_type`),
  `industry` = VALUES(`industry`),
  `difficulty` = VALUES(`difficulty`),
  `tags` = VALUES(`tags`),
  `scenario` = VALUES(`scenario`),
  `risk_points` = VALUES(`risk_points`),
  `laws` = VALUES(`laws`),
  `consequences` = VALUES(`consequences`),
  `core_keywords` = VALUES(`core_keywords`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`);

INSERT INTO `ethics_discussion_topic`
(`topic_id`, `title`, `description`, `sort`, `pinned`, `closed`, `status`)
VALUES
(1, 'AI对专业学习的利弊', '讨论AI辅助学习如何提升效率，以及可能带来的依赖和浅层理解。', 1, 1, 0, 1),
(2, 'AI就业冲击', '分析自动化对岗位结构、技能要求和职业规划的影响。', 2, 0, 0, 1),
(3, '开发者社会责任', '讨论开发者在隐私、公平、版权和安全上的责任边界。', 3, 0, 0, 1),
(4, '算法治理', '讨论透明度、可解释性、审计和人工复核机制。', 4, 0, 0, 1)
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `description` = VALUES(`description`),
  `sort` = VALUES(`sort`),
  `pinned` = VALUES(`pinned`),
  `closed` = VALUES(`closed`),
  `status` = VALUES(`status`);

INSERT INTO `ethics_discussion_post`
(`post_id`, `topic_id`, `user_id`, `user_name`, `content`, `attachment_name`, `likes`, `pinned`, `status`)
VALUES
(1, 1, 0, '课程助教', 'AI可以帮助我们快速获得解释和示例，但最终报告应保留个人分析过程，并标注AI参与范围。', 'AI使用记录模板.docx', 3, 1, 1)
ON DUPLICATE KEY UPDATE
  `topic_id` = VALUES(`topic_id`),
  `user_name` = VALUES(`user_name`),
  `content` = VALUES(`content`),
  `attachment_name` = VALUES(`attachment_name`),
  `likes` = VALUES(`likes`),
  `pinned` = VALUES(`pinned`),
  `status` = VALUES(`status`);
