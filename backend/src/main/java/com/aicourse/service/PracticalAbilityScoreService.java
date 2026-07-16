package com.aicourse.service;

import java.math.BigDecimal;
import java.util.Map;

public interface PracticalAbilityScoreService {

    Long PRACTICAL_CATEGORY_ID = 2L;

    BigDecimal calculateTotalScore(Long userId);

    Map<String, Object> getScoreBreakdown(Long userId);
}
