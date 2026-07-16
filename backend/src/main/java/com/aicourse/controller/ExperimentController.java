package com.aicourse.controller;

import com.aicourse.common.PageResult;
import com.aicourse.common.Result;
import com.aicourse.entity.AssessmentItem;
import com.aicourse.entity.AssessmentRecord;
import com.aicourse.entity.ExperimentAssignment;
import com.aicourse.entity.ExperimentSubmission;
import com.aicourse.entity.User;
import com.aicourse.service.AssessmentItemService;
import com.aicourse.service.AssessmentRankingService;
import com.aicourse.service.AssessmentRecordService;
import com.aicourse.service.ExperimentAssignmentService;
import com.aicourse.service.ExperimentSubmissionService;
import com.aicourse.service.PracticalAbilityScoreService;
import com.aicourse.service.UserService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.interceptor.TransactionAspectSupport;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/experiment")
@CrossOrigin
public class ExperimentController {

    private static final Logger log = LoggerFactory.getLogger(ExperimentController.class);

    private static final Long PRACTICAL_CATEGORY_ID = 2L;
    private static final Long ALGORITHM_CATEGORY_ID = 4L;
    private static final String ASSESSMENT_SOURCE = "experiment_assignment";
    private static final List<String> ALLOWED_EXTENSIONS = Arrays.asList(
            "doc", "docx", "pdf", "ppt", "pptx", "zip", "rar", "7z"
    );

    @Autowired
    private ExperimentAssignmentService assignmentService;

    @Autowired
    private ExperimentSubmissionService submissionService;

    @Autowired
    private UserService userService;

    @Autowired
    private AssessmentItemService assessmentItemService;

    @Autowired
    private AssessmentRecordService assessmentRecordService;

    @Autowired
    private AssessmentRankingService assessmentRankingService;

    @Autowired
    private PracticalAbilityScoreService practicalAbilityScoreService;

    @GetMapping("/assignments")
    public Result<List<Map<String, Object>>> getAssignments(@RequestAttribute(value = "userId", required = false) Long userId,
                                                            @RequestParam(required = false) String category) {
        List<ExperimentAssignment> assignments = assignmentService.list(
                new LambdaQueryWrapper<ExperimentAssignment>()
                        .eq(ExperimentAssignment::getStatus, 1)
                        .eq(StringUtils.hasText(category), ExperimentAssignment::getCategory, category)
                        .orderByAsc(ExperimentAssignment::getSortOrder)
                        .orderByAsc(ExperimentAssignment::getExperimentNo));

        Map<Long, ExperimentSubmission> latestByAssignment = new HashMap<>();
        if (userId != null) {
            List<ExperimentSubmission> submissions = submissionService.list(
                    new LambdaQueryWrapper<ExperimentSubmission>()
                            .eq(ExperimentSubmission::getUserId, userId)
                            .orderByDesc(ExperimentSubmission::getUpdateTime));

            for (ExperimentSubmission submission : submissions) {
                latestByAssignment.putIfAbsent(submission.getAssignmentId(), submission);
            }
        }

        List<Map<String, Object>> result = assignments.stream()
                .map(assignment -> toAssignmentMap(assignment, latestByAssignment.get(assignment.getId())))
                .collect(Collectors.toList());
        return Result.success(result);
    }

    @GetMapping("/submission/{assignmentId}")
    public Result<ExperimentSubmission> getMySubmission(@RequestAttribute("userId") Long userId,
                                                        @PathVariable Long assignmentId) {
        ExperimentSubmission submission = submissionService.getOne(
                new LambdaQueryWrapper<ExperimentSubmission>()
                        .eq(ExperimentSubmission::getUserId, userId)
                        .eq(ExperimentSubmission::getAssignmentId, assignmentId)
                        .orderByDesc(ExperimentSubmission::getUpdateTime)
                        .last("LIMIT 1"));
        return Result.success(submission);
    }

