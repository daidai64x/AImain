package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.entity.User;
import com.aicourse.service.PasswordResetService;
import com.aicourse.service.UserService;
import com.aicourse.util.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 认证控制器
 * 处理用户注册、登录、用户信息获取和密码修改等认证相关请求
 */
@RestController
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private PasswordResetService passwordResetService;

    /**
     * 用户注册
     * @param user 用户信息（包含用户名、密码等）
     * @return 注册结果
     */
    @PostMapping("/register")
    public Result<Void> register(@RequestBody User user) {
        boolean success = userService.register(user);
        if (success) {
            return Result.success("注册成功", null);
        }
        return Result.error("用户名已存在");
    }

    /**
     * 用户登录
     * @param params 包含用户名和密码的Map
     * @return 登录结果，包含token和用户信息
     */
    @PostMapping("/login")
    public Result<Map<String, Object>> login(@RequestBody Map<String, String> params) {
        String username = params.get("username");
        String password = params.get("password");

        // 调用服务层验证登录
        String token = userService.login(username, password);
        if (token == null) {
            return Result.error("用户名或密码错误");
        }

        // 获取用户信息
        User user = userService.getByUsername(username);
        boolean needBindEmail = isStudent(user) && isBlank(user.getEmail());
        user.setPassword(null);
        Map<String, Object> data = new HashMap<>();
        data.put("token", token);
        data.put("user", user);
        data.put("needBindEmail", needBindEmail);

        return Result.success(data);
    }

    @PostMapping("/password-code")
    public Result<Void> sendPasswordCode(@RequestBody Map<String, String> params) {
        try {
            passwordResetService.sendCode(params.get("username"));
            return Result.success("验证码已发送，请查看绑定的QQ邮箱", null);
        } catch (IllegalArgumentException | IllegalStateException ex) {
            return Result.error(ex.getMessage());
        } catch (Exception ex) {
            return Result.error("验证码发送失败，请稍后重试");
        }
    }

    @PostMapping("/reset-password")
    public Result<Void> resetPassword(@RequestBody Map<String, String> params) {
        try {
            passwordResetService.resetPassword(
                    params.get("username"),
                    params.get("code"),
                    params.get("newPassword")
            );
            return Result.success("密码重置成功", null);
        } catch (IllegalArgumentException ex) {
            return Result.error(ex.getMessage());
        } catch (Exception ex) {
            return Result.error("密码重置失败，请稍后重试");
        }
    }

    /**
     * 获取当前用户信息
     * @param userId 从拦截器获取的用户ID
     * @return 用户信息
     */
    @GetMapping("/info")
    public Result<User> getUserInfo(@RequestAttribute("userId") Long userId) {
        User user = userService.getById(userId);
        if (user != null) {
            // 安全起见，不返回密码
            user.setPassword(null);
        }
        return Result.success(user);
    }

    /**
     * 更新用户信息
     * @param user 更新后的用户信息
     * @param userId 当前用户ID
     * @return 更新结果
     */
    @PutMapping("/update")
    public Result<Void> updateUser(@RequestBody User user, @RequestAttribute("userId") Long userId) {
        user.setId(userId);
        // 不允许通过此接口修改密码、角色和状态
        user.setPassword(null);
        user.setRole(null);
        user.setStatus(null);
        userService.updateById(user);
        return Result.success();
    }

    @PostMapping("/bind-email")
    public Result<User> bindEmail(@RequestBody Map<String, String> params,
                                  @RequestAttribute("userId") Long userId) {
        String email = params.get("email");
        if (email == null || email.trim().isEmpty()) {
            return Result.error("邮箱不能为空");
        }

        email = email.trim().toLowerCase();
        if (!email.matches("^[A-Za-z0-9._-]+@qq\\.com$")) {
            return Result.error("请输入有效的QQ邮箱");
        }

        User user = new User();
        user.setId(userId);
        user.setEmail(email);
        userService.updateById(user);

        User updatedUser = userService.getById(userId);
        if (updatedUser != null) {
            updatedUser.setPassword(null);
        }
        return Result.success("QQ邮箱绑定成功", updatedUser);
    }

    /**
     * 修改密码
     * @param params 包含旧密码和新密码
     * @param userId 当前用户ID
     * @return 修改结果
     */
    @PostMapping("/change-password")
    public Result<Void> changePassword(@RequestBody Map<String, String> params,
                                       @RequestAttribute("userId") Long userId) {
        String oldPassword = params.get("oldPassword");
        String newPassword = params.get("newPassword");

        User user = userService.getById(userId);
        // 验证旧密码是否正确
        if (!com.aicourse.util.PasswordUtil.matches(oldPassword, user.getPassword())) {
            return Result.error("原密码错误");
        }

        // 使用新密码替换旧密码
        user.setPassword(com.aicourse.util.PasswordUtil.encode(newPassword));
        userService.updateById(user);
        return Result.success("密码修改成功", null);
    }

    private boolean isStudent(User user) {
        return user != null && user.getRole() != null && user.getRole() == 0;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
