USE ai_course_system;

CREATE TABLE IF NOT EXISTS app_knowledge_point (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    `desc` VARCHAR(500) DEFAULT NULL,
    category_group VARCHAR(100) DEFAULT NULL,
    category_name VARCHAR(100) DEFAULT NULL,
    icon_code VARCHAR(100) DEFAULT NULL,
    sort_weight INT DEFAULT 0,
    key_code VARCHAR(100) NOT NULL,
    status TINYINT DEFAULT 1,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_app_knowledge_point_key_code (key_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Prompt Design', 'Design clear prompts, constraints, and output formats for AI tools.', 'ai_application', 'Prompt Basics', 'el-icon-edit-outline', 10, 'generative-ai', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'generative-ai'
);

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Long-form Reading', 'Use AI tools to summarize documents, notes, and reading materials.', 'ai_application', 'Content Handling', 'el-icon-document', 20, 'unstructured-data', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'unstructured-data'
);

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Tool Matching', 'Choose suitable AI tools for writing, coding, image generation, translation, and search.', 'ai_application', 'Tool Choice', 'el-icon-menu', 30, 'machine-learning', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'machine-learning'
);

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Output Review', 'Check AI output for factual accuracy, logic, and copyright risk before use.', 'ai_application', 'Result Review', 'el-icon-circle-check', 40, 'metrics', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'metrics'
);

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Multimodal Creation', 'Turn AI results into course artifacts with text, images, video, and slides.', 'ai_application', 'Multimodal Tasks', 'el-icon-picture-outline', 50, 'deep-learning', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'deep-learning'
);

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code, status)
SELECT 'Online Research', 'Collect public information with AI search tools and cross-check the sources.', 'ai_application', 'Information Search', 'el-icon-search', 60, 'data-source', 1
WHERE NOT EXISTS (
    SELECT 1 FROM app_knowledge_point WHERE key_code = 'data-source'
);
