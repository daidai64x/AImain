package com.aicourse.dto;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
public class UserImportResult {
    private int totalCount;
    private int successCount;
    private int failedCount;
    private List<UserImportRowError> errors = new ArrayList<>();

    public void addSuccess() {
        successCount++;
    }

    public void addError(Integer rowNumber, String username, String message) {
        failedCount++;
        errors.add(new UserImportRowError(rowNumber, username, message));
    }
}
