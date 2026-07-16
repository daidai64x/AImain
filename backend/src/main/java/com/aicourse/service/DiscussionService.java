package com.aicourse.service;

import com.aicourse.entity.DiscussionReply;
import com.aicourse.entity.DiscussionTopic;

import java.util.List;
import java.util.Map;

public interface DiscussionService {

    List<DiscussionTopic> getTopics(Integer categoryId, String keyword);

    DiscussionTopic getTopicDetail(Long id);

    DiscussionTopic createTopic(Long userId, Integer categoryId, String title, String content);

    List<DiscussionReply> getReplies(Long topicId);

    DiscussionReply createReply(Long userId, Long topicId, Long parentId, Long replyToUserId, String content);

    Map<String, Object> getMyDiscussions(Long userId);
}
