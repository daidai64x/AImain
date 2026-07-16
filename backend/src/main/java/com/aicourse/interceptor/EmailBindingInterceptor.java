package com.aicourse.interceptor;

import com.aicourse.entity.User;
import com.aicourse.service.UserService;
import com.aicourse.util.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Arrays;
import java.util.List;

@Component
public class EmailBindingInterceptor implements HandlerInterceptor {

    private static final int STUDENT_ROLE = 0;

    private static final List<String> ALLOWED_PATHS = Arrays.asList(
            "/auth/login",
            "/auth/register",
            "/auth/info",
            "/auth/bind-email",
            "/auth/password-code",
            "/auth/reset-password",
            "/error",
            "/doc.html"
    );

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private UserService userService;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if ("OPTIONS".equals(request.getMethod()) || isAllowed(request.getServletPath())) {
            return true;
        }

        String token = request.getHeader("Authorization");
        if (token == null || !token.startsWith("Bearer ")) {
            return true;
        }

        token = token.substring(7);
        if (!jwtUtil.validateToken(token)) {
            return true;
        }

        Long userId = jwtUtil.getUserId(token);
        if (userId == null) {
            return true;
        }

        User user = userService.getById(userId);
        if (isUnboundStudent(user)) {
            response.setStatus(403);
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write("{\"code\":403,\"message\":\"请先绑定QQ邮箱\",\"data\":null}");
            return false;
        }

        return true;
    }

    private boolean isAllowed(String uri) {
        String path = uri == null ? "" : uri;
        if (ALLOWED_PATHS.contains(path)) {
            return true;
        }
        return path.startsWith("/swagger-resources/")
                || path.startsWith("/webjars/")
                || path.startsWith("/v2/");
    }

    private boolean isUnboundStudent(User user) {
        return user != null
                && user.getRole() != null
                && user.getRole() == STUDENT_ROLE
                && (user.getEmail() == null || user.getEmail().trim().isEmpty());
    }
}

