package com.aicourse.service.impl;

import com.aicourse.entity.LawCaseSubmission;
import com.aicourse.mapper.LawCaseSubmissionMapper;
import com.aicourse.service.LawCaseSubmissionService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 法律案例提交记录Service实现类
 */
@Service
public class LawCaseSubmissionServiceImpl extends ServiceImpl<LawCaseSubmissionMapper, LawCaseSubmission> implements LawCaseSubmissionService {

    @Override
    public boolean submitCase(LawCaseSubmission submission) {
        submission.setStatus(0);
        submission.setCreateTime(LocalDateTime.now());
        submission.setUpdateTime(LocalDateTime.now());
        return this.save(submission);
    }

    @Override
    public List<LawCaseSubmission> getPendingCases() {
        return baseMapper.selectByStatus(0);
    }

    @Override
    public List<LawCaseSubmission> getApprovedCases() {
        return baseMapper.selectByStatus(1);
    }

    @Override
    public List<LawCaseSubmission> getRejectedCases() {
        return baseMapper.selectByStatus(2);
    }

    @Override
    public boolean approveCase(Long id, String remark) {
        return baseMapper.updateReviewStatus(id, 1, remark) > 0;
    }

    @Override
    public boolean rejectCase(Long id, String remark) {
        return baseMapper.updateReviewStatus(id, 2, remark) > 0;
    }
}
