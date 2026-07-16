package com.aicourse.controller;

import com.aicourse.common.Result;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/legal")
public class LegalTrainingController {

    @GetMapping("/platforms")
    public Result<List<Map<String, Object>>> getPlatforms() {
        return Result.success(buildPlatforms());
    }

    @GetMapping("/resources")
    public Result<Map<String, Object>> getResources(
            @RequestParam String type,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String category
    ) {
        List<Map<String, Object>> allItems = buildResources(type);
        List<Map<String, Object>> filteredItems = allItems.stream()
                .filter(item -> matchesKeyword(item, keyword))
                .filter(item -> matchesCategory(item, category))
                .collect(Collectors.toList());

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("platform", buildPlatforms().stream()
                .filter(item -> type.equals(item.get("type")))
                .findFirst()
                .orElse(null));
        result.put("categories", allItems.stream()
                .map(item -> String.valueOf(item.get("category")))
                .distinct()
                .collect(Collectors.toList()));
        result.put("items", filteredItems);
        result.put("total", filteredItems.size());
        return Result.success(result);
    }

    @PostMapping("/analyze")
    public Result<Map<String, Object>> analyze(@RequestBody Map<String, Object> payload) {
        String type = stringValue(payload.get("type"));
        String title = stringValue(payload.get("title"));
        String content = stringValue(payload.get("content"));
        String category = stringValue(payload.get("category"));

        List<String> risks = detectRisks(type, title, content, category);
        String riskLevel = risks.size() >= 3 ? "high" : (risks.size() == 2 ? "medium" : "low");

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("plain_explanation", buildPlainExplanation(type, title, category));
        result.put("risk_identification", risks);
        result.put("compliance_suggestions", buildSuggestions(risks));
        result.put("legal_interpretation", buildLegalInterpretation(category));
        result.put("ai_summary", buildSummary(title, risks));

        Map<String, Object> riskAnalysis = new LinkedHashMap<>();
        riskAnalysis.put("risk_level", riskLevel);
        riskAnalysis.put("risks", risks);
        result.put("risk_analysis", riskAnalysis);
        return Result.success(result);
    }

