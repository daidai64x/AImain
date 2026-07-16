package com.aicourse.service.impl;

import com.aicourse.entity.AssessmentSummary;
import com.aicourse.mapper.AssessmentRecordMapper;
import com.aicourse.mapper.AssessmentSummaryMapper;
import com.aicourse.service.AssessmentSummaryService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

@Service
public class AssessmentSummaryServiceImpl extends ServiceImpl<AssessmentSummaryMapper, AssessmentSummary> implements AssessmentSummaryService {

    private static final BigDecimal BASE_SCORE = new BigDecimal("60");
    private static final BigDecimal IMPROVEMENT_RANGE = new BigDecimal("40");

    @Autowired
    private AssessmentSummaryMapper assessmentSummaryMapper;

    @Autowired
    private AssessmentRecordMapper assessmentRecordMapper;

    @Override
    public void updateSummary(Long userId, Long categoryId) {
        AssessmentSummary summary = getOne(new LambdaQueryWrapper<AssessmentSummary>()
                .eq(AssessmentSummary::getUserId, userId)
                .eq(AssessmentSummary::getCategoryId, categoryId));

        if (summary == null) {
            summary = new AssessmentSummary();
            summary.setUserId(userId);
            summary.setCategoryId(categoryId);
        }

        BigDecimal totalScore = calculateCategoryTotalScore(userId, categoryId);
        summary.setTotalScore(totalScore);
        summary.setMaxScore(new BigDecimal(100));
        summary.setLevel(calculateLevel(totalScore));

        Integer rank = assessmentSummaryMapper.getRankByScore(categoryId, totalScore);
        summary.setRankInCategory(rank != null ? rank : 1);

        Long totalUsers = count(new LambdaQueryWrapper<AssessmentSummary>()
                .eq(AssessmentSummary::getCategoryId, categoryId));
        summary.setTotalUsers(totalUsers != null ? totalUsers.intValue() : 0);

        assessmentSummaryMapper.insertOrUpdate(summary);
    }

    @Override
    public String calculateLevel(BigDecimal score) {
        if (score == null) {
            return "E";
        }
        int scoreValue = score.intValue();
        if (scoreValue >= 90) {
            return "A";
        } else if (scoreValue >= 80) {
            return "B";
        } else if (scoreValue >= 70) {
            return "C";
        } else if (scoreValue >= 60) {
            return "D";
        } else {
            return "E";
        }
    }

    private BigDecimal calculateCategoryTotalScore(Long userId, Long categoryId) {
        List<com.aicourse.entity.AssessmentRecord> records = assessmentRecordMapper.selectList(
                new LambdaQueryWrapper<com.aicourse.entity.AssessmentRecord>()
                        .eq(com.aicourse.entity.AssessmentRecord::getUserId, userId)
                        .eq(com.aicourse.entity.AssessmentRecord::getCategoryId, categoryId));

        if (records.isEmpty()) {
            return BASE_SCORE;
        }

        BigDecimal totalRate = BigDecimal.ZERO;
        int count = 0;
        for (com.aicourse.entity.AssessmentRecord record : records) {
            if (record.getScore() != null && record.getMaxScore() != null
                    && record.getMaxScore().compareTo(BigDecimal.ZERO) > 0) {
                BigDecimal rate = record.getScore()
                        .divide(record.getMaxScore(), 4, RoundingMode.HALF_UP);
                totalRate = totalRate.add(rate);
                count++;
            }
        }

        if (count > 0) {
            BigDecimal averageRate = totalRate.divide(new BigDecimal(count), 4, RoundingMode.HALF_UP);
            BigDecimal score = BASE_SCORE.add(averageRate.multiply(IMPROVEMENT_RANGE));
            return score.min(new BigDecimal("100")).setScale(2, RoundingMode.HALF_UP);
        }
        return BASE_SCORE;
    }
}
