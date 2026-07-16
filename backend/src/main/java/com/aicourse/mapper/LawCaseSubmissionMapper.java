package com.aicourse.mapper;

import com.aicourse.entity.LawCaseSubmission;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

/**
 * 法律案例提交记录Mapper接口
 */
@Mapper
public interface LawCaseSubmissionMapper extends BaseMapper<LawCaseSubmission> {

    /**
     * 根据状态查询提交记录
     */
    @Select("SELECT * FROM law_case_submission WHERE status = #{status} ORDER BY create_time DESC")
    List<LawCaseSubmission> selectByStatus(@Param("status") Integer status);

    /**
     * 更新审核状态
     */
    @Update("UPDATE law_case_submission SET status = #{status}, remark = #{remark}, update_time = NOW() WHERE id = #{id}")
    int updateReviewStatus(@Param("id") Long id,
                           @Param("status") Integer status,
                           @Param("remark") String remark);
}