    private boolean matchesKeyword(Map<String, Object> item, String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return true;
        }
        String normalized = keyword.trim().toLowerCase(Locale.ROOT);
        String text = (stringValue(item.get("title")) + " "
                + stringValue(item.get("summary")) + " "
                + stringValue(item.get("content")) + " "
                + String.join(" ", castStringList(item.get("tags"))))
                .toLowerCase(Locale.ROOT);
        return text.contains(normalized);
    }

    private boolean matchesCategory(Map<String, Object> item, String category) {
        if (category == null || category.trim().isEmpty()) {
            return true;
        }
        return category.trim().equals(String.valueOf(item.get("category")));
    }

    private String stringValue(Object value) {
        return value == null ? "" : String.valueOf(value);
    }

    @SuppressWarnings("unchecked")
    private List<String> castStringList(Object value) {
        if (value instanceof List<?>) {
            return ((List<?>) value).stream().map(String::valueOf).collect(Collectors.toList());
        }
        return Collections.emptyList();
    }

    private List<Map<String, Object>> buildPlatforms() {
        List<Map<String, Object>> platforms = new ArrayList<>();
        platforms.add(platform(
                "baidu",
                "百度 AI 法律",
                "法律助手",
                "面向 AI 法律问答、法规理解与合规辅助的内嵌工作台。",
                "像系统里的编辑器一样，直接在这里做法条理解、责任判断和合规意见整理。",
                "适合先检索规则，再阅读案例，最后生成 AI 辅助分析。",
                "el-icon-edit-outline"
        ));
        platforms.add(platform(
                "12309",
                "中国检察网（12309）",
                "检察案例",
                "聚焦违法与检察监督案例，用于合规风险识别训练。",
                "在系统内部完成检察案例阅读、责任链拆解和整改建议训练。",
                "建议先选案例，再围绕责任主体、危害后果和风险边界展开分析。",
                "el-icon-s-claim"
        ));
        platforms.add(platform(
                "flk",
                "国家法律法规库",
                "法条查询",
                "用于法律条文检索、制度对照与规则学习。",
                "在系统内部直接做法规检索和条文对照，不需要跳到外部页面。",
                "适合输入关键词后逐条阅读法条，再结合 AI 生成通俗解释。",
                "el-icon-notebook-1"
        ));
        platforms.add(platform(
                "delilegal",
                "德里法律数据平台",
                "结构分析",
                "提供结构化法律数据，适合做趋势和差异分析。",
                "这里更像法律数据实验台，适合做标签抽取、对比分析和场景归纳。",
                "建议先阅读摘要，再分析数据标签、风险类型和案例差异。",
                "el-icon-data-analysis"
        ));
        platforms.add(platform(
                "faxin",
                "法信平台",
                "知识融合",
                "聚合法条、案例和观点，适合综合法律实训。",
                "这里适合把法条、案例和裁判观点放在一页里联动学习。",
                "适合法条、案例、观点联读后，再输出综合合规结论。",
                "el-icon-collection-tag"
        ));
        return platforms;
    }

    private Map<String, Object> platform(
            String type,
            String title,
            String subtitle,
            String description,
            String workspaceHint,
            String usageGuide,
            String icon
    ) {
        Map<String, Object> item = new LinkedHashMap<>();
        item.put("type", type);
        item.put("title", title);
        item.put("subtitle", subtitle);
        item.put("description", description);
        item.put("workspaceHint", workspaceHint);
        item.put("usageGuide", usageGuide);
        item.put("icon", icon);
        return item;
    }

    private List<Map<String, Object>> buildResources(String type) {
        Map<String, List<Map<String, Object>>> dataset = new LinkedHashMap<>();
        dataset.put("baidu", Arrays.asList(
                resource("baidu-1", type, "法规问答", "生成式 AI 使用中的个人信息边界", "AI 法律问答",
                        Arrays.asList("个人信息", "最小必要", "授权"),
                        "聚焦生成式 AI 场景中输入、训练和调用阶段的个人信息处理边界。",
                        "某单位在内部接入生成式 AI 工具时，将学生作业、员工材料和用户咨询一并作为提示词输入。该案例适合训练最小必要性、授权链条、数据脱敏和访问控制判断。",
                        "高"),
                resource("baidu-2", type, "合规助手", "AIGC 内容商用前的版权核验", "AI 法律问答",
                        Arrays.asList("AIGC", "版权", "商用"),
                        "聚焦生成内容发布前的版权来源、相似度和使用方式判断。",
                        "适合在系统内部训练如何判断训练素材来源、引用标注、相似风格风险和商业发布前的版权复核要求。",
                        "中"),
                resource("baidu-3", type, "责任判断", "平台推荐模型的公平性责任", "AI 法律问答",
                        Arrays.asList("算法公平", "推荐系统", "责任主体"),
                        "围绕平台推荐算法是否构成差别对待进行解释和责任识别。",
                        "适合训练平台、开发者、使用方之间的责任边界，以及算法可解释性、申诉机制和人工复核要求。",
                        "高")
        ));
        dataset.put("12309", Arrays.asList(
                resource("12309-1", type, "检察监督", "学生作业外传引发公益监督", "检察案例",
                        Arrays.asList("教育", "数据安全", "共享链接"),
                        "学校将学生作业上传外部 AI 工具后发生泄露。",
                        "案例强调教育机构的数据处理边界、第三方工具审核责任与内部审批流程，适合做合规责任链拆解。",
                        "高"),
                resource("12309-2", type, "检察监督", "伪造教师语音通知事件", "检察案例",
                        Arrays.asList("深度伪造", "内容真实性", "冒充"),
                        "聚焦 AI 语音生成冒充教师发布通知的风险。",
                        "案例适合训练深度伪造、身份冒用、平台审核和传播责任的综合判断。",
                        "高"),
                resource("12309-3", type, "平台治理", "自动推荐违规引流监督案", "检察案例",
                        Arrays.asList("平台责任", "推荐系统", "治理"),
                        "关注平台推荐算法诱导未成年人消费的监督路径。",
                        "重点训练平台治理义务、风险预警和内容审核留痕等要求。",
                        "中")
        ));
        dataset.put("flk", Arrays.asList(
                resource("flk-1", type, "个人信息保护法", "自动化决策与知情同意", "法律法规",
                        Arrays.asList("隐私", "自动化决策", "同意"),
                        "适合学习自动化决策、画像推荐和解释权。",
                        "内容聚焦自动化决策、公平透明、拒绝个性化推荐以及敏感信息处理要求，适合做法条对照学习。",
                        "高"),
                resource("flk-2", type, "数据安全法", "重要数据分类分级", "法律法规",
                        Arrays.asList("数据安全", "分类分级", "出境"),
                        "适合学习训练数据、共享数据和跨境流转边界。",
                        "重点关注重要数据识别、风险评估、留痕审计和安全管理制度。",
                        "高"),
                resource("flk-3", type, "著作权法", "AI 生成内容版权边界", "法律法规",
                        Arrays.asList("版权", "署名", "改编"),
                        "适合学习素材授权、引用标注和生成内容使用规则。",
                        "重点结合作品使用、署名、改编与信息网络传播权理解 AIGC 合规。",
                        "中")
        ));
        dataset.put("delilegal", Arrays.asList(
                resource("delilegal-1", type, "结构化分析", "AI 风险案例字段拆解", "法律数据",
                        Arrays.asList("结构化", "风险标签", "案例数据"),
                        "把案例拆成事实、争议点、法条依据和风险标签。",
                        "适合训练如何从复杂案例中抽取隐私、版权、公平性与平台责任等结构化字段。",
                        "中"),
                resource("delilegal-2", type, "差异对比", "同类案件裁判观点对照", "法律数据",
                        Arrays.asList("裁判对比", "法条适用", "差异"),
                        "围绕同类 AI 案件的不同裁判理由进行对比。",
                        "重点训练法条适用差异、事实细节影响和风险等级判断。",
                        "中"),
                resource("delilegal-3", type, "趋势洞察", "AI 侵权与合规争议趋势", "法律数据",
                        Arrays.asList("趋势分析", "风险热点", "行业"),
                        "从行业视角查看 AI 合规争议集中在哪些主题。",
                        "适合训练如何依据行业和场景快速定位高发合规问题。",
                        "低")
        ));
        dataset.put("faxin", Arrays.asList(
                resource("faxin-1", type, "知识融合", "平台责任与算法推荐一体检索", "法信知识",
                        Arrays.asList("平台责任", "算法推荐", "案例法条"),
                        "将案例事实、法条和裁判观点放到一处学习。",
                        "适合同页完成案例阅读、法条对照与裁判观点理解，形成学习闭环。",
                        "中"),
                resource("faxin-2", type, "学术诚信", "AI 代写与课程考核边界", "法信知识",
                        Arrays.asList("学术诚信", "教育", "AIGC"),
                        "聚焦学生使用 AI 代写、伪造引用和课程评价失真。",
                        "可用于训练对学术规范、诚信要求和教师审核责任的综合判断。",
                        "中"),
                resource("faxin-3", type, "隐私合规", "大模型训练数据使用边界", "法信知识",
                        Arrays.asList("训练数据", "隐私", "合规"),
                        "围绕训练数据授权、脱敏和最小必要性展开。",
                        "适合将法条、监管要求和案例争议放在一起做综合学习。",
                        "高")
        ));
        return dataset.getOrDefault(type, Collections.emptyList());
    }

    private Map<String, Object> resource(
            String id,
            String type,
            String category,
            String title,
            String sourceType,
            List<String> tags,
            String summary,
            String content,
            String difficulty
    ) {
        Map<String, Object> item = new LinkedHashMap<>();
        item.put("resourceId", id);
        item.put("type", type);
        item.put("category", category);
        item.put("title", title);
        item.put("sourceType", sourceType);
        item.put("tags", tags);
        item.put("summary", summary);
        item.put("content", content);
        item.put("difficulty", difficulty);
        return item;
    }

    private List<String> detectRisks(String type, String title, String content, String category) {
        String text = (type + " " + title + " " + content + " " + category).toLowerCase(Locale.ROOT);
        LinkedHashSet<String> risks = new LinkedHashSet<>();
        if (containsAny(text, "隐私", "个人信息", "人脸", "数据")) {
            risks.add("privacy");
            risks.add("data_security");
        }
        if (containsAny(text, "版权", "著作权", "作品", "aigc")) {
            risks.add("copyright");
        }
        if (containsAny(text, "公平", "歧视", "招聘", "推荐")) {
            risks.add("bias");
        }
        if (containsAny(text, "学术", "代写", "诚信")) {
            risks.add("integrity");
        }
        if (containsAny(text, "伪造", "冒充", "深度伪造")) {
            risks.add("authenticity");
        }
        if (risks.isEmpty()) {
            risks.add("compliance");
        }
        return new ArrayList<>(risks);
    }

    private boolean containsAny(String text, String... values) {
        for (String value : values) {
            if (text.contains(value.toLowerCase(Locale.ROOT))) {
                return true;
            }
        }
        return false;
    }

    private List<String> buildSuggestions(List<String> risks) {
        List<String> suggestions = new ArrayList<>();
        if (risks.contains("privacy")) {
            suggestions.add("核查个人信息收集是否超出必要范围，并补齐告知、授权、脱敏和替代方案。");
        }
        if (risks.contains("data_security")) {
            suggestions.add("建立数据分类分级、第三方工具准入审核、共享留痕和访问控制机制。");
        }
        if (risks.contains("copyright")) {
            suggestions.add("补充素材来源校验、引用标注、相似度排查和商用前版权复核。");
        }
        if (risks.contains("bias")) {
            suggestions.add("增加训练数据偏差检测、人工复核、解释说明和申诉纠偏机制。");
        }
        if (risks.contains("integrity")) {
            suggestions.add("明确 AI 使用边界，要求过程留痕、引用声明和教师复核。");
        }
        if (risks.contains("authenticity")) {
            suggestions.add("加强内容真实性核验、身份校验、深度伪造识别和传播审查。");
        }
        if (suggestions.isEmpty()) {
            suggestions.add("结合场景补充合规审查清单、审批制度和责任追踪记录。");
        }
        return suggestions;
    }

    private String buildPlainExplanation(String type, String title, String category) {
        return "该资源来自 " + type + " 的系统内嵌实训数据，当前重点主题是“" + title + "”。建议先从“"
                + category + "”角度识别事实，再对照法条和合规要求。";
    }

    private String buildLegalInterpretation(String category) {
        return "法律解释重点是先识别场景中的权利义务关系，再判断数据、内容或平台行为是否超出必要边界，最后结合“"
                + category + "”的规则要求提出整改路径。";
    }

    private String buildSummary(String title, List<String> risks) {
        return "AI 已完成对“" + title + "”的结构化阅读。当前优先关注的风险包括："
                + String.join("、", risks) + "。建议先拆事实，再逐条对照法条与合规义务。";
    }
}
