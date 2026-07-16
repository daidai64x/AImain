package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.LawCaseSubmission;
import com.aicourse.entity.User;
import com.aicourse.service.LawCaseSubmissionService;
import com.aicourse.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/law-case")
public class LawCaseSubmissionController {

    @Autowired
    private LawCaseSubmissionService submissionService;

    @Autowired
    private UserService userService;

    @PostMapping("/submit")
    public Result<?> submitCase(@RequestBody LawCaseSubmission submission, HttpServletRequest request) {
        User user = getCurrentUser(request);
        if (user == null) {
            return Result.error("please login first");
        }

        submission.setSubmitterId(user.getId());
        submission.setSubmitterName(user.getUsername());

        boolean success = submissionService.submitCase(submission);
        if (success) {
            return Result.success("submitted");
        }
        return Result.error("submit failed");
    }

    @GetMapping("/approved")
    public Result<List<LawCaseSubmission>> getApprovedCases(@RequestParam String lawKey) {
        List<LawCaseSubmission> list = submissionService.lambdaQuery()
                .eq(LawCaseSubmission::getLawKey, lawKey)
                .eq(LawCaseSubmission::getStatus, 1)
                .orderByDesc(LawCaseSubmission::getCreateTime)
                .list();
        return Result.success(list);
    }

    @GetMapping("/approved/all")
    public Result<List<LawCaseSubmission>> getAllApprovedCases() {
        List<LawCaseSubmission> list = submissionService.lambdaQuery()
                .eq(LawCaseSubmission::getStatus, 1)
                .orderByDesc(LawCaseSubmission::getCreateTime)
                .list();
        return Result.success(list);
    }

    @GetMapping("/admin/pending")
    public Result<List<LawCaseSubmission>> getPendingCases() {
        return Result.success(submissionService.getPendingCases());
    }

    @GetMapping("/admin/approved")
    public Result<List<LawCaseSubmission>> getAdminApprovedCases() {
        return Result.success(submissionService.getApprovedCases());
    }

    @GetMapping("/admin/rejected")
    public Result<List<LawCaseSubmission>> getRejectedCases() {
        return Result.success(submissionService.getRejectedCases());
    }

    @GetMapping("/admin/stats")
    public Result<Map<String, Object>> getStats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("pending", submissionService.getPendingCases().size());
        stats.put("approved", submissionService.getApprovedCases().size());
        stats.put("rejected", submissionService.getRejectedCases().size());
        return Result.success(stats);
    }

    @PostMapping("/admin/approve/{id}")
    public Result<?> approveCase(@PathVariable Long id, @RequestParam(required = false) String remark) {
        boolean success = submissionService.approveCase(id, remark);
        if (success) {
            return Result.success("approved");
        }
        return Result.error("approve failed");
    }

    @PostMapping("/admin/reject/{id}")
    public Result<?> rejectCase(@PathVariable Long id, @RequestParam(required = false) String remark) {
        boolean success = submissionService.rejectCase(id, remark);
        if (success) {
            return Result.success("rejected");
        }
        return Result.error("reject failed");
    }

    private User getCurrentUser(HttpServletRequest request) {
        Object userIdObj = request.getAttribute("userId");
        if (userIdObj == null) {
            return null;
        }
        Long userId = Long.valueOf(userIdObj.toString());
        return userService.getById(userId);
    }
}
