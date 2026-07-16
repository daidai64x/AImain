package com.aicourse.service;

import com.aicourse.entity.LawCaseSubmission;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 法律案例提交记录Service接口
 */
public interface LawCaseSubmissionService extends IService<LawCaseSubmission> {

    /**
     * 提交案例
     */
    boolean submitCase(LawCaseSubmission submission);

    /**
     * 获取待审核案例列表
     */
    List<LawCaseSubmission> getPendingCases();

    /**
     * 获取已通过案例列表
     */
    List<LawCaseSubmission> getApprovedCases();

    /**
     * 获取已拒绝案例列表
     */
    List<LawCaseSubmission> getRejectedCases();

    /**
     * 审核通过
     */
    boolean approveCase(Long id, String remark);

    /**
     * 审核拒绝
     */
    boolean rejectCase(Long id, String remark);
}
