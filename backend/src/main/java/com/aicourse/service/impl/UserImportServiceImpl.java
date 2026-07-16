package com.aicourse.service.impl;

import cn.hutool.core.util.StrUtil;
import com.aicourse.dto.UserImportResult;
import com.aicourse.entity.User;
import com.aicourse.service.UserImportService;
import com.aicourse.service.UserService;
import com.aicourse.util.PasswordUtil;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@Service
public class UserImportServiceImpl implements UserImportService {

    private static final String[] HEADERS = {"用户名", "初始密码", "角色", "邮箱", "状态"};
    private static final String EMAIL_PATTERN = "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";

    @Autowired
    private UserService userService;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public UserImportResult importUsers(MultipartFile file) {
        validateFile(file);

        try (Workbook workbook = new XSSFWorkbook(file.getInputStream())) {
            // 导入流程：先校验模板和每一行数据，把失败行记录下来，
            // 最后再把合法用户统一批量保存。
            Sheet sheet = workbook.getNumberOfSheets() > 0 ? workbook.getSheetAt(0) : null;
            if (sheet == null) {
                throw new IllegalArgumentException("Excel文件中没有工作表");
            }

            validateHeader(sheet.getRow(0));

            UserImportResult result = new UserImportResult();
            DataFormatter formatter = new DataFormatter();
            Set<String> usernamesInFile = new HashSet<>();
            List<User> usersToSave = new ArrayList<>();

            int lastRowNum = sheet.getLastRowNum();
            for (int rowIndex = 1; rowIndex <= lastRowNum; rowIndex++) {
                Row row = sheet.getRow(rowIndex);
                if (isEmptyRow(row, formatter)) {
                    continue;
                }

                int rowNumber = rowIndex + 1;
                result.setTotalCount(result.getTotalCount() + 1);

                try {
                    User user = parseRow(row, formatter, usernamesInFile);
                    usersToSave.add(user);
                    result.addSuccess();
                } catch (IllegalArgumentException ex) {
                    // 单行数据错误只影响当前行，记录失败原因后继续处理后面的行。
                    String username = getCellText(row, 0, formatter);
                    result.addError(rowNumber, username, ex.getMessage());
                }
            }

            if (!usersToSave.isEmpty()) {
                userService.saveBatch(usersToSave);
            }

            return result;
        } catch (IOException ex) {
            throw new IllegalArgumentException("Excel文件读取失败");
        }
    }

    private void validateFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("请选择要导入的Excel文件");
        }

        String filename = file.getOriginalFilename();
        if (StrUtil.isBlank(filename) || !filename.toLowerCase().endsWith(".xlsx")) {
            throw new IllegalArgumentException("仅支持.xlsx格式的Excel文件");
        }
    }

    private void validateHeader(Row headerRow) {
        if (headerRow == null) {
            throw new IllegalArgumentException("Excel表头不能为空");
        }

        DataFormatter formatter = new DataFormatter();
        for (int i = 0; i < HEADERS.length; i++) {
            String actual = getCellText(headerRow, i, formatter);
            if (!HEADERS[i].equals(actual)) {
                throw new IllegalArgumentException("Excel表头错误，第" + (i + 1) + "列应为：" + HEADERS[i]);
            }
        }
    }

    private User parseRow(Row row, DataFormatter formatter, Set<String> usernamesInFile) {
        // 列顺序对应 docs/user-excel-import-design.md：
        // 用户名、初始密码、角色、邮箱、状态。
        String username = getCellText(row, 0, formatter);
        String password = getCellText(row, 1, formatter);
        String roleText = getCellText(row, 2, formatter);
        String email = getCellText(row, 3, formatter);
        String statusText = getCellText(row, 4, formatter);

        if (StrUtil.isBlank(username)) {
            throw new IllegalArgumentException("用户名不能为空");
        }
        if (StrUtil.isBlank(password)) {
            throw new IllegalArgumentException("初始密码不能为空");
        }
        if (StrUtil.isBlank(roleText)) {
            throw new IllegalArgumentException("角色不能为空");
        }
        if (StrUtil.isBlank(statusText)) {
            throw new IllegalArgumentException("状态不能为空");
        }
        if (!usernamesInFile.add(username)) {
            throw new IllegalArgumentException("Excel内用户名重复");
        }
        // 数据库已存在的用户不覆盖，避免误改已有账号的密码、角色、邮箱或状态。
        if (userService.getByUsername(username) != null) {
            throw new IllegalArgumentException("用户名已存在");
        }

        Integer role = parseRole(roleText);
        Integer status = parseStatus(statusText);
        String normalizedEmail = normalizeEmail(email);

        User user = new User();
        user.setUsername(username);
        // Excel 中填写的是明文初始密码，入库前必须按项目现有规则加密。
        user.setPassword(PasswordUtil.encode(password));
        user.setRole(role);
        user.setStatus(status);
        user.setEmail(normalizedEmail);
        user.setPoints(0);
        return user;
    }

    private Integer parseRole(String roleText) {
        // 角色沿用数据库约定：0 表示学生，1 表示管理员。
        if ("0".equals(roleText)) {
            return 0;
        }
        if ("1".equals(roleText)) {
            return 1;
        }
        throw new IllegalArgumentException("角色只能填写0或1");
    }

    private Integer parseStatus(String statusText) {
        // 状态在模板中必填：1 表示启用，0 表示禁用。
        if ("1".equals(statusText)) {
            return 1;
        }
        if ("0".equals(statusText)) {
            return 0;
        }
        throw new IllegalArgumentException("状态只能填写1或0");
    }

    private String normalizeEmail(String email) {
        if (StrUtil.isBlank(email)) {
            return null;
        }

        String normalized = email.trim().toLowerCase();
        if (!normalized.matches(EMAIL_PATTERN)) {
            throw new IllegalArgumentException("邮箱格式错误");
        }
        return normalized;
    }

    private boolean isEmptyRow(Row row, DataFormatter formatter) {
        if (row == null) {
            return true;
        }

        for (int i = 0; i < HEADERS.length; i++) {
            if (StrUtil.isNotBlank(getCellText(row, i, formatter))) {
                return false;
            }
        }
        return true;
    }

    private String getCellText(Row row, int index, DataFormatter formatter) {
        if (row == null) {
            return "";
        }

        Cell cell = row.getCell(index);
        if (cell == null) {
            return "";
        }
        return formatter.formatCellValue(cell).trim();
    }
}
