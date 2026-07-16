package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.AssessmentCategory;
import com.aicourse.entity.EthicsCaseAnswer;
import com.aicourse.entity.TestPaper;
import com.aicourse.service.AssessmentCategoryService;
import com.aicourse.service.EthicsCaseAnswerService;
import com.aicourse.service.TestPaperService;
import com.aicourse.util.AiEthicsLawScoreCalculator;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/ability")
public class AbilityProfileController {

    private static final Long AI_ETHICS_CATEGORY_ID = 6L;
    private static final BigDecimal CASE_ANALYSIS_TOTAL = new BigDecimal("100");

    @Autowired
    private AssessmentCategoryService assessmentCategoryService;

    @Autowired
    private TestPaperService testPaperService;

    @Autowired
    private EthicsCaseAnswerService ethicsCaseAnswerService;

    @GetMapping("/profile")
    public Result<Map<String, Object>> getProfile(@RequestAttribute(value = "userId", required = false) Long userId) {
        Map<String, Object> data = createDefaultProfile();
        if (userId == null) {
            data.put("aiEthicsLawDetail", AiEthicsLawScoreCalculator.calculateDetail(null, null, null, CASE_ANALYSIS_TOTAL));
            return Result.success(data);
        }

        safeApplyExistingCategoryScores(data, userId);

        TestPaper latestTest = safeGetLatestCompletedEthicsTest(userId);
        EthicsCaseAnswer latestCaseAnalysis = safeGetLatestCompletedCaseAnalysis(userId);

        BigDecimal testScore = latestTest == null ? null : latestTest.getEarnedScore();
        BigDecimal testTotal = latestTest == null ? null : latestTest.getTotalScore();
        BigDecimal caseScore = latestCaseAnalysis == null || latestCaseAnalysis.getScore() == null
                ? null
                : new BigDecimal(latestCaseAnalysis.getScore());
        BigDecimal caseTotal = latestCaseAnalysis == null ? null : CASE_ANALYSIS_TOTAL;

        int aiEthicsLaw = AiEthicsLawScoreCalculator.calculateAiEthicsLawScore(testScore, testTotal, caseScore, caseTotal);
        data.put("aiEthicsLaw", aiEthicsLaw);
        data.put("aiEthicsLawDetail", AiEthicsLawScoreCalculator.calculateDetail(testScore, testTotal, caseScore, caseTotal));
        return Result.success(data);
    }

    private Map<String, Object> createDefaultProfile() {
        Map<String, Object> data = new LinkedHashMap<>();
        data.put("professionalKnowledge", 60);
        data.put("practiceApplication", 60);
        data.put("advancedInnovation", 60);
        data.put("comprehensiveQuality", 60);
        data.put("aiApplication", 60);
        data.put("aiEthicsLaw", 0);
        return data;
    }

    private void applyExistingCategoryScores(Map<String, Object> data, Long userId) {
        List<AssessmentCategory> categories = assessmentCategoryService.getCategoriesWithScore(userId);
        for (AssessmentCategory category : categories) {
            int score = toPercent(category.getScore(), category.getMaxScore());
            String key = keyOf(category);
            if (key != null && !"aiEthicsLaw".equals(key)) {
                data.put(key, score);
            }
        }
    }

    private void safeApplyExistingCategoryScores(Map<String, Object> data, Long userId) {
        try {
            applyExistingCategoryScores(data, userId);
        } catch (RuntimeException ex) {
            // Ability profile must still render when optional assessment seed data is absent.
        }
    }

    private TestPaper safeGetLatestCompletedEthicsTest(Long userId) {
        try {
            return getLatestCompletedEthicsTest(userId);
        } catch (RuntimeException ex) {
            return null;
        }
    }

    private EthicsCaseAnswer safeGetLatestCompletedCaseAnalysis(Long userId) {
        try {
            return getLatestCompletedCaseAnalysis(userId);
        } catch (RuntimeException ex) {
            return null;
        }
    }

    private TestPaper getLatestCompletedEthicsTest(Long userId) {
        LambdaQueryWrapper<TestPaper> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TestPaper::getUserId, userId)
                .eq(TestPaper::getCategoryId, AI_ETHICS_CATEGORY_ID)
                .in(TestPaper::getStatus, 1, 2)
                .orderByDesc(TestPaper::getSubmitTime)
                .orderByDesc(TestPaper::getUpdateTime)
                .orderByDesc(TestPaper::getId)
                .last("limit 1");
        return testPaperService.getOne(wrapper, false);
    }

    private EthicsCaseAnswer getLatestCompletedCaseAnalysis(Long userId) {
        LambdaQueryWrapper<EthicsCaseAnswer> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsCaseAnswer::getUserId, userId)
                .in(EthicsCaseAnswer::getStatus, "submitted", "completed")
                .isNotNull(EthicsCaseAnswer::getScore)
                .orderByDesc(EthicsCaseAnswer::getUpdateTime)
                .orderByDesc(EthicsCaseAnswer::getCreateTime)
                .orderByDesc(EthicsCaseAnswer::getAnswerId)
                .last("limit 1");
        return ethicsCaseAnswerService.getOne(wrapper, false);
    }

    private int toPercent(BigDecimal score, BigDecimal maxScore) {
        return AiEthicsLawScoreCalculator.calculatePercentScore(score, maxScore);
    }

    private String keyOf(AssessmentCategory category) {
        if (category == null) {
            return null;
        }
        String code = category.getCode();
        Long id = category.getId();
        if ("professional_knowledge".equals(code) || Long.valueOf(1L).equals(id)) return "professionalKnowledge";
        if ("practical_ability".equals(code) || "practical_application".equals(code) || "practice_application".equals(code) || Long.valueOf(2L).equals(id)) return "practiceApplication";
        if ("innovation_ability".equals(code) || "advanced_innovation".equals(code) || Long.valueOf(3L).equals(id)) return "advancedInnovation";
        if ("comprehensive_quality".equals(code) || Long.valueOf(4L).equals(id)) return "comprehensiveQuality";
        if ("ai_application".equals(code) || Long.valueOf(5L).equals(id)) return "aiApplication";
        if ("ai_ethics".equals(code) || Long.valueOf(6L).equals(id)) return "aiEthicsLaw";
        return null;
    }
}
