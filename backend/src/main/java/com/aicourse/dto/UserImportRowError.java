package com.aicourse.dto;

import lombok.Data;

@Data
public class UserImportRowError {
    private Integer rowNumber;
    private String username;
    private String message;

    public UserImportRowError() {
    }

    public UserImportRowError(Integer rowNumber, String username, String message) {
        this.rowNumber = rowNumber;
        this.username = username;
        this.message = message;
    }
}
