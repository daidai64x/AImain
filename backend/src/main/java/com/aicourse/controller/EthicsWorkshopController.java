package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.EthicsCase;
import com.aicourse.entity.EthicsCaseAnswer;
import com.aicourse.entity.EthicsDiscussionPost;
import com.aicourse.entity.EthicsDiscussionReply;
import com.aicourse.entity.EthicsDiscussionTopic;
import com.aicourse.entity.User;
import com.aicourse.service.EthicsCaseAnswerService;
import com.aicourse.service.EthicsCaseService;
import com.aicourse.service.EthicsDiscussionPostService;
import com.aicourse.service.EthicsDiscussionReplyService;
import com.aicourse.service.EthicsDiscussionTopicService;
import com.aicourse.service.UserService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.Objects;

@RestController
@RequestMapping("/ethics")
public class EthicsWorkshopController {

    @Autowired
    private EthicsCaseService caseService;

    @Autowired
    private EthicsCaseAnswerService answerService;

    @Autowired
    private EthicsDiscussionTopicService topicService;

    @Autowired
    private EthicsDiscussionPostService postService;

    @Autowired
    private EthicsDiscussionReplyService replyService;

    @Autowired
    private UserService userService;

    @GetMapping("/cases")
    public Result<List<EthicsCase>> getCases(@RequestParam(required = false) String riskType,
                                             @RequestParam(required = false) String industry,
                                             @RequestParam(required = false) String difficulty) {
        LambdaQueryWrapper<EthicsCase> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsCase::getStatus, 1)
                .eq(StringUtils.hasText(riskType), EthicsCase::getRiskType, riskType)
                .eq(StringUtils.hasText(industry), EthicsCase::getIndustry, industry)
                .eq(StringUtils.hasText(difficulty), EthicsCase::getDifficulty, difficulty)
                .orderByAsc(EthicsCase::getSort)
                .orderByDesc(EthicsCase::getCaseId);
        return Result.success(caseService.list(wrapper));
    }

    @GetMapping("/cases/random")
    public Result<EthicsCase> getRandomCase(@RequestParam(required = false) String riskType,
                                            @RequestParam(required = false) String industry,
                                            @RequestParam(required = false) String difficulty) {
        Result<List<EthicsCase>> result = getCases(riskType, industry, difficulty);
        List<EthicsCase> cases = result.getData();
        if (cases == null || cases.isEmpty()) {
            return Result.success(null);
        }
        Collections.shuffle(cases);
        return Result.success(cases.get(0));
    }

    @PostMapping("/answers")
    public Result<EthicsCaseAnswer> saveAnswer(@RequestBody EthicsCaseAnswer answer, HttpServletRequest request) {
        User user = getCurrentUser(request);
        Long userId;
        String userName;
        if (user != null) {
            userId = user.getId();
            userName = user.getUsername();
        } else {
            userId = 0L;
            userName = "guest";
        }
        answer.setUserId(userId);
        answer.setUserName(userName);
        if (!StringUtils.hasText(answer.getStatus())) {
            answer.setStatus("draft");
        }
        EthicsCaseAnswer existingDraft = findLatestAnswer(userId, answer.getCaseId(), "draft");
        EthicsCaseAnswer existingSubmitted = findLatestAnswer(userId, answer.getCaseId(), "submitted");
        if ("submitted".equals(answer.getStatus())) {
            applyAiFeedback(answer);
            answer.setScore(null);
            answer.setComment(null);
            if (existingSubmitted != null && sameAnswerContent(existingSubmitted, answer)) {
                removeDraftAnswers(userId, answer.getCaseId(), null);
                return Result.success(existingSubmitted);
            }
            if (existingDraft != null) {
                mergeAnswerContent(existingDraft, answer);
                existingDraft.setStatus("submitted");
                existingDraft.setScore(null);
                existingDraft.setComment(null);
                answerService.updateById(existingDraft);
                removeDraftAnswers(userId, answer.getCaseId(), existingDraft.getAnswerId());
                return Result.success(answerService.getById(existingDraft.getAnswerId()));
            }
            if (existingSubmitted != null) {
                answer.setAnswerId(null);
                answer.setStatus("submitted");
                answerService.save(answer);
                removeDraftAnswers(userId, answer.getCaseId(), null);
                return Result.success(answer);
            }
        } else if (existingDraft != null) {
            if (sameAnswerContent(existingDraft, answer)) {
                return Result.success(existingDraft);
            }
            mergeAnswerContent(existingDraft, answer);
            existingDraft.setStatus("draft");
            existingDraft.setScore(null);
            existingDraft.setComment(null);
            existingDraft.setAiFeedback(null);
            answerService.updateById(existingDraft);
            return Result.success(existingDraft);
        }
        answerService.save(answer);
        return Result.success(answer);
    }

    @GetMapping("/answers/history")
    public Result<List<EthicsCaseAnswer>> getAnswerHistory(@RequestParam(required = false) Long caseId,
                                                           HttpServletRequest request) {
        User user = getCurrentUser(request);
        LambdaQueryWrapper<EthicsCaseAnswer> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(caseId != null, EthicsCaseAnswer::getCaseId, caseId)
                .eq(EthicsCaseAnswer::getUserId, user == null ? 0L : user.getId())
                .orderByDesc(EthicsCaseAnswer::getUpdateTime)
                .orderByDesc(EthicsCaseAnswer::getCreateTime)
                .orderByDesc(EthicsCaseAnswer::getAnswerId);
        return Result.success(answerService.list(wrapper));
    }

    @GetMapping("/admin/answers")
    public Result<List<EthicsCaseAnswer>> getAnswerReviews() {
        LambdaQueryWrapper<EthicsCaseAnswer> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsCaseAnswer::getStatus, "submitted")
                .orderByDesc(EthicsCaseAnswer::getUpdateTime)
                .orderByDesc(EthicsCaseAnswer::getCreateTime)
                .orderByDesc(EthicsCaseAnswer::getAnswerId);
        return Result.success(answerService.list(wrapper));
    }

    @PostMapping("/admin/answers/{id}/review")
    public Result<EthicsCaseAnswer> reviewAnswer(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        EthicsCaseAnswer answer = answerService.getById(id);
        if (answer == null) {
            return Result.error("作答不存在");
        }
        answer.setScore(toInteger(body.get("score"), answer.getScore()));
        answer.setComment(text(body.get("comment")));
        answerService.updateById(answer);
        return Result.success(answer);
    }

    @PostMapping("/admin/cases")
    public Result<EthicsCase> createCase(@RequestBody EthicsCase ethicsCase) {
        if (ethicsCase.getStatus() == null) {
            ethicsCase.setStatus(1);
        }
        if (ethicsCase.getSort() == null) {
            ethicsCase.setSort(0);
        }
        caseService.save(ethicsCase);
        return Result.success(ethicsCase);
    }

    @PutMapping("/admin/cases/{id}")
    public Result<EthicsCase> updateCase(@PathVariable Long id, @RequestBody EthicsCase ethicsCase) {
        ethicsCase.setCaseId(id);
        caseService.updateById(ethicsCase);
        return Result.success(caseService.getById(id));
    }

    @DeleteMapping("/admin/cases/{id}")
    public Result<Void> deleteCase(@PathVariable Long id) {
        EthicsCase ethicsCase = new EthicsCase();
        ethicsCase.setCaseId(id);
        ethicsCase.setStatus(0);
        caseService.updateById(ethicsCase);
        return Result.success();
    }

    @PostMapping("/policy/generate")
    public Result<Map<String, Object>> generatePolicy(@RequestBody Map<String, Object> body) {
        String scenario = text(body.get("scenario"), "教育");
        String target = text(body.get("target"), "AI辅助学习");
        String existingPolicy = text(body.get("existingPolicy"));

        List<String> policy = Arrays.asList(
                "数据安全：仅使用完成" + target + "所必需的数据，禁止上传身份证号、联系方式、成绩明细等敏感信息，确需使用时必须脱敏。",
                "隐私保护：涉及学生、患者、客户或员工信息时，应取得授权并记录数据来源、处理目的和保存期限。",
                "合规使用：AI输出必须由使用者复核，引用外部资料或生成内容时标注来源、工具名称和使用范围。",
                "禁止行为：禁止使用AI代写作业、伪造实验数据、生成侵权素材、制作深度伪造内容或规避平台审核。",
                "输出要求：输出结论需包含事实依据、适用边界、人工复核记录和不确定性说明。",
                "AI使用边界：AI可用于检索、草拟、分析和辅助编程，不得替代责任人完成最终判断、评分、诊断或审批。"
        );

        List<Map<String, String>> risks = new ArrayList<>();
        addRisk(risks, "隐私", scenario.matches("医疗|教育|金融") ? "高" : "中");
        addRisk(risks, "版权", target.matches(".*(写作|生成|素材|PPT).*") ? "高" : "中");
        addRisk(risks, "偏见", scenario.matches("金融|企业|医疗") ? "高" : "中");
        addRisk(risks, "诚信", target.matches(".*(写作|作业|分析).*") ? "高" : "中");
        addRisk(risks, "数据安全", existingPolicy.length() > 20 ? "中" : "高");

        Map<String, Object> score = new LinkedHashMap<>();
        int completeness = existingPolicy.length() > 20 ? 88 : 80;
        int feasibility = 86;
        int compliance = 90;
        int coverage = 92;
        score.put("total", Math.round((completeness + feasibility + compliance + coverage) / 4.0));
        score.put("completeness", completeness);
        score.put("feasibility", feasibility);
        score.put("compliance", compliance);
        score.put("coverage", coverage);

        Map<String, Object> riskAnalysis = new LinkedHashMap<>();
        riskAnalysis.put("risk_level", scenario.matches("医疗|金融") ? "高" : "中");
        riskAnalysis.put("risks", risks);

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("scenario", scenario);
        result.put("policy", policy);
        result.put("risk_analysis", riskAnalysis);
        result.put("score", score);
        result.put("suggestions", Arrays.asList(
                "补充数据分级清单，明确哪些数据禁止上传到外部AI工具。",
                "建立AI使用留痕表，记录工具、提示词、输出摘要和人工复核人。",
                "对高风险输出设置二次审核，尤其是评分、推荐、诊断和招聘筛选场景。",
                "在作业或成果中要求学生标注AI参与比例和具体用途。"
        ));
        return Result.success(result);
    }

    @GetMapping("/discussions/topics")
    public Result<List<EthicsDiscussionTopic>> getTopics() {
        LambdaQueryWrapper<EthicsDiscussionTopic> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsDiscussionTopic::getStatus, 1)
                .orderByDesc(EthicsDiscussionTopic::getPinned)
                .orderByAsc(EthicsDiscussionTopic::getSort)
                .orderByDesc(EthicsDiscussionTopic::getTopicId);
        return Result.success(topicService.list(wrapper));
    }

    @GetMapping("/discussions/posts")
    public Result<List<Map<String, Object>>> getPosts(@RequestParam Long topicId) {
        LambdaQueryWrapper<EthicsDiscussionPost> postWrapper = new LambdaQueryWrapper<>();
        postWrapper.eq(EthicsDiscussionPost::getTopicId, topicId)
                .eq(EthicsDiscussionPost::getStatus, 1)
                .orderByDesc(EthicsDiscussionPost::getPinned)
                .orderByDesc(EthicsDiscussionPost::getCreateTime);
        List<EthicsDiscussionPost> posts = postService.list(postWrapper);
        List<Map<String, Object>> result = new ArrayList<>();
        for (EthicsDiscussionPost post : posts) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("postId", post.getPostId());
            item.put("topicId", post.getTopicId());
            item.put("userName", post.getUserName());
            item.put("content", post.getContent());
            item.put("attachmentName", post.getAttachmentName());
            item.put("attachmentUrl", post.getAttachmentUrl());
            item.put("likes", post.getLikes());
            item.put("pinned", post.getPinned());
            item.put("createTime", post.getCreateTime());
            item.put("replies", getReplies(post.getPostId()));
            result.add(item);
        }
        return Result.success(result);
    }

    @PostMapping("/discussions/posts")
    public Result<EthicsDiscussionPost> createPost(@RequestBody EthicsDiscussionPost post, HttpServletRequest request) {
        User user = getCurrentUser(request);
        fillUser(post, user);
        post.setLikes(0);
        post.setPinned(0);
        post.setStatus(1);
        postService.save(post);
        return Result.success(post);
    }

    @PostMapping("/discussions/attachments")
    public Result<Map<String, Object>> uploadDiscussionAttachment(@RequestParam("file") MultipartFile file) throws IOException {
        if (file.isEmpty()) {
            return Result.error("附件不能为空");
        }
        String originalName = file.getOriginalFilename() == null ? "attachment" : file.getOriginalFilename();
        String safeName = originalName.replaceAll("[\\\\/:*?\"<>|]", "_");
        String storedName = UUID.randomUUID() + "_" + safeName;
        Path dir = Paths.get("uploads", "ethics-discussions").toAbsolutePath().normalize();
        Files.createDirectories(dir);
        Path target = dir.resolve(storedName).normalize();
        file.transferTo(target.toFile());

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("name", originalName);
        result.put("url", "/uploads/ethics-discussions/" + storedName);
        return Result.success(result);
    }

    @PostMapping("/discussions/posts/{postId}/replies")
    public Result<EthicsDiscussionReply> createReply(@PathVariable Long postId,
                                                     @RequestBody EthicsDiscussionReply reply,
                                                     HttpServletRequest request) {
        User user = getCurrentUser(request);
        reply.setPostId(postId);
        reply.setUserId(user == null ? 0L : user.getId());
        reply.setUserName(user == null ? "访客" : user.getUsername());
        reply.setLikes(0);
        reply.setStatus(1);
        replyService.save(reply);
        return Result.success(reply);
    }

    @PostMapping("/discussions/posts/{postId}/like")
    public Result<Map<String, Object>> likePost(@PathVariable Long postId) {
        EthicsDiscussionPost post = postService.getById(postId);
        if (post == null) {
            return Result.error("讨论不存在");
        }
        post.setLikes((post.getLikes() == null ? 0 : post.getLikes()) + 1);
        postService.updateById(post);
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("likes", post.getLikes());
        return Result.success(result);
    }

    @PostMapping("/admin/discussions/posts/{postId}/pin")
    public Result<EthicsDiscussionPost> pinPost(@PathVariable Long postId, @RequestBody Map<String, Object> body) {
        EthicsDiscussionPost post = postService.getById(postId);
        if (post == null) {
            return Result.error("讨论不存在");
        }
        post.setPinned(toInteger(body.get("pinned"), 1));
        postService.updateById(post);
        return Result.success(post);
    }

    @PostMapping("/admin/discussions/posts/{postId}/close")
    public Result<EthicsDiscussionPost> closePost(@PathVariable Long postId) {
        EthicsDiscussionPost post = postService.getById(postId);
        if (post == null) {
            return Result.error("讨论不存在");
        }
        post.setStatus(0);
        postService.updateById(post);
        return Result.success(post);
    }

    private List<EthicsDiscussionReply> getReplies(Long postId) {
        LambdaQueryWrapper<EthicsDiscussionReply> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsDiscussionReply::getPostId, postId)
                .eq(EthicsDiscussionReply::getStatus, 1)
                .orderByAsc(EthicsDiscussionReply::getCreateTime);
        return replyService.list(wrapper);
    }

    private void applyAiFeedback(EthicsCaseAnswer answer) {
        EthicsCase ethicsCase = caseService.getById(answer.getCaseId());
        String text = String.join(" ",
                text(answer.getRiskPoints()),
                text(answer.getHarms()),
                text(answer.getLegalBasis()),
                text(answer.getResponsibilitySubjects()),
                text(answer.getRectification()));
        List<String> missing = new ArrayList<>();
        if (ethicsCase != null && StringUtils.hasText(ethicsCase.getCoreKeywords())) {
            for (String keyword : ethicsCase.getCoreKeywords().split(",")) {
                String item = keyword.trim();
                if (StringUtils.hasText(item) && !text.contains(item)) {
                    missing.add(item);
                }
            }
        }
        if (missing.isEmpty()) {
            answer.setAiFeedback("已覆盖主要风险点，建议进一步量化整改责任人、复核流程和数据留存期限。");
        } else {
            answer.setAiFeedback("可能遗漏核心风险：" + String.join("、", missing) + "。建议补充对应危害、法律依据和整改措施。");
        }
    }

    private EthicsCaseAnswer findLatestAnswer(Long userId, Long caseId, String status) {
        LambdaQueryWrapper<EthicsCaseAnswer> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsCaseAnswer::getUserId, userId)
                .eq(EthicsCaseAnswer::getCaseId, caseId)
                .eq(EthicsCaseAnswer::getStatus, status)
                .orderByDesc(EthicsCaseAnswer::getUpdateTime)
                .orderByDesc(EthicsCaseAnswer::getAnswerId)
                .last("limit 1");
        return answerService.getOne(wrapper, false);
    }

    private List<EthicsCaseAnswer> collapseAnswerHistory(List<EthicsCaseAnswer> answers) {
        Map<String, EthicsCaseAnswer> latestMap = new LinkedHashMap<>();
        for (EthicsCaseAnswer answer : answers) {
            String key = answer.getCaseId() + "_" + answer.getStatus();
            EthicsCaseAnswer current = latestMap.get(key);
            if (current == null || resolveAnswerTime(answer) >= resolveAnswerTime(current)) {
                latestMap.put(key, answer);
            }
        }
        List<EthicsCaseAnswer> result = new ArrayList<>(latestMap.values());
        result.sort((a, b) -> Long.compare(resolveAnswerTime(b), resolveAnswerTime(a)));
        return result;
    }

    private long resolveAnswerTime(EthicsCaseAnswer answer) {
        if (answer.getUpdateTime() != null) {
            return answer.getUpdateTime().atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli();
        }
        if (answer.getCreateTime() != null) {
            return answer.getCreateTime().atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli();
        }
        return 0L;
    }

    private boolean sameAnswerContent(EthicsCaseAnswer current, EthicsCaseAnswer incoming) {
        if (current == null || incoming == null) {
            return false;
        }
        return Objects.equals(text(current.getRiskPoints()), text(incoming.getRiskPoints()))
                && Objects.equals(text(current.getHarms()), text(incoming.getHarms()))
                && Objects.equals(text(current.getLegalBasis()), text(incoming.getLegalBasis()))
                && Objects.equals(text(current.getResponsibilitySubjects()), text(incoming.getResponsibilitySubjects()))
                && Objects.equals(text(current.getRectification()), text(incoming.getRectification()));
    }

    private void removeDraftAnswers(Long userId, Long caseId, Long excludeId) {
        LambdaQueryWrapper<EthicsCaseAnswer> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(EthicsCaseAnswer::getUserId, userId)
                .eq(EthicsCaseAnswer::getCaseId, caseId)
                .eq(EthicsCaseAnswer::getStatus, "draft");
        if (excludeId != null) {
            wrapper.ne(EthicsCaseAnswer::getAnswerId, excludeId);
        }
        answerService.remove(wrapper);
    }

    private void updateAnswerForSubmission(EthicsCaseAnswer answer) {
        LambdaUpdateWrapper<EthicsCaseAnswer> wrapper = new LambdaUpdateWrapper<>();
        wrapper.eq(EthicsCaseAnswer::getAnswerId, answer.getAnswerId())
                .set(EthicsCaseAnswer::getStatus, "submitted")
                .set(EthicsCaseAnswer::getUserId, answer.getUserId())
                .set(EthicsCaseAnswer::getUserName, answer.getUserName())
                .set(EthicsCaseAnswer::getCaseId, answer.getCaseId())
                .set(EthicsCaseAnswer::getRiskPoints, answer.getRiskPoints())
                .set(EthicsCaseAnswer::getHarms, answer.getHarms())
                .set(EthicsCaseAnswer::getLegalBasis, answer.getLegalBasis())
                .set(EthicsCaseAnswer::getResponsibilitySubjects, answer.getResponsibilitySubjects())
                .set(EthicsCaseAnswer::getRectification, answer.getRectification())
                .set(EthicsCaseAnswer::getAiFeedback, answer.getAiFeedback())
                .set(EthicsCaseAnswer::getScore, null)
                .set(EthicsCaseAnswer::getComment, null);
        answerService.update(wrapper);
    }

    private void mergeAnswerContent(EthicsCaseAnswer target, EthicsCaseAnswer source) {
        target.setUserId(source.getUserId());
        target.setUserName(source.getUserName());
        target.setCaseId(source.getCaseId());
        target.setRiskPoints(source.getRiskPoints());
        target.setHarms(source.getHarms());
        target.setLegalBasis(source.getLegalBasis());
        target.setResponsibilitySubjects(source.getResponsibilitySubjects());
        target.setRectification(source.getRectification());
        target.setAiFeedback(source.getAiFeedback());
        target.setScore(source.getScore());
        target.setComment(source.getComment());
    }
    private void addRisk(List<Map<String, String>> risks, String name, String level) {
        Map<String, String> risk = new LinkedHashMap<>();
        risk.put("risk", name);
        risk.put("risk_level", level);
        risks.add(risk);
    }

    private void fillUser(EthicsDiscussionPost post, User user) {
        post.setUserId(user == null ? 0L : user.getId());
        post.setUserName(user == null ? "访客" : user.getUsername());
    }

    private User getCurrentUser(HttpServletRequest request) {
        Object userIdObj = request.getAttribute("userId");
        if (userIdObj == null) {
            return null;
        }
        return userService.getById(Long.valueOf(userIdObj.toString()));
    }

    private String text(Object value) {
        return value == null ? "" : String.valueOf(value).trim();
    }

    private String text(Object value, String fallback) {
        String result = text(value);
        return result.isEmpty() ? fallback : result;
    }

    private Integer toInteger(Object value, Integer fallback) {
        if (value instanceof Number) {
            return ((Number) value).intValue();
        }
        try {
            return value == null ? fallback : Integer.valueOf(String.valueOf(value));
        } catch (NumberFormatException ex) {
            return fallback;
        }
    }
}
