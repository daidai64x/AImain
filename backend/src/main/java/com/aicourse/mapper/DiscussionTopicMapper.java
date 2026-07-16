package com.aicourse.mapper;

import com.aicourse.entity.DiscussionTopic;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

public interface DiscussionTopicMapper extends BaseMapper<DiscussionTopic> {

    @Select("SELECT * FROM discussion_topic WHERE category_id = #{categoryId} AND status = 1 ORDER BY last_reply_time DESC, create_time DESC")
    List<DiscussionTopic> getByCategoryId(@Param("categoryId") Integer categoryId);

    @Select("SELECT * FROM discussion_topic WHERE category_id = #{categoryId} AND status = 1 AND (title LIKE #{keyword} OR content LIKE #{keyword}) ORDER BY last_reply_time DESC, create_time DESC")
    List<DiscussionTopic> searchByKeyword(@Param("categoryId") Integer categoryId, @Param("keyword") String keyword);

    @Select("SELECT * FROM discussion_topic WHERE user_id = #{userId} AND status = 1 ORDER BY create_time DESC")
    List<DiscussionTopic> getByUserId(@Param("userId") Long userId);

    @Update("UPDATE discussion_topic SET view_count = view_count + 1 WHERE id = #{id}")
    void incrementViewCount(@Param("id") Long id);

    @Update("UPDATE discussion_topic SET reply_count = reply_count + 1, last_reply_time = NOW() WHERE id = #{id}")
    void incrementReplyCount(@Param("id") Long id);
}
