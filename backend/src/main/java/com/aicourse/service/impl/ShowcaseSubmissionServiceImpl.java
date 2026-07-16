package com.aicourse.service.impl;

import com.aicourse.entity.ShowcaseSubmission;
import com.aicourse.mapper.ShowcaseSubmissionMapper;
import com.aicourse.service.ShowcaseSubmissionService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 优秀作品提交记录Service实现类
 */
@Service
public class ShowcaseSubmissionServiceImpl extends ServiceImpl<ShowcaseSubmissionMapper, ShowcaseSubmission> implements ShowcaseSubmissionService {

    @Override
    public boolean submitWork(ShowcaseSubmission submission) {
        submission.setStatus("pending");
        submission.setSubmitTime(LocalDateTime.now());
        submission.setUpdateTime(LocalDateTime.now());
        // 判断是否为视频文件
        if (submission.getFileName() != null) {
            String ext = submission.getFileName().substring(submission.getFileName().lastIndexOf(".") + 1).toLowerCase();
            submission.setIsVideo(ext.equals("mp4") || ext.equals("mov") || ext.equals("avi") || ext.equals("webm") ? 1 : 0);
        }
        return this.save(submission);
    }

    @Override
    public List<ShowcaseSubmission> getPendingWorks() {
        return baseMapper.selectByStatus("pending");
    }

    @Override
    public List<ShowcaseSubmission> getApprovedWorks() {
        return baseMapper.selectByStatus("approved");
    }

    @Override
    public List<ShowcaseSubmission> getRejectedWorks() {
        return baseMapper.selectByStatus("rejected");
    }

    @Override
    public boolean approveWork(Long id, Long reviewerId) {
        return baseMapper.updateReviewStatus(id, "approved", null, reviewerId) > 0;
    }

    @Override
    public boolean rejectWork(Long id, String reason, Long reviewerId) {
        return baseMapper.updateReviewStatus(id, "rejected", reason, reviewerId) > 0;
    }
}