    @PostMapping("/submission/{assignmentId}")
    public Result<ExperimentSubmission> uploadSubmission(@RequestAttribute("userId") Long userId,
                                                         @PathVariable Long assignmentId,
                                                         @RequestParam(value = "className", required = false) String className,
                                                         @RequestParam("file") MultipartFile file) {
        try {
            ExperimentAssignment assignment = assignmentService.getById(assignmentId);
            if (assignment == null || assignment.getStatus() == null || assignment.getStatus() != 1) {
                return Result.error("实验作业不存在或已停用");
            }
            if (file == null || file.isEmpty()) {
                return Result.error("请选择要提交的作业文件");
            }

            String originalFilename = file.getOriginalFilename();
            if (!StringUtils.hasText(originalFilename)) {
                return Result.error("文件名无效");
            }

            String extension = getExtension(originalFilename);
            if (!ALLOWED_EXTENSIONS.contains(extension)) {
                return Result.error("文件类型不支持，请上传 doc、docx、pdf、ppt、pptx、zip、rar 或 7z 文件");
            }

            ExperimentSubmission existing = submissionService.getOne(
                    new LambdaQueryWrapper<ExperimentSubmission>()
                            .eq(ExperimentSubmission::getUserId, userId)
                            .eq(ExperimentSubmission::getAssignmentId, assignmentId)
                            .orderByDesc(ExperimentSubmission::getUpdateTime)
                            .last("LIMIT 1"));
            if (existing != null && "graded".equals(existing.getStatus())) {
                return Result.error("该实验已评分，如需重交请联系管理员打回后再提交");
            }

            User user = userService.getById(userId);
            String safeName = System.currentTimeMillis() + "_" + sanitizeFilename(originalFilename);
            File uploadDir = new File(System.getProperty("user.dir"), "experiment-files");
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            File savedFile = new File(uploadDir, safeName);
            file.transferTo(savedFile);

            ExperimentSubmission submission = existing != null ? existing : new ExperimentSubmission();
            submission.setAssignmentId(assignmentId);
            submission.setUserId(userId);
            submission.setStudentName(user != null ? user.getUsername() : "学生");
            submission.setClassName(className);
            submission.setFileName(originalFilename);
            submission.setFilePath("/experiment-files/" + safeName);
            submission.setFileType(extension);
            submission.setFileSize(file.getSize());
            submission.setStatus("pending");
            submission.setScore(null);
            submission.setReviewComment(null);
            submission.setReviewerId(null);
            submission.setReviewTime(null);

            submissionService.saveOrUpdate(submission);
            return Result.success("提交成功，等待管理员审核", submission);
        } catch (Exception e) {
            log.error("Upload experiment submission failed, assignmentId={}, userId={}", assignmentId, userId, e);
            return Result.error("提交失败：" + e.getMessage());
        }
    }

    @GetMapping("/admin/submissions")
    public Result<PageResult<Map<String, Object>>> getAdminSubmissions(@RequestParam(defaultValue = "1") Long page,
                                                                       @RequestParam(defaultValue = "10") Long size,
                                                                       @RequestParam(required = false) String status,
                                                                       @RequestParam(required = false) Long assignmentId,
                                                                       @RequestParam(required = false) String category) {
        LambdaQueryWrapper<ExperimentSubmission> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StringUtils.hasText(status), ExperimentSubmission::getStatus, status);
        wrapper.eq(assignmentId != null, ExperimentSubmission::getAssignmentId, assignmentId);
        if (StringUtils.hasText(category)) {
            List<Long> assignmentIds = assignmentService.list(
                    new LambdaQueryWrapper<ExperimentAssignment>()
                            .eq(ExperimentAssignment::getCategory, category)
                            .select(ExperimentAssignment::getId))
                    .stream().map(ExperimentAssignment::getId).collect(Collectors.toList());
            if (assignmentIds.isEmpty()) {
                return Result.success(new PageResult<>(List.of(), 0L, size, page));
            }
            wrapper.in(ExperimentSubmission::getAssignmentId, assignmentIds);
        }
        wrapper.orderByDesc(ExperimentSubmission::getUpdateTime);

        Page<ExperimentSubmission> pageData = submissionService.page(new Page<>(page, size), wrapper);
        List<ExperimentAssignment> assignments = assignmentService.list();
        Map<Long, ExperimentAssignment> assignmentMap = assignments.stream()
                .collect(Collectors.toMap(ExperimentAssignment::getId, item -> item, (a, b) -> a));

        List<Map<String, Object>> records = pageData.getRecords().stream()
                .map(item -> toSubmissionMap(item, assignmentMap.get(item.getAssignmentId())))
                .collect(Collectors.toList());

