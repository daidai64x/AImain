package com.aicourse.service.impl;

import com.aicourse.entity.QuestionBank;
import com.aicourse.entity.TestAnswer;
import com.aicourse.entity.TestPaper;
import com.aicourse.mapper.QuestionBankMapper;
import com.aicourse.mapper.TestAnswerMapper;
import com.aicourse.mapper.TestPaperMapper;
import com.aicourse.service.AssessmentRecordService;
import com.aicourse.service.QuestionBankService;
import com.aicourse.service.TestPaperService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

@Service
public class TestPaperServiceImpl extends ServiceImpl<TestPaperMapper, TestPaper> implements TestPaperService {

    @Autowired
    private TestPaperMapper testPaperMapper;

    @Autowired
    private TestAnswerMapper testAnswerMapper;

    @Autowired
    private QuestionBankMapper questionBankMapper;

    @Autowired
    private QuestionBankService questionBankService;

    @Autowired
    private AssessmentRecordService assessmentRecordService;

    @Override
    @Transactional
    public TestPaper createPaper(Long userId, Long categoryId, int choiceCount, int judgeCount, int essayCount) {
        TestPaper paper = new TestPaper();
        paper.setUserId(userId);
        paper.setCategoryId(categoryId);
        paper.setPaperNo("TEST" + System.currentTimeMillis());
        paper.setTotalScore(BigDecimal.ZERO);
        paper.setEarnedScore(BigDecimal.ZERO);
        paper.setChoiceCount(choiceCount);
        paper.setJudgeCount(judgeCount);
        paper.setEssayCount(essayCount);
        paper.setStatus(0);
        paper.setStartTime(LocalDateTime.now());
        paper.setDuration(0);
        
        save(paper);

        List<QuestionBank> choiceQuestions = questionBankService.getRandomQuestions(categoryId, "choice", choiceCount);
        List<QuestionBank> judgeQuestions = questionBankService.getRandomQuestions(categoryId, "judge", judgeCount);
        List<QuestionBank> essayQuestions = questionBankService.getRandomQuestions(categoryId, "essay", essayCount);

        BigDecimal totalScore = BigDecimal.ZERO;
        List<TestAnswer> answers = new ArrayList<>();

        for (QuestionBank q : choiceQuestions) {
            TestAnswer answer = new TestAnswer();
            answer.setPaperId(paper.getId());
            answer.setQuestionId(q.getId());
            answer.setEarnedScore(BigDecimal.ZERO);
            answers.add(answer);
            totalScore = totalScore.add(new BigDecimal(q.getScore()));
        }

        for (QuestionBank q : judgeQuestions) {
            TestAnswer answer = new TestAnswer();
            answer.setPaperId(paper.getId());
            answer.setQuestionId(q.getId());
            answer.setEarnedScore(BigDecimal.ZERO);
            answers.add(answer);
            totalScore = totalScore.add(new BigDecimal(q.getScore()));
        }

        for (QuestionBank q : essayQuestions) {
            TestAnswer answer = new TestAnswer();
            answer.setPaperId(paper.getId());
            answer.setQuestionId(q.getId());
            answer.setEarnedScore(BigDecimal.ZERO);
            answers.add(answer);
            totalScore = totalScore.add(new BigDecimal(q.getScore()));
        }

        for (TestAnswer answer : answers) {
            testAnswerMapper.insert(answer);
        }

        paper.setTotalScore(totalScore);
        updateById(paper);

        return paper;
    }

