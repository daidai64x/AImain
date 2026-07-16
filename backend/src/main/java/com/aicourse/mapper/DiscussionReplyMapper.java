package com.aicourse.mapper;

import com.aicourse.entity.DiscussionReply;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface DiscussionReplyMapper extends BaseMapper<DiscussionReply> {

    @Select("SELECT * FROM discussion_reply WHERE topic_id = #{topicId} AND status = 1 ORDER BY create_time ASC")
    List<DiscussionReply> getByTopicId(@Param("topicId") Long topicId);

    @Select("SELECT * FROM discussion_reply WHERE topic_id IN (SELECT id FROM discussion_topic WHERE user_id = #{userId}) AND status = 1 ORDER BY create_time DESC")
    List<DiscussionReply> getRepliesByUserTopics(@Param("userId") Long userId);

    @Select("SELECT * FROM discussion_reply WHERE reply_to_user_id = #{userId} AND status = 1 ORDER BY create_time DESC")
    List<DiscussionReply> getRepliesToUser(@Param("userId") Long userId);

    @Select("SELECT * FROM discussion_reply WHERE user_id = #{userId} AND status = 1 ORDER BY create_time DESC")
    List<DiscussionReply> getByUserId(@Param("userId") Long userId);
}
