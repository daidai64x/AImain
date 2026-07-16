package com.aicourse.service;

public interface PasswordResetService {
    void sendCode(String username);

    void resetPassword(String username, String code, String newPassword);
}
