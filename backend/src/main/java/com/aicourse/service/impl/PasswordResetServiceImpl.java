package com.aicourse.service.impl;

import com.aicourse.entity.User;
import com.aicourse.service.PasswordResetService;
import com.aicourse.service.UserService;
import com.aicourse.util.PasswordUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class PasswordResetServiceImpl implements PasswordResetService {

    private static final long CODE_VALID_MINUTES = 5;
    private static final long SEND_INTERVAL_SECONDS = 60;
    private static final SecureRandom RANDOM = new SecureRandom();

    private final Map<String, ResetCode> resetCodes = new ConcurrentHashMap<>();

    @Autowired
    private UserService userService;

    @Autowired
    private JavaMailSender mailSender;

    @Value("${spring.mail.username:}")
    private String mailFrom;

    @Override
    public void sendCode(String username) {
        if (!StringUtils.hasText(username)) {
            throw new IllegalArgumentException("请输入学号");
        }
        if (!StringUtils.hasText(mailFrom)) {
            throw new IllegalStateException("邮箱服务未配置");
        }

        User user = userService.getByUsername(username.trim());
        if (user == null || user.getStatus() == null || user.getStatus() != 1) {
            throw new IllegalArgumentException("账号不存在或已被禁用");
        }
        if (!StringUtils.hasText(user.getEmail())) {
            throw new IllegalArgumentException("该账号尚未绑定QQ邮箱");
        }
        if (!user.getEmail().toLowerCase().endsWith("@qq.com")) {
            throw new IllegalArgumentException("该账号绑定的不是QQ邮箱");
        }

        ResetCode existing = resetCodes.get(user.getUsername());
        LocalDateTime now = LocalDateTime.now();
        if (existing != null && existing.lastSentAt.plusSeconds(SEND_INTERVAL_SECONDS).isAfter(now)) {
            throw new IllegalArgumentException("验证码发送过于频繁，请稍后再试");
        }

        String code = String.format("%06d", RANDOM.nextInt(1_000_000));
        ResetCode resetCode = new ResetCode(code, user.getEmail(), now.plusMinutes(CODE_VALID_MINUTES), now);
        resetCodes.put(user.getUsername(), resetCode);
        sendMail(user.getEmail(), code);
    }

    @Override
    public void resetPassword(String username, String code, String newPassword) {
        if (!StringUtils.hasText(username)) {
            throw new IllegalArgumentException("请输入学号");
        }
        if (!StringUtils.hasText(code)) {
            throw new IllegalArgumentException("请输入验证码");
        }
        if (!StringUtils.hasText(newPassword) || newPassword.length() < 6 || newPassword.length() > 20) {
            throw new IllegalArgumentException("密码长度需在6到20个字符之间");
        }

        User user = userService.getByUsername(username.trim());
        if (user == null) {
            throw new IllegalArgumentException("账号不存在");
        }

        ResetCode resetCode = resetCodes.get(user.getUsername());
        if (resetCode == null || resetCode.expiresAt.isBefore(LocalDateTime.now())) {
            resetCodes.remove(user.getUsername());
            throw new IllegalArgumentException("验证码已过期，请重新获取");
        }
        if (!resetCode.code.equals(code.trim())) {
            throw new IllegalArgumentException("验证码错误");
        }
        if (!resetCode.email.equalsIgnoreCase(user.getEmail())) {
            resetCodes.remove(user.getUsername());
            throw new IllegalArgumentException("绑定邮箱已变更，请重新获取验证码");
        }

        User update = new User();
        update.setId(user.getId());
        update.setPassword(PasswordUtil.encode(newPassword));
        userService.updateById(update);
        resetCodes.remove(user.getUsername());
    }

    private void sendMail(String to, String code) {
        SimpleMailMessage message = new SimpleMailMessage();
        message.setFrom(mailFrom);
        message.setTo(to);
        message.setSubject("AI课程平台密码重置验证码");
        message.setText("你的密码重置验证码是：" + code + "，有效期5分钟。若非本人操作，请忽略此邮件。");
        mailSender.send(message);
    }

    private static class ResetCode {
        private final String code;
        private final String email;
        private final LocalDateTime expiresAt;
        private final LocalDateTime lastSentAt;

        private ResetCode(String code, String email, LocalDateTime expiresAt, LocalDateTime lastSentAt) {
            this.code = code;
            this.email = email;
            this.expiresAt = expiresAt;
            this.lastSentAt = lastSentAt;
        }
    }
}
