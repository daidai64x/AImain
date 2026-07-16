package com.aicourse.service;

import com.aicourse.entity.ShowcaseSubmission;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 优秀作品提交记录Service接口
 */
public interface ShowcaseSubmissionService extends IService<ShowcaseSubmission> {
    
    /**
     * 提交作品
     */
    boolean submitWork(ShowcaseSubmission submission);
    
    /**
     * 获取待审核作品列表
     */
    List<ShowcaseSubmission> getPendingWorks();
    
    /**
     * 获取已通过作品列表
     */
    List<ShowcaseSubmission> getApprovedWorks();
    
    /**
     * 获取已打回作品列表
     */
    List<ShowcaseSubmission> getRejectedWorks();
    
    /**
     * 审核通过
     */
    boolean approveWork(Long id, Long reviewerId);
    
    /**
     * 审核打回
     */
    boolean rejectWork(Long id, String reason, Long reviewerId);
}
