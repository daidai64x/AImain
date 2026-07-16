package com.aicourse.mapper;

import com.aicourse.entity.ShowcaseSubmission;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

/**
 * 优秀作品提交记录Mapper接口
 */
@Mapper
public interface ShowcaseSubmissionMapper extends BaseMapper<ShowcaseSubmission> {
    
    /**
     * 根据状态查询提交记录
     */
    @Select("SELECT * FROM showcase_submission WHERE status = #{status} ORDER BY submit_time DESC")
    List<ShowcaseSubmission> selectByStatus(@Param("status") String status);
    
    /**
     * 更新审核状态
     */
    @Update("UPDATE showcase_submission SET status = #{status}, reject_reason = #{rejectReason}, " +
            "reviewer_id = #{reviewerId}, review_time = NOW(), update_time = NOW() WHERE id = #{id}")
    int updateReviewStatus(@Param("id") Long id, 
                           @Param("status") String status, 
                           @Param("rejectReason") String rejectReason,
                           @Param("reviewerId") Long reviewerId);
}
