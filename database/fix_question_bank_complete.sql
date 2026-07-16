-- 检查并修复题库数据
-- 1. 首先查看 assessment_category 表的 ID
SELECT id, name FROM assessment_category ORDER BY id;

-- 2. 查看当前题库的 category_id 分布
SELECT category_id, question_type, COUNT(*) as count 
FROM question_bank 
GROUP BY category_id, question_type;

-- 3. 如果 assessment_category 的 ID 不是 1-6，需要更新题库的 category_id
-- 假设 assessment_category 的 ID 是按插入顺序为 1-6
-- 如果不是，请根据实际情况调整

-- 更新题库的 category_id 以匹配 assessment_category
-- 专业知识能力 (ID=1) 的题目
UPDATE question_bank SET category_id = 1 WHERE category_id = 1;

-- 实践应用能力 (ID=2) 的题目
UPDATE question_bank SET category_id = 2 WHERE category_id = 2;

-- AI安全与伦理 (ID=6) 的题目
UPDATE question_bank SET category_id = 6 WHERE category_id = 6;

-- 4. 为其他能力类别添加题目（如果不存在）

-- 检查能力3（高阶创新能力）是否有题目
INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '创新思维的核心要素是什么？', '["A. 知识积累", "B. 批判性思考", "C. 跟随主流", "D. 记忆能力"]', 'B', '创新思维需要批判性思考，能够质疑现有观点并提出新见解。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '以下哪种方法有助于培养创新能力？', '["A. 重复练习", "B. 多角度思考", "C. 死记硬背", "D. 模仿他人"]', 'B', '多角度思考可以帮助发现问题的新解决方案，培养创新能力。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', 'TRIZ理论主要用于什么？', '["A. 数据分析", "B. 创新问题解决", "C. 项目管理", "D. 软件开发"]', 'B', 'TRIZ是一种系统化的创新问题解决理论和方法论。', 3, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '设计思维的第一步是什么？', '["A. 原型制作", "B. 同理心理解", "C. 头脑风暴", "D. 测试验证"]', 'B', '设计思维的第一步是同理心理解，深入了解用户需求。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '以下哪个不是创新的主要障碍？', '["A. 思维定势", "B. 害怕失败", "C. 开放心态", "D. 从众心理"]', 'C', '开放心态是创新的促进因素，不是障碍。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '头脑风暴的基本原则不包括？', '["A. 延迟评判", "B. 追求数量", "C. 批评他人想法", "D. 鼓励疯狂想法"]', 'C', '头脑风暴禁止批评他人想法，以鼓励自由表达。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', 'AI领域的创新主要来源于？', '["A. 单一学科", "B. 跨学科融合", "C. 纯理论研究", "D. 纯工程实践"]', 'B', 'AI创新往往来自数学、计算机、神经科学等多学科交叉融合。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '以下哪种思维方式更有利于创新？', '["A. 发散思维", "B. 收敛思维", "C. 线性思维", "D. 惯性思维"]', 'A', '发散思维能够产生多种可能性，更有利于创新。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '创新项目的风险管理应该？', '["A. 完全避免风险", "B. 忽视风险", "C. 识别和管理风险", "D. 转移所有风险"]', 'C', '创新项目需要识别和管理风险，而不是完全避免或忽视。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 3, 'choice', '以下哪个是AI创新的成功案例？', '["A. 传统数据库", "B. ChatGPT", "C. Excel表格", "D. Word文档"]', 'B', 'ChatGPT是AI领域的重大创新，展示了大语言模型的能力。', 1, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'choice' LIMIT 1);

-- 判断题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '创新需要打破常规思维。', '正确', '创新本质上是要突破传统思维模式，寻找新的解决方案。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '失败是创新过程中不可避免的一部分。', '正确', '创新需要试错，失败可以提供宝贵的经验和教训。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '创新只需要天赋，不需要学习。', '错误', '创新需要知识积累、方法论学习和实践，不仅仅是天赋。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '跨领域合作有助于创新。', '正确', '跨领域合作可以带来不同视角和知识，促进创新。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '创新必须有完全原创的想法。', '错误', '创新可以是改进现有想法，不一定要完全原创。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '用户反馈对创新很重要。', '正确', '用户反馈可以帮助验证和改进创新方案。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '创新只发生在技术领域。', '错误', '创新可以发生在技术、商业模式、管理等各个领域。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', 'AI创新需要考虑伦理问题。', '正确', 'AI创新必须考虑伦理影响，确保技术向善。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '快速原型可以加速创新验证。', '正确', '快速原型可以快速验证想法，加速创新迭代。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'judge', '创新团队应该保持同质化。', '错误', '多元化团队可以带来不同视角，更有利于创新。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'judge' LIMIT 1);

