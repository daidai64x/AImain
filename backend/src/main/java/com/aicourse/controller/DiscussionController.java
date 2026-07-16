package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.DiscussionReply;
import com.aicourse.entity.DiscussionTopic;
import com.aicourse.entity.User;
import com.aicourse.service.DiscussionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/discussion")
public class DiscussionController {

    @Autowired
    private DiscussionService discussionService;

    @GetMapping("/topics")
    public Result getTopics(@RequestParam Integer categoryId,
                            @RequestParam(required = false) String keyword) {
        List<DiscussionTopic> topics = discussionService.getTopics(categoryId, keyword);
        return Result.success(topics);
    }

    @GetMapping("/topic/{id}")
    public Result getTopicDetail(@PathVariable Long id) {
        DiscussionTopic topic = discussionService.getTopicDetail(id);
        if (topic == null) {
            return Result.error("话题不存在");
        }
        Map<String, Object> result = new HashMap<>();
        result.put("topic", topic);
        result.put("replies", discussionService.getReplies(id));
        return Result.success(result);
    }

    @PostMapping("/topic")
    public Result createTopic(@RequestBody Map<String, String> body,
                              HttpServletRequest request) {
        User user = (User) request.getAttribute("user");
        if (user == null) {
            return Result.error("请先登录");
        }

        String title = body.get("title");
        String content = body.get("content");
        String categoryIdStr = body.get("categoryId");

        if (title == null || title.trim().isEmpty()) {
            return Result.error("标题不能为空");
        }
        if (content == null || content.trim().isEmpty()) {
            return Result.error("内容不能为空");
        }
        if (categoryIdStr == null || categoryIdStr.isEmpty()) {
            return Result.error("分类ID不能为空");
        }

        Integer categoryId = Integer.parseInt(categoryIdStr);
        DiscussionTopic topic = discussionService.createTopic(user.getId(), categoryId, title.trim(), content);

        Map<String, Object> result = new HashMap<>();
        result.put("id", topic.getId());
        return Result.success("发布成功", result);
    }

    @GetMapping("/topic/{id}/replies")
    public Result getReplies(@PathVariable Long id) {
        List<DiscussionReply> replies = discussionService.getReplies(id);
        return Result.success(replies);
    }

    @PostMapping("/reply")
    public Result createReply(@RequestBody Map<String, String> body,
                              HttpServletRequest request) {
        User user = (User) request.getAttribute("user");
        if (user == null) {
            return Result.error("请先登录");
        }

        String topicIdStr = body.get("topicId");
        String content = body.get("content");
        String parentIdStr = body.get("parentId");
        String replyToUserIdStr = body.get("replyToUserId");

        if (topicIdStr == null || topicIdStr.isEmpty()) {
            return Result.error("话题ID不能为空");
        }
        if (content == null || content.trim().isEmpty()) {
            return Result.error("回复内容不能为空");
        }

        Long topicId = Long.parseLong(topicIdStr);
        Long parentId = parentIdStr != null && !parentIdStr.isEmpty() ? Long.parseLong(parentIdStr) : null;
        Long replyToUserId = replyToUserIdStr != null && !replyToUserIdStr.isEmpty() ? Long.parseLong(replyToUserIdStr) : null;

        DiscussionReply reply = discussionService.createReply(user.getId(), topicId, parentId, replyToUserId, content.trim());

        Map<String, Object> result = new HashMap<>();
        result.put("id", reply.getId());
        return Result.success("回复成功", result);
    }

    @GetMapping("/my")
    public Result getMyDiscussions(HttpServletRequest request) {
        User user = (User) request.getAttribute("user");
        if (user == null) {
            return Result.error("请先登录");
        }
        Map<String, Object> data = discussionService.getMyDiscussions(user.getId());
        return Result.success(data);
    }
}
