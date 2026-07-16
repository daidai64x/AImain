package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.ShowcaseSubmission;
import com.aicourse.service.ShowcaseSubmissionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 优秀作品提交管理Controller
 */
@RestController
@RequestMapping("/api/showcase")
public class ShowcaseSubmissionController {

    @Autowired
    private ShowcaseSubmissionService submissionService;

    /**
     * 学生提交作品
     */
    @PostMapping("/submit")
    public Result<?> submitWork(@RequestBody ShowcaseSubmission submission) {
        // TODO: 从Token中获取当前用户ID
        // submission.setSubmitterId(currentUserId);
        
        boolean success = submissionService.submitWork(submission);
        if (success) {
            return Result.success("作品提交成功，请等待审核");
        } else {
            return Result.error("作品提交失败");
        }
    }

    /**
     * 获取待审核作品列表（管理员）
     */
    @GetMapping("/admin/submissions/pending")
    public Result<List<ShowcaseSubmission>> getPendingWorks() {
        List<ShowcaseSubmission> list = submissionService.getPendingWorks();
        return Result.success(list);
    }

    /**
     * 获取已通过作品列表（管理员）
     */
    @GetMapping("/admin/submissions/approved")
    public Result<List<ShowcaseSubmission>> getApprovedWorks() {
        List<ShowcaseSubmission> list = submissionService.getApprovedWorks();
        return Result.success(list);
    }

    /**
     * 获取已打回作品列表（管理员）
     */
    @GetMapping("/admin/submissions/rejected")
    public Result<List<ShowcaseSubmission>> getRejectedWorks() {
        List<ShowcaseSubmission> list = submissionService.getRejectedWorks();
        return Result.success(list);
    }

    /**
     * 获取所有审核状态统计（管理员）
     */
    @GetMapping("/admin/submissions/stats")
    public Result<Map<String, Object>> getSubmissionStats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("pending", submissionService.getPendingWorks().size());
        stats.put("approved", submissionService.getApprovedWorks().size());
        stats.put("rejected", submissionService.getRejectedWorks().size());
        return Result.success(stats);
    }

    /**
     * 审核通过（管理员）
     */
    @PostMapping("/admin/submissions/{id}/approve")
    public Result<?> approveWork(@PathVariable Long id) {
        // TODO: 从Token中获取当前管理员ID
        Long reviewerId = 1L; // 临时使用
        
        boolean success = submissionService.approveWork(id, reviewerId);
        if (success) {
            return Result.success("审核通过");
        } else {
            return Result.error("审核失败");
        }
    }

    /**
     * 审核打回（管理员）
     */
    @PostMapping("/admin/submissions/{id}/reject")
    public Result<?> rejectWork(@PathVariable Long id, @RequestBody Map<String, String> params) {
        String reason = params.get("reason");
        if (reason == null || reason.trim().isEmpty()) {
            return Result.error("请输入打回原因");
        }
        
        // TODO: 从Token中获取当前管理员ID
        Long reviewerId = 1L; // 临时使用
        
        boolean success = submissionService.rejectWork(id, reason, reviewerId);
        if (success) {
            return Result.success("已打回");
        } else {
            return Result.error("操作失败");
        }
    }

    /**
     * 删除提交记录（管理员）
     */
    @DeleteMapping("/admin/submissions/{id}")
    public Result<?> deleteSubmission(@PathVariable Long id) {
        boolean success = submissionService.removeById(id);
        if (success) {
            return Result.success("删除成功");
        } else {
            return Result.error("删除失败");
        }
    }
}