    @Override
    public TestPaper getPaperWithAnswers(Long paperId) {
        TestPaper paper = getById(paperId);
        if (paper != null) {
            List<Map<String, Object>> answers = testAnswerMapper.getAnswersWithQuestion(paperId);
            List<Map<String, Object>> questions = new ArrayList<>();
            
            for (Map<String, Object> answer : answers) {
                Map<String, Object> item = new HashMap<>();
                item.put("answerId", answer.get("id"));
                item.put("questionId", answer.get("question_id"));
                item.put("userAnswer", answer.get("user_answer"));
                item.put("isCorrect", answer.get("is_correct"));
                item.put("earnedScore", answer.get("earned_score"));
                item.put("comment", answer.get("comment"));
                item.put("content", answer.get("content"));
                item.put("options", answer.get("options"));
                item.put("questionType", answer.get("questionType"));
                item.put("score", answer.get("score"));
                item.put("analysis", answer.get("analysis"));
                if (paper.getStatus() == 2) {
                    item.put("answer", answer.get("answer"));
                }
                questions.add(item);
            }
            
            paper.setQuestions(questions);
        }
        return paper;
    }

    @Override
    public List<TestPaper> getUserPapers(Long userId) {
        return testPaperMapper.getUserPapers(userId);
    }

    @Override
    public TestPaper getLatestPaper(Long userId, Long categoryId) {
        return testPaperMapper.getLatestPaper(userId, categoryId);
    }

    @Override
    @Transactional
    public void submitPaper(Long paperId, Map<Long, String> answers) {
        TestPaper paper = getById(paperId);
        if (paper == null || paper.getStatus() != 0) {
            throw new RuntimeException("试卷不存在或已提交");
        }

        for (Map.Entry<Long, String> entry : answers.entrySet()) {
            Long questionId = entry.getKey();
            String userAnswer = entry.getValue();

            TestAnswer answer = testAnswerMapper.selectOne(
                    new com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper<TestAnswer>()
                            .eq(TestAnswer::getPaperId, paperId)
                            .eq(TestAnswer::getQuestionId, questionId));

            if (answer != null) {
                answer.setUserAnswer(userAnswer);
                testAnswerMapper.updateById(answer);
            }
        }

        paper.setStatus(1);
        paper.setSubmitTime(LocalDateTime.now());
        paper.setDuration((int) java.time.Duration.between(paper.getStartTime(), paper.getSubmitTime()).getSeconds());
        updateById(paper);

        gradePaper(paperId);
    }

    @Override
    @Transactional
    public void gradePaper(Long paperId) {
        TestPaper paper = getById(paperId);
        if (paper == null || paper.getStatus() == 0) {
            throw new RuntimeException("试卷不存在或未提交");
        }

        List<TestAnswer> answers = testAnswerMapper.getAnswersByPaperId(paperId);
        BigDecimal earnedScore = BigDecimal.ZERO;

        for (TestAnswer answer : answers) {
            QuestionBank question = questionBankMapper.selectById(answer.getQuestionId());
            if (question == null) continue;

            if ("choice".equals(question.getQuestionType())) {
                if (isChoiceCorrect(answer.getUserAnswer(), question.getAnswer())) {
                    answer.setIsCorrect(1);
                    answer.setEarnedScore(new BigDecimal(question.getScore()));
                } else {
                    answer.setIsCorrect(0);
                    answer.setEarnedScore(BigDecimal.ZERO);
                }
            } else if ("judge".equals(question.getQuestionType())) {
                if (isJudgeCorrect(answer.getUserAnswer(), question.getAnswer())) {
                    answer.setIsCorrect(1);
                    answer.setEarnedScore(new BigDecimal(question.getScore()));
                } else {
                    answer.setIsCorrect(0);
                    answer.setEarnedScore(BigDecimal.ZERO);
                }
            } else if ("essay".equals(question.getQuestionType())) {
                BigDecimal essayScore = gradeEssay(answer.getUserAnswer(), question.getAnswer(), question.getAnalysis(), question.getScore());
                answer.setIsCorrect(essayScore.compareTo(BigDecimal.ZERO) > 0 ? 1 : 0);
                answer.setEarnedScore(essayScore);
                answer.setComment("简答题按参考答案关键词覆盖率自动评分");
            } else {
                answer.setIsCorrect(0);
                answer.setEarnedScore(BigDecimal.ZERO);
            }

            earnedScore = earnedScore.add(answer.getEarnedScore());
            testAnswerMapper.updateById(answer);
        }

        paper.setEarnedScore(earnedScore);
        paper.setStatus(2);
        updateById(paper);

        assessmentRecordService.recordScore(
                paper.getUserId(),
                paper.getCategoryId(),
                null,
                earnedScore,
                paper.getTotalScore(),
                "test",
                paperId
        );
    }

