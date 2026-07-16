package com.aicourse.util;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.LinkedHashMap;
import java.util.Map;

public class AiEthicsLawScoreCalculator {

    private static final BigDecimal TEST_WEIGHT = new BigDecimal("0.7");
    private static final BigDecimal CASE_ANALYSIS_WEIGHT = new BigDecimal("0.3");
    private static final BigDecimal HUNDRED = new BigDecimal("100");

    private AiEthicsLawScoreCalculator() {
    }

    public static int calculateAiEthicsLawScore(BigDecimal testScore,
                                                BigDecimal testTotal,
                                                BigDecimal caseScore,
                                                BigDecimal caseTotal) {
        BigDecimal testPercent = percent(testScore, testTotal);
        BigDecimal casePercent = percent(caseScore, caseTotal);
        BigDecimal finalScore = testPercent.multiply(TEST_WEIGHT).add(casePercent.multiply(CASE_ANALYSIS_WEIGHT));
        return clamp(finalScore.setScale(0, RoundingMode.HALF_UP).intValue());
    }

    public static int calculatePercentScore(BigDecimal score, BigDecimal total) {
        return roundPercent(percent(score, total));
    }

    public static Map<String, Object> calculateDetail(BigDecimal testScore,
                                                      BigDecimal testTotal,
                                                      BigDecimal caseScore,
                                                      BigDecimal caseTotal) {
        BigDecimal testPercent = percent(testScore, testTotal);
        BigDecimal casePercent = percent(caseScore, caseTotal);
        int finalScore = calculateAiEthicsLawScore(testScore, testTotal, caseScore, caseTotal);

        Map<String, Object> detail = new LinkedHashMap<>();
        detail.put("testPercent", roundPercent(testPercent));
        detail.put("caseAnalysisPercent", roundPercent(casePercent));
        detail.put("testWeight", TEST_WEIGHT.doubleValue());
        detail.put("caseAnalysisWeight", CASE_ANALYSIS_WEIGHT.doubleValue());
        detail.put("latestTestScore", numberOrZero(testScore));
        detail.put("latestTestTotal", numberOrZero(testTotal));
        detail.put("caseAnalysisScore", numberOrZero(caseScore));
        detail.put("caseAnalysisTotal", numberOrZero(caseTotal));
        detail.put("finalScore", finalScore);
        return detail;
    }

    private static BigDecimal percent(BigDecimal score, BigDecimal total) {
        if (score == null || total == null || total.compareTo(BigDecimal.ZERO) <= 0) {
            return BigDecimal.ZERO;
        }
        return score.multiply(HUNDRED).divide(total, 4, RoundingMode.HALF_UP);
    }

    private static int roundPercent(BigDecimal value) {
        return clamp(value.setScale(0, RoundingMode.HALF_UP).intValue());
    }

    private static int clamp(int value) {
        return Math.max(0, Math.min(100, value));
    }

    private static Number numberOrZero(BigDecimal value) {
        if (value == null) {
            return 0;
        }
        BigDecimal normalized = value.stripTrailingZeros();
        return normalized.scale() <= 0 ? normalized.intValue() : normalized.doubleValue();
    }
}