        return Result.success(new PageResult<>(records, pageData.getTotal(), pageData.getSize(), pageData.getCurrent()));
    }

    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/admin/submission/{id}/grade")
    public Result<ExperimentSubmission> gradeSubmission(@RequestAttribute("userId") Long reviewerId,
                                                        @PathVariable Long id,
                                                        @RequestParam BigDecimal score,
                                                        @RequestParam(required = false) String comment) {
        if (score.compareTo(BigDecimal.ZERO) < 0 || score.compareTo(new BigDecimal("100")) > 0) {
            return Result.error("分数必须在 0-100 之间");
        }

        ExperimentSubmission submission = submissionService.getById(id);
        if (submission == null) {
            return Result.error("提交记录不存在");
        }

        try {
            submission.setStatus("graded");
            submission.setScore(score);
            submission.setReviewComment(comment);
            submission.setReviewerId(reviewerId);
            submission.setReviewTime(LocalDateTime.now());
            submissionService.updateById(submission);

            try {
                ExperimentAssignment assignment = assignmentService.getById(submission.getAssignmentId());
                Long categoryId = getCategoryIdByAssignment(assignment);
                Long itemId = getProjectAssessmentItemId(categoryId);
                if (itemId != null) {
                    assessmentRecordService.recordScore(
                            submission.getUserId(),
                            categoryId,
                            itemId,
                            score,
                            new BigDecimal("100"),
                            ASSESSMENT_SOURCE,
                            submission.getId());
                }
            } catch (Exception ae) {
                log.warn("Sync assessment record failed, submissionId={}, message={}", id, ae.getMessage());
            }

            return Result.success("评分完成", submission);
        } catch (Exception e) {
            log.error("Grade submission failed, submissionId={}, reviewerId={}", id, reviewerId, e);
            TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
            return Result.error("评分失败，数据已回滚，请稍后重试");
        }
    }

    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/admin/submission/{id}/reject")
    public Result<ExperimentSubmission> rejectSubmission(@RequestAttribute("userId") Long reviewerId,
                                                         @PathVariable Long id,
                                                         @RequestParam(required = false) String comment) {
        ExperimentSubmission submission = submissionService.getById(id);
        if (submission == null) {
            return Result.error("提交记录不存在");
        }

        try {
            submission.setStatus("rejected");
            submission.setScore(null);
            submission.setReviewComment(StringUtils.hasText(comment) ? comment : "请根据要求修改后重新提交");
            submission.setReviewerId(reviewerId);
            submission.setReviewTime(LocalDateTime.now());
            submissionService.updateById(submission);

            try {
                ExperimentAssignment assignment = assignmentService.getById(submission.getAssignmentId());
                Long categoryId = getCategoryIdByAssignment(assignment);
                assessmentRecordService.remove(new LambdaQueryWrapper<AssessmentRecord>()
                        .eq(AssessmentRecord::getUserId, submission.getUserId())
                        .eq(AssessmentRecord::getSource, ASSESSMENT_SOURCE)
                        .eq(AssessmentRecord::getSourceId, submission.getId()));
                assessmentRecordService.recalculateCategoryScore(submission.getUserId(), categoryId);
            } catch (Exception ae) {
                log.warn("Sync assessment record on reject failed, submissionId={}, message={}", id, ae.getMessage());
            }

            return Result.success("已打回该作业", submission);
        } catch (Exception e) {
            log.error("Reject submission failed, submissionId={}, reviewerId={}", id, reviewerId, e);
            TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
            return Result.error("打回失败，数据已回滚，请稍后重试");
        }
    }

    /**
     * 重置用户实践应用能力评测数据
     * 用于实验被删除后同步清理能力评测分数
     */
    @PostMapping("/reset-assessment")
    public Result<String> resetUserAssessment(@RequestAttribute("userId") Long userId) {
        try {
            // 删除用户所有实验相关的评测记录
            assessmentRecordService.remove(new LambdaQueryWrapper<AssessmentRecord>()
                    .eq(AssessmentRecord::getUserId, userId)
                    .eq(AssessmentRecord::getSource, ASSESSMENT_SOURCE));

            // 重新计算该分类的分数（会变为0）
            assessmentRecordService.recalculateCategoryScore(userId, PRACTICAL_CATEGORY_ID);

            return Result.success("实践应用能力评测数据已重置");
        } catch (Exception e) {
            log.error("Reset user assessment failed, userId={}", userId, e);
            return Result.error("重置失败：" + e.getMessage());
        }
    }

    @GetMapping("/admin/assignments")
    public Result<List<ExperimentAssignment>> getAdminAssignments() {
        return Result.success(assignmentService.list(
                new LambdaQueryWrapper<ExperimentAssignment>()
                        .orderByAsc(ExperimentAssignment::getSortOrder)
                        .orderByAsc(ExperimentAssignment::getExperimentNo)));
    }

    @GetMapping("/summary")
    public Result<Map<String, Object>> getMyPracticalSummary(@RequestAttribute(value = "userId", required = false) Long userId) {
        if (userId == null) {
            return Result.success(new HashMap<>());
        }
        return Result.success(practicalAbilityScoreService.getScoreBreakdown(userId));
    }

    @Transactional(rollbackFor = Exception.class)
    @PostMapping("/admin/submission/{id}/delete")
    public Result<String> deleteSubmission(@PathVariable Long id) {
        ExperimentSubmission submission = submissionService.getById(id);
        if (submission == null) {
            return Result.error("提交记录不存在");
        }

        try {
            deleteSubmissionFile(submission.getFilePath());

            submissionService.removeById(id);
            ExperimentAssignment assignment = assignmentService.getById(submission.getAssignmentId());
            Long categoryId = getCategoryIdByAssignment(assignment);
            assessmentRecordService.remove(new LambdaQueryWrapper<AssessmentRecord>()
                    .eq(AssessmentRecord::getUserId, submission.getUserId())
                    .eq(AssessmentRecord::getSource, ASSESSMENT_SOURCE)
                    .eq(AssessmentRecord::getSourceId, submission.getId()));
            assessmentRecordService.recalculateCategoryScore(submission.getUserId(), categoryId);
            return Result.success("删除成功");
        } catch (Exception e) {
            log.error("Delete submission failed, submissionId={}", id, e);
            TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
            return Result.error("删除失败：" + e.getMessage());
        }
    }

    private Map<String, Object> toAssignmentMap(ExperimentAssignment assignment, ExperimentSubmission submission) {
        Map<String, Object> map = new HashMap<>();
        map.put("id", assignment.getId());
        map.put("experimentNo", assignment.getExperimentNo());
        map.put("title", assignment.getTitle());
        map.put("description", assignment.getDescription());
        map.put("theoryContent", assignment.getTheoryContent());
        map.put("requirementContent", assignment.getRequirementContent());
        map.put("maxScore", assignment.getMaxScore());
        map.put("sortOrder", assignment.getSortOrder());
        map.put("status", assignment.getStatus());
        map.put("category", assignment.getCategory());
        map.put("submission", submission);
        return map;
    }

    private Map<String, Object> toSubmissionMap(ExperimentSubmission submission, ExperimentAssignment assignment) {
        Map<String, Object> map = new HashMap<>();
        map.put("id", submission.getId());
        map.put("assignmentId", submission.getAssignmentId());
        map.put("experimentNo", assignment != null ? assignment.getExperimentNo() : null);
        map.put("assignmentTitle", assignment != null ? assignment.getTitle() : "未知实验");
        map.put("category", assignment != null ? assignment.getCategory() : null);
        map.put("userId", submission.getUserId());
        map.put("studentName", submission.getStudentName());
        map.put("className", submission.getClassName());
        map.put("fileName", submission.getFileName());
        map.put("filePath", submission.getFilePath());
        map.put("fileType", submission.getFileType());
        map.put("fileSize", submission.getFileSize());
        map.put("status", submission.getStatus());
        map.put("score", submission.getScore());
        map.put("reviewComment", submission.getReviewComment());
        map.put("reviewerId", submission.getReviewerId());
        map.put("reviewTime", submission.getReviewTime());
        map.put("createTime", submission.getCreateTime());
        map.put("updateTime", submission.getUpdateTime());
        return map;
    }

    private Long getProjectAssessmentItemId(Long categoryId) {
        List<AssessmentItem> items = assessmentItemService.getByCategoryId(categoryId);
        if (items == null || items.isEmpty()) {
            return null;
        }
        for (AssessmentItem item : items) {
            if ("实验成绩".equals(item.getName())) {
                return item.getId();
            }
        }
        return items.get(0).getId();
    }

    private Long getCategoryIdByAssignment(ExperimentAssignment assignment) {
        if (assignment != null && "algorithm_modeling".equals(assignment.getCategory())) {
            return ALGORITHM_CATEGORY_ID;
        }
        return PRACTICAL_CATEGORY_ID;
    }

    private String getExtension(String filename) {
        int dotIndex = filename.lastIndexOf('.');
        if (dotIndex < 0 || dotIndex == filename.length() - 1) {
            return "";
        }
        return filename.substring(dotIndex + 1).toLowerCase(Locale.ROOT);
    }

    private String sanitizeFilename(String filename) {
        return filename.replaceAll("[\\\\/:*?\"<>|]", "_");
    }

    private void deleteSubmissionFile(String filePath) {
        if (!StringUtils.hasText(filePath)) {
            return;
        }
        String normalizedPath = filePath.startsWith("/") ? filePath.substring(1) : filePath;
        File file = new File(System.getProperty("user.dir"), normalizedPath);
        if (file.exists() && !file.delete()) {
            log.warn("Delete submission file failed: {}", file.getAbsolutePath());
        }
    }
}