    private boolean isChoiceCorrect(String userAnswer, String correctAnswer) {
        return normalizeChoiceAnswer(userAnswer).equals(normalizeChoiceAnswer(correctAnswer));
    }

    private String normalizeChoiceAnswer(String answer) {
        if (answer == null) return "";
        String normalized = answer.trim();
        if (normalized.length() > 1) {
            normalized = normalized.substring(0, 1);
        }
        return normalized.toUpperCase(Locale.ROOT);
    }

    private boolean isJudgeCorrect(String userAnswer, String correctAnswer) {
        String user = normalizeJudgeAnswer(userAnswer);
        String correct = normalizeJudgeAnswer(correctAnswer);
        return !user.isEmpty() && user.equals(correct);
    }

    private String normalizeJudgeAnswer(String answer) {
        if (answer == null) return "";
        String normalized = answer.trim().toLowerCase(Locale.ROOT);
        if (Arrays.asList("true", "t", "1", "yes", "y", "正确", "对", "是", "√", "✓").contains(normalized)) {
            return "true";
        }
        if (Arrays.asList("false", "f", "0", "no", "n", "错误", "错", "否", "×", "x").contains(normalized)) {
            return "false";
        }
        return normalized;
    }

    private BigDecimal gradeEssay(String userAnswer, String referenceAnswer, String analysis, Integer maxScore) {
        if (userAnswer == null || userAnswer.trim().isEmpty() || maxScore == null || maxScore <= 0) {
            return BigDecimal.ZERO;
        }
        if (referenceAnswer == null || referenceAnswer.trim().isEmpty()) {
            return BigDecimal.ZERO;
        }

        String user = normalizeEssayText(userAnswer);
        String referenceSource = referenceAnswer + "。" + (analysis == null ? "" : analysis);
        String reference = normalizeEssayText(referenceSource);
        if (user.equals(reference) || user.contains(reference) || reference.contains(user)) {
            return BigDecimal.valueOf(maxScore);
        }

        List<String> keywords = extractEssayKeywords(referenceSource);
        if (keywords.isEmpty()) {
            return BigDecimal.ZERO;
        }

        long matched = keywords.stream().filter(user::contains).count();
        double keywordCoverage = (double) matched / keywords.size();
        double conceptCoverage = calculateConceptCoverage(user, reference);
        double similarity = calculateBigramSimilarity(user, reference);
        double coverage = Math.max(keywordCoverage, Math.max(conceptCoverage, similarity));

        if (coverage < 0.22) {
            return BigDecimal.ZERO;
        }

        double scoreRate = Math.min(1.0, 0.35 + coverage * 0.65);
        if (conceptCoverage >= 0.75 && user.length() >= 20) {
            scoreRate = Math.max(scoreRate, 0.85);
        }
        int score = (int) Math.round(maxScore * scoreRate);
        return BigDecimal.valueOf(Math.min(maxScore, score));
    }

