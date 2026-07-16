package com.aicourse.service;

import com.aicourse.dto.UserImportResult;
import org.springframework.web.multipart.MultipartFile;

public interface UserImportService {
    UserImportResult importUsers(MultipartFile file);
}
