package com.aicourse.service.impl;

import com.aicourse.entity.DiscussionReply;
import com.aicourse.entity.DiscussionTopic;
import com.aicourse.mapper.DiscussionReplyMapper;
import com.aicourse.mapper.DiscussionTopicMapper;
import com.aicourse.service.DiscussionService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class DiscussionServiceImpl extends ServiceImpl<DiscussionTopicMapper, DiscussionTopic> implements DiscussionService {

    @Autowired
    private DiscussionTopicMapper discussionTopicMapper;

    @Autowired
    private DiscussionReplyMapper discussionReplyMapper;

    @Override
    public List<DiscussionTopic> getTopics(Integer categoryId, String keyword) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            return discussionTopicMapper.searchByKeyword(categoryId, "%" + keyword.trim() + "%");
        }
        return discussionTopicMapper.getByCategoryId(categoryId);
    }

    @Override
    public DiscussionTopic getTopicDetail(Long id) {
        DiscussionTopic topic = getById(id);
        if (topic != null && topic.getStatus() == 1) {
            discussionTopicMapper.incrementViewCount(id);
            topic.setViewCount((topic.getViewCount() != null ? topic.getViewCount() : 0) + 1);
        }
        return topic;
    }

    @Override
    @Transactional
    public DiscussionTopic createTopic(Long userId, Integer categoryId, String title, String content) {
        DiscussionTopic topic = new DiscussionTopic();
        topic.setUserId(userId);
        topic.setCategoryId(categoryId);
        topic.setTitle(title);
        topic.setContent(content);
        topic.setViewCount(0);
        topic.setReplyCount(0);
        topic.setStatus(1);
        topic.setCreateTime(LocalDateTime.now());
        topic.setUpdateTime(LocalDateTime.now());
        save(topic);
        return topic;
    }

    @Override
    public List<DiscussionReply> getReplies(Long topicId) {
        return discussionReplyMapper.getByTopicId(topicId);
    }

    @Override
    @Transactional
    public DiscussionReply createReply(Long userId, Long topicId, Long parentId, Long replyToUserId, String content) {
        DiscussionReply reply = new DiscussionReply();
        reply.setUserId(userId);
        reply.setTopicId(topicId);
        reply.setParentId(parentId != null ? parentId : 0L);
        reply.setReplyToUserId(replyToUserId != null ? replyToUserId : 0L);
        reply.setContent(content);
        reply.setStatus(1);
        reply.setCreateTime(LocalDateTime.now());
        discussionReplyMapper.insert(reply);

        discussionTopicMapper.incrementReplyCount(topicId);
        return reply;
    }

    @Override
    public Map<String, Object> getMyDiscussions(Long userId) {
        Map<String, Object> result = new HashMap<>();
        result.put("myTopics", discussionTopicMapper.getByUserId(userId));
        result.put("myReplies", discussionReplyMapper.getByUserId(userId));
        result.put("repliedToMe", discussionReplyMapper.getRepliesToUser(userId));
        return result;
    }
}
