package com.aicourse.service.impl;

import com.aicourse.entity.AssessmentRecord;
import com.aicourse.entity.ExperimentAssignment;
import com.aicourse.entity.ExperimentSubmission;
import com.aicourse.mapper.AssessmentRecordMapper;
import com.aicourse.service.ExperimentAssignmentService;
import com.aicourse.service.ExperimentSubmissionService;
import com.aicourse.service.PracticalAbilityScoreService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class PracticalAbilityScoreServiceImpl implements PracticalAbilityScoreService {

    private static final BigDecimal HUNDRED = new BigDecimal("100");
    private static final BigDecimal EXPERIMENT_WEIGHT = new BigDecimal("0.60");
    private static final BigDecimal TEST_WEIGHT = new BigDecimal("0.40");
    private static final Long PRACTICAL_CATEGORY_ID = 2L;
    private static final String STATUS_GRADED = "graded";
    private static final String STATUS_PENDING = "pending";
    private static final String STATUS_REJECTED = "rejected";
    private static final String SOURCE_TEST = "test";

    @Autowired
    private ExperimentAssignmentService experimentAssignmentService;

    @Autowired
    private ExperimentSubmissionService experimentSubmissionService;

    @Autowired
    private AssessmentRecordMapper assessmentRecordMapper;

    @Override
    public BigDecimal calculateTotalScore(Long userId) {
        Object totalScore = getScoreBreakdown(userId).get("totalScore");
        return totalScore instanceof BigDecimal ? (BigDecimal) totalScore : BigDecimal.ZERO;
    }

    @Override
    public Map<String, Object> getScoreBreakdown(Long userId) {
        Map<String, Object> result = new HashMap<>();

        List<ExperimentAssignment> assignments = experimentAssignmentService.list(
                new LambdaQueryWrapper<ExperimentAssignment>()
                        .eq(ExperimentAssignment::getStatus, 1)
                        .orderByAsc(ExperimentAssignment::getSortOrder)
                        .orderByAsc(ExperimentAssignment::getExperimentNo)
                        .orderByAsc(ExperimentAssignment::getId));

        List<ExperimentSubmission> submissions = experimentSubmissionService.list(
                new LambdaQueryWrapper<ExperimentSubmission>()
                        .eq(ExperimentSubmission::getUserId, userId)
                        .orderByDesc(ExperimentSubmission::getUpdateTime)
                        .orderByDesc(ExperimentSubmission::getId));

        Map<Long, ExperimentSubmission> latestSubmissionByAssignment = new LinkedHashMap<>();
        for (ExperimentSubmission submission : submissions) {
            latestSubmissionByAssignment.putIfAbsent(submission.getAssignmentId(), submission);
        }

        int totalAssignments = assignments.size();
        int gradedCount = 0;
        int pendingCount = 0;
        int rejectedCount = 0;
        int unsubmittedCount = 0;

        BigDecimal experimentNormalizedTotal = BigDecimal.ZERO;
        for (ExperimentAssignment assignment : assignments) {
            ExperimentSubmission submission = latestSubmissionByAssignment.get(assignment.getId());
            if (submission == null) {
                unsubmittedCount++;
                continue;
            }

            if (STATUS_GRADED.equals(submission.getStatus())
                    && submission.getScore() != null) {
                gradedCount++;
                experimentNormalizedTotal = experimentNormalizedTotal.add(
                        normalizeScore(submission.getScore(), assignment.getMaxScore()));
            } else if (STATUS_PENDING.equals(submission.getStatus())) {
                pendingCount++;
            } else if (STATUS_REJECTED.equals(submission.getStatus())) {
                rejectedCount++;
            } else {
                unsubmittedCount++;
            }
        }

        BigDecimal experimentScore = BigDecimal.ZERO;
        if (totalAssignments > 0) {
            experimentScore = experimentNormalizedTotal
                    .divide(new BigDecimal(totalAssignments), 2, RoundingMode.HALF_UP);
        }
        BigDecimal experimentWeightedScore = experimentScore.multiply(HUNDRED.multiply(EXPERIMENT_WEIGHT))
                .divide(HUNDRED, 2, RoundingMode.HALF_UP);

        AssessmentRecord bestTestRecord = getBestTestRecord(userId);
        BigDecimal testScore = bestTestRecord == null
                ? BigDecimal.ZERO
                : normalizeScore(bestTestRecord.getScore(), bestTestRecord.getMaxScore());
        BigDecimal testWeightedScore = testScore.multiply(HUNDRED.multiply(TEST_WEIGHT))
                .divide(HUNDRED, 2, RoundingMode.HALF_UP);

        BigDecimal totalScore = experimentWeightedScore.add(testWeightedScore).setScale(2, RoundingMode.HALF_UP);

        result.put("formula", "实验 60% + 能力测评 40%");
        result.put("scoreHint", "能力测评分取历次测试最高分");
        result.put("experimentWeight", EXPERIMENT_WEIGHT);
        result.put("testWeight", TEST_WEIGHT);
        result.put("totalAssignments", totalAssignments);
        result.put("gradedCount", gradedCount);
        result.put("pendingCount", pendingCount);
        result.put("rejectedCount", rejectedCount);
        result.put("unsubmittedCount", unsubmittedCount);
        result.put("experimentScore", experimentScore);
        result.put("experimentWeightedScore", experimentWeightedScore);
        result.put("testScore", testScore);
        result.put("testWeightedScore", testWeightedScore);
        result.put("totalScore", totalScore);
        return result;
    }

    private AssessmentRecord getBestTestRecord(Long userId) {
        List<AssessmentRecord> records = assessmentRecordMapper.selectList(
                new LambdaQueryWrapper<AssessmentRecord>()
                        .eq(AssessmentRecord::getUserId, userId)
                        .eq(AssessmentRecord::getCategoryId, PRACTICAL_CATEGORY_ID)
                        .eq(AssessmentRecord::getSource, SOURCE_TEST));
        return records.stream()
                .max((a, b) -> {
                    BigDecimal sa = normalizeScore(a.getScore(), a.getMaxScore());
                    BigDecimal sb = normalizeScore(b.getScore(), b.getMaxScore());
                    return sa.compareTo(sb);
                })
                .orElse(null);
    }

    private BigDecimal normalizeScore(BigDecimal score, BigDecimal maxScore) {
        if (score == null) {
            return BigDecimal.ZERO;
        }
        BigDecimal safeMaxScore = (maxScore == null || maxScore.compareTo(BigDecimal.ZERO) <= 0)
                ? HUNDRED
                : maxScore;
        return score.multiply(HUNDRED).divide(safeMaxScore, 2, RoundingMode.HALF_UP);
    }
}
