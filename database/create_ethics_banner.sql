CREATE TABLE IF NOT EXISTS `ethics_banner` (
  `banner_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'Banner ID',
  `title` VARCHAR(100) NOT NULL COMMENT 'Title',
  `subtitle` VARCHAR(255) DEFAULT NULL COMMENT 'Subtitle',
  `image_url` VARCHAR(500) DEFAULT NULL COMMENT 'Image URL',
  `link_url` VARCHAR(500) DEFAULT NULL COMMENT 'Click target URL',
  `sort` INT NOT NULL DEFAULT 0 COMMENT 'Sort order',
  `status` TINYINT NOT NULL DEFAULT 1 COMMENT 'Status: 1 enabled, 0 disabled',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT 'Create time',
  `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Update time',
  PRIMARY KEY (`banner_id`),
  KEY `idx_status_sort` (`status`, `sort`, `banner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI safety and ethics banners';

INSERT INTO `ethics_banner`
(`banner_id`, `title`, `subtitle`, `image_url`, `link_url`, `sort`, `status`)
VALUES
(1, 'AI Safety Compliance', 'Build trustworthy, auditable and accountable AI systems', '/research-papers/tang-2022/cover.jpg', '/ability/6/knowledge/safety-privacy', 1, 1),
(2, 'Algorithm Fairness Governance', 'Identify bias risks and improve model decision transparency', '/research-papers/lu-2022/cover.jpg', '/ability/6/knowledge/safety-bias', 2, 1),
(3, 'Responsible AI Practice', 'Define responsible usage boundaries for privacy, copyright and integrity', '/images/knowledge-tree.png', '/ability/6/knowledge/safety-integrity', 3, 1)
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `subtitle` = VALUES(`subtitle`),
  `image_url` = VALUES(`image_url`),
  `link_url` = VALUES(`link_url`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`);
