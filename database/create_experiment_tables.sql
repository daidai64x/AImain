USE ai_course_system;

CREATE TABLE IF NOT EXISTS experiment_assignment (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    experiment_no INT NOT NULL,
    title VARCHAR(120) NOT NULL,
    description VARCHAR(1000),
    theory_content TEXT,
    requirement_content TEXT,
    max_score DECIMAL(10,2) DEFAULT 100.00,
    sort_order INT DEFAULT 0,
    status TINYINT DEFAULT 1,
    category VARCHAR(50) DEFAULT 'practical_application',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_experiment_assignment_category (category, status),
    KEY idx_experiment_assignment_sort (sort_order, experiment_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS experiment_submission (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    assignment_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    student_name VARCHAR(100),
    class_name VARCHAR(100),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    file_type VARCHAR(50),
    file_size BIGINT,
    status VARCHAR(20) DEFAULT 'pending',
    score DECIMAL(10,2),
    review_comment VARCHAR(1000),
    reviewer_id BIGINT,
    review_time DATETIME,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_experiment_submission_assignment (assignment_id),
    KEY idx_experiment_submission_user (user_id),
    KEY idx_experiment_submission_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 1, '数据清洗与特征工程', '围绕课程实验数据完成清洗、编码和特征构造。',
       '掌握缺失值处理、类别编码、特征缩放与基础特征工程方法。',
       '提交实验报告与可运行代码，说明数据处理流程、关键特征与结果分析。',
       100.00, 1, 1, 'practical_application'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'practical_application' AND experiment_no = 1);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 2, '监督学习模型对比', '训练并比较两种监督学习模型的效果。',
       '理解训练集、验证集、评估指标与模型选择的基本流程。',
       '提交模型训练记录、评价指标截图和结论说明。',
       100.00, 2, 1, 'practical_application'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'practical_application' AND experiment_no = 2);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 3, 'AI 工具辅助报告生成', '结合课程主题产出结构化实验总结。',
       '理解提示词设计、内容校验与结果复核的基本方法。',
       '提交报告文档，并说明你如何使用 AI 工具提升完成质量。',
       100.00, 3, 1, 'practical_application'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'practical_application' AND experiment_no = 3);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 4, '综合应用小项目', '完成一个面向真实场景的 AI 应用原型。',
       '综合运用数据处理、模型调用、结果解释与展示表达能力。',
       '提交项目材料、运行说明和关键结果展示。',
       100.00, 4, 1, 'practical_application'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'practical_application' AND experiment_no = 4);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 1, '线性模型建模练习', '使用线性模型完成一次基础预测任务。',
       '理解特征、目标变量、损失函数和模型评估的关系。',
       '提交建模报告与代码，说明特征选择和结果分析。',
       100.00, 1, 1, 'algorithm_modeling'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'algorithm_modeling' AND experiment_no = 1);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 2, '分类模型调参与验证', '完成一次分类任务并对参数进行对比调优。',
       '掌握交叉验证、混淆矩阵、精确率和召回率的分析方法。',
       '提交调参记录、评估结果与最终模型说明。',
       100.00, 2, 1, 'algorithm_modeling'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'algorithm_modeling' AND experiment_no = 2);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 3, '聚类建模分析', '使用聚类方法发现数据中的结构模式。',
       '理解无监督学习中的聚类目标、参数设置与结果解释。',
       '提交聚类过程、可视化结果与分析结论。',
       100.00, 3, 1, 'algorithm_modeling'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'algorithm_modeling' AND experiment_no = 3);

INSERT INTO experiment_assignment (
    experiment_no, title, description, theory_content, requirement_content, max_score, sort_order, status, category
)
SELECT 4, '算法建模综合展示', '围绕一个问题完成建模、评估与汇报。',
       '综合运用算法选择、特征处理、评价指标和可视化表达。',
       '提交 PPT 或报告，并附上核心实验结果与总结。',
       100.00, 4, 1, 'algorithm_modeling'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM experiment_assignment WHERE category = 'algorithm_modeling' AND experiment_no = 4);