-- 简答题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 3, 'essay', '请描述一个你认为有创新性的AI应用场景，并说明其创新点在哪里。', '答案应包含：1.具体的应用场景描述；2.清晰的创新点说明；3.可行性分析；4.潜在的社会价值。', '评分标准：创新性30%、可行性30%、社会价值20%、表达清晰度20%', 3, 20
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 3 AND question_type = 'essay' LIMIT 1);

-- 为能力4（算法建模能力）添加题目
INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '在算法建模中，第一步通常应该做什么？', '["A. 直接训练模型", "B. 明确问题类型和评价指标", "C. 随机选择算法", "D. 只看最终分数"]', 'B', '明确问题类型和评价指标是建模的起点，能决定后续数据处理和算法选择。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '分类任务常用的评价指标是？', '["A. 准确率", "B. 文件大小", "C. 屏幕亮度", "D. 下载速度"]', 'A', '准确率、召回率和F1值常用于分类模型效果评价。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '特征工程的主要目的是什么？', '["A. 删除所有数据", "B. 提升数据对模型的表达能力", "C. 增大图片尺寸", "D. 替换编程语言"]', 'B', '特征工程通过清洗、转换和构造特征，让模型更好地学习数据规律。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '以下哪个更适合处理连续数值预测问题？', '["A. 回归模型", "B. 主题颜色", "C. 文件压缩", "D. 页面跳转"]', 'A', '回归模型用于预测连续数值，例如成绩、价格或误差大小。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '模型过拟合通常表示什么？', '["A. 对训练数据记得太细，泛化能力差", "B. 数据完全丢失", "C. 网页无法打开", "D. 指标不需要计算"]', 'A', '过拟合说明模型在训练集表现很好，但面对新数据时可能效果下降。', 3, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '划分训练集和测试集的目的是什么？', '["A. 检验模型泛化能力", "B. 让文件变小", "C. 改变电脑配置", "D. 替代数据清洗"]', 'A', '测试集用于模拟未知数据，检验模型是否具有泛化能力。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '聚类算法主要用于什么场景？', '["A. 没有标签时发现数据分组", "B. 只做文字排版", "C. 删除数据库", "D. 调整显示器"]', 'A', '聚类用于无监督学习场景，可以发现样本之间的相似结构。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '推荐算法通常利用什么信息生成个性化推荐？', '["A. 用户行为和资源特征", "B. 浏览器主题", "C. 键盘颜色", "D. 随机按钮"]', 'A', '推荐算法会结合用户行为、能力短板和资源标签生成更匹配的学习建议。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '调参的主要目的是什么？', '["A. 改善模型效果和稳定性", "B. 改变网页标题", "C. 删除训练数据", "D. 取消评价指标"]', 'A', '调参通过调整模型参数或超参数，使模型在评价指标上表现更稳定。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 4, 'choice', '混淆矩阵主要用于分析什么？', '["A. 分类模型的预测结果分布", "B. 图片清晰度", "C. 文件路径", "D. 页面颜色"]', 'A', '混淆矩阵可以展示分类模型的正确预测和各类错误预测情况。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'choice' LIMIT 1);

-- 判断题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '训练集准确率很高但测试集准确率很低，可能存在过拟合。', '正确', '训练集和测试集差距过大通常说明模型泛化能力不足。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '特征归一化可以帮助部分模型更稳定地训练。', '正确', '对依赖距离或梯度优化的模型，特征尺度统一往往能提升训练稳定性。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '模型评价只需要看训练集分数。', '错误', '模型评价还需要测试集、验证集和业务解释，不能只看训练集分数。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '没有标签的数据也可以进行聚类分析。', '正确', '聚类属于无监督学习，不依赖人工标注标签。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '模型越复杂，效果一定越好。', '错误', '模型复杂度需要和数据规模、噪声、任务目标匹配，复杂模型不一定更好。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '交叉验证可以更稳健地评估模型表现。', '正确', '交叉验证通过多次划分数据，减少单次划分带来的偶然性。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '数据泄漏会让模型评估结果虚高。', '正确', '如果测试信息提前进入训练过程，评估结果会失真。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '推荐算法可以结合学生能力短板进行资源匹配。', '正确', '个性化推荐可以根据能力画像和学习记录匹配合适资源。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '准确率适用于所有不平衡分类任务。', '错误', '类别极不平衡时，仅看准确率可能误导，需要结合召回率、精确率等指标。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'judge', '特征选择可以降低噪声并提升模型可解释性。', '正确', '特征选择能够减少无关变量，降低过拟合风险并提升解释性。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'judge' LIMIT 1);

