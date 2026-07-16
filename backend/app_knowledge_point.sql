CREATE TABLE IF NOT EXISTS app_knowledge_point (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '知识点ID',
    title VARCHAR(200) NOT NULL COMMENT '知识点标题',
    `desc` VARCHAR(500) COMMENT '知识点描述',
    category_group VARCHAR(10) NOT NULL COMMENT '分组标签: A/B/C/D',
    category_name VARCHAR(100) COMMENT '分组名称',
    icon_code VARCHAR(50) COMMENT '图标编码',
    sort_weight INT DEFAULT 5 COMMENT '排序权重',
    key_code VARCHAR(100) NOT NULL COMMENT '前端路由key',
    status INT DEFAULT 1 COMMENT '状态: 1-启用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI工具知识点表';

INSERT INTO app_knowledge_point (title, `desc`, category_group, category_name, icon_code, sort_weight, key_code) VALUES
('提示词设计', '用清晰上下文、约束和示例提高 AI 输出质量', 'A', '核心工具思维方法论基础', 'el-icon-edit-outline', 1, 'app-prompt-design'),
('AI 工具匹配', '根据写作、编程、绘图、翻译等任务选择合适工具', 'A', '核心工具思维方法论基础', 'el-icon-menu', 2, 'app-tool-match'),
('AI 输出校验', '检查事实准确性、逻辑一致性和引用可靠性', 'A', '核心工具思维方法论基础', 'el-icon-finished', 3, 'app-output-verify'),
('AI 辅助学习流程', '把 AI 工具融入预习、练习、复盘和项目制作', 'A', '核心工具思维方法论基础', 'el-icon-guide', 4, 'app-learning-flow'),
('生成式 AI 工作原理', '理解 AI 如何根据输入模式生成文本、图像和代码', 'B', 'AI 工具认知理解', 'el-icon-cpu', 1, 'app-genai-principle'),
('AI 模型差异与选择', '了解不同 AI 模型的能力边界、适用场景和局限', 'B', 'AI 工具认知理解', 'el-icon-s-operation', 2, 'app-model-select'),
('AI 输入输出格式', '掌握各工具支持的文件类型、长度限制和处理方式', 'B', 'AI 工具认知理解', 'el-icon-document', 3, 'app-io-format'),
('人机协作思维模式', '理解人负责判断、AI 负责生成的基本协作框架', 'B', 'AI 工具认知理解', 'el-icon-connection', 4, 'app-human-ai-collab'),
('问题拆解与任务分解', '将复杂学习任务拆分为 AI 可辅助执行的子任务', 'C', 'AI 应用方法论进阶策略框架', 'el-icon-s-grid', 1, 'app-task-decompose'),
('多轮迭代优化策略', '通过追问、修正和细化来逐步优化 AI 输出质量', 'C', 'AI 应用方法论进阶策略框架', 'el-icon-refresh', 2, 'app-iterate-optimize'),
('AI 输出质量评估框架', '建立准确性、完整性、相关性三维评判标准', 'C', 'AI 应用方法论进阶策略框架', 'el-icon-data-analysis', 3, 'app-quality-eval'),
('多工具组合使用思路', '串联对话、绘图、文档等工具完成复杂工作流', 'C', 'AI 应用方法论进阶策略框架', 'el-icon-link', 4, 'app-multi-tool'),
('AI 辅助与学术诚信边界', '明确课程作业中使用 AI 的合理范围与标注规范', 'D', 'AI 使用规范素养', 'el-icon-medal', 1, 'app-academic-integrity'),
('AI 信息可信度判断', '识别 AI 生成内容中的事实错误、逻辑漏洞和幻觉', 'D', 'AI 使用规范素养', 'el-icon-warning-outline', 2, 'app-credibility'),
('AI 工具安全使用意识', '了解数据隐私保护、敏感信息回避的基本原则', 'D', 'AI 使用规范素养', 'el-icon-lock', 3, 'app-safety-awareness'),
('AI 学习反思与元认知', '评估 AI 对自己学习效率、深度和自主性的影响', 'D', 'AI 使用规范素养', 'el-icon-s-flag', 4, 'app-metacognition');