    private String normalizeEssayText(String text) {
        return text == null ? "" : text
                .toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Punct}\\s，。！？；：“”‘’、（）【】《》]", "");
    }

    private List<String> extractEssayKeywords(String text) {
        Set<String> keywords = new LinkedHashSet<>();
        for (String token : text.split("[，。！？；、“”‘’\\s,.;:!?()（）]+")) {
            String normalized = normalizeEssayText(token);
            if (normalized.length() >= 2 && !isEssayStopWord(normalized)) {
                keywords.add(normalized);
            }
        }
        return new ArrayList<>(keywords);
    }

    private boolean isEssayStopWord(String word) {
        return Arrays.asList("一个", "一种", "主要", "可以", "以及", "之间", "进行", "实现", "重要", "关系", "方法", "领域").contains(word);
    }

    private double calculateConceptCoverage(String user, String reference) {
        List<String> concepts = Arrays.asList(
                "人工智能", "机器学习", "深度学习", "神经网络", "训练集", "验证集", "测试集",
                "数据清洗", "缺失值", "异常值", "过拟合", "泛化", "正则化", "特征",
                "版本控制", "部署", "构建", "测试", "隐私", "安全", "伦理", "偏见",
                "用户价值", "业务场景", "模型", "算法", "评价指标"
        );
        List<String> expected = new ArrayList<>();
        for (String concept : concepts) {
            if (reference.contains(concept)) {
                expected.add(concept);
            }
        }
        if (expected.isEmpty()) {
            return 0;
        }
        long matched = expected.stream().filter(user::contains).count();
        return (double) matched / expected.size();
    }

    private double calculateBigramSimilarity(String user, String reference) {
        Set<String> userBigrams = toBigrams(user);
        Set<String> referenceBigrams = toBigrams(reference);
        if (userBigrams.isEmpty() || referenceBigrams.isEmpty()) {
            return 0;
        }
        Set<String> intersection = new HashSet<>(userBigrams);
        intersection.retainAll(referenceBigrams);
        return (double) intersection.size() / Math.min(userBigrams.size(), referenceBigrams.size());
    }

    private Set<String> toBigrams(String text) {
        Set<String> result = new HashSet<>();
        if (text == null || text.length() < 2) {
            return result;
        }
        for (int i = 0; i < text.length() - 1; i++) {
            result.add(text.substring(i, i + 2));
        }
        return result;
    }

    @Override
    public Map<String, Object> getPaperStatistics(Long paperId) {
        TestPaper paper = getById(paperId);
        if (paper == null) {
            return null;
        }

        List<TestAnswer> answers = testAnswerMapper.getAnswersByPaperId(paperId);
        
        int choiceCorrect = 0, choiceTotal = 0;
        int judgeCorrect = 0, judgeTotal = 0;
        int essayTotal = 0;

        for (TestAnswer answer : answers) {
            QuestionBank question = questionBankMapper.selectById(answer.getQuestionId());
            if (question == null) continue;

            if ("choice".equals(question.getQuestionType())) {
                choiceTotal++;
                if (answer.getIsCorrect() != null && answer.getIsCorrect() == 1) {
                    choiceCorrect++;
                }
            } else if ("judge".equals(question.getQuestionType())) {
                judgeTotal++;
                if (answer.getIsCorrect() != null && answer.getIsCorrect() == 1) {
                    judgeCorrect++;
                }
            } else if ("essay".equals(question.getQuestionType())) {
                essayTotal++;
            }
        }

        Map<String, Object> stats = new HashMap<>();
        stats.put("choiceCorrect", choiceCorrect);
        stats.put("choiceTotal", choiceTotal);
        stats.put("choiceRate", choiceTotal > 0 ? (choiceCorrect * 100 / choiceTotal) : 0);
        stats.put("judgeCorrect", judgeCorrect);
        stats.put("judgeTotal", judgeTotal);
        stats.put("judgeRate", judgeTotal > 0 ? (judgeCorrect * 100 / judgeTotal) : 0);
        stats.put("essayTotal", essayTotal);
        stats.put("earnedScore", paper.getEarnedScore());
        stats.put("totalScore", paper.getTotalScore());
        stats.put("scoreRate", paper.getTotalScore().compareTo(BigDecimal.ZERO) > 0 
                ? paper.getEarnedScore().multiply(new BigDecimal(100)).divide(paper.getTotalScore(), 0, BigDecimal.ROUND_HALF_UP)
                : 0);

        return stats;
    }
}