-- 简答题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 4, 'essay', '请结合一个课程案例，描述你如何完成算法建模：包括问题定义、数据与特征、算法选择、评价指标和优化思路。', '答案应包含：1.建模目标；2.数据和特征说明；3.算法选择理由；4.评价指标；5.优化思路。', '评分标准：问题抽象25%、算法选择25%、评价指标25%、优化思路25%', 3, 20
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 4 AND question_type = 'essay' LIMIT 1);
-- 为能力5（AI应用能力）添加题目
INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', '以下哪个是AI写作工具？', '["A. Photoshop", "B. ChatGPT", "C. Excel", "D. PowerPoint"]', 'B', 'ChatGPT是AI写作工具，可以生成各类文本内容。', 1, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', 'AI图像生成工具的典型代表是？', '["A. Word", "B. Midjourney", "C. Chrome", "D. Notion"]', 'B', 'Midjourney是流行的AI图像生成工具。', 1, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', '使用AI工具时应该注意什么？', '["A. 完全依赖AI", "B. 验证AI输出", "C. 不需要思考", "D. 忽略版权问题"]', 'B', 'AI输出可能存在错误，需要人工验证和判断。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', 'Prompt Engineering是指？', '["A. 软件工程", "B. 提示词优化", "C. 硬件工程", "D. 网络工程"]', 'B', 'Prompt Engineering是通过优化提示词来获得更好的AI输出。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', '以下哪个不是AI辅助编程工具？', '["A. GitHub Copilot", "B. Cursor", "C. VS Code", "D. Tabnine"]', 'C', 'VS Code是代码编辑器，本身不是AI辅助编程工具。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', 'AI翻译工具的优势是？', '["A. 完美准确", "B. 快速便捷", "C. 理解文化", "D. 替代人类"]', 'B', 'AI翻译工具的主要优势是快速便捷，但需要人工校对。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', '使用AI工具进行数据分析时，首先需要？', '["A. 直接输入数据", "B. 明确分析目标", "C. 选择最贵的工具", "D. 忽略数据质量"]', 'B', '明确分析目标是数据分析的第一步，指导后续工作。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', 'AI工具生成的内容可能存在什么问题？', '["A. 一定正确", "B. 幻觉和错误", "C. 不需要审核", "D. 完全原创"]', 'B', 'AI可能产生幻觉，生成看似合理但实际错误的内容。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', '以下哪个是AI辅助学习的好习惯？', '["A. 直接复制答案", "B. 批判性思考AI回答", "C. 不验证结果", "D. 过度依赖AI"]', 'B', '批判性思考AI回答有助于深入理解和发现潜在问题。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, options, answer, analysis, difficulty, score)
SELECT 5, 'choice', 'AI工具在创意设计中的作用是？', '["A. 替代设计师", "B. 辅助和启发", "C. 降低质量", "D. 增加成本"]', 'B', 'AI工具可以辅助设计师，提供灵感和提高效率。', 2, 10
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'choice' LIMIT 1);

-- 判断题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具可以提高工作效率。', '正确', '合理使用AI工具可以自动化重复任务，提高效率。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具的输出可以直接使用。', '错误', 'AI输出需要人工审核和修改，不能直接使用。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', '学习使用AI工具是必要的技能。', '正确', 'AI工具日益普及，掌握其使用是现代工作技能。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具可以完全替代人类工作。', '错误', 'AI工具是辅助工具，无法完全替代人类的创造力和判断力。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', '好的提示词可以改善AI输出质量。', '正确', '精心设计的提示词可以引导AI产生更好的输出。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具使用不需要学习成本。', '错误', '有效使用AI工具需要学习提示词技巧和最佳实践。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', '不同AI工具有不同的适用场景。', '正确', '根据任务选择合适的AI工具可以获得更好效果。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具可以帮助学习新知识。', '正确', 'AI可以解释概念、回答问题，辅助学习过程。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', '使用AI工具不需要考虑隐私问题。', '错误', '使用AI工具时需要注意数据隐私和安全问题。', 2, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'judge', 'AI工具的能力在不断提升。', '正确', 'AI技术快速发展，工具能力持续增强。', 1, 5
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'judge' LIMIT 1);

-- 简答题
INSERT INTO question_bank (category_id, question_type, content, answer, analysis, difficulty, score)
SELECT 5, 'essay', '请描述你如何使用AI工具解决一个实际问题，包括提示词设计和结果优化过程。', '答案应包含：1.问题描述；2.使用的AI工具；3.提示词设计思路；4.结果优化过程；5.最终效果评估。', '评分标准：问题清晰20%、工具选择合理20%、提示词设计30%、优化过程20%、效果评估10%', 3, 20
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM question_bank WHERE category_id = 5 AND question_type = 'essay' LIMIT 1);

-- 5. 最后验证
SELECT category_id, question_type, COUNT(*) as count 
FROM question_bank 
GROUP BY category_id, question_type
ORDER BY category_id, question_type;


