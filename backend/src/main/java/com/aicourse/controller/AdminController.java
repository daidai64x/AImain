package com.aicourse.controller;

import com.aicourse.common.PageResult;
import com.aicourse.common.Result;
import com.aicourse.dto.UserImportResult;
import com.aicourse.entity.*;
import com.aicourse.service.*;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @Autowired
    private KgRootService kgRootService;

    @Autowired
    private KgBigModuleService kgBigModuleService;

    @Autowired
    private KgSmallModuleService kgSmallModuleService;

    @Autowired
    private KgKnowledgePointService kgKnowledgePointService;

    @Autowired
    private ResourceService resourceService;

    @Autowired
    private AnnouncementService announcementService;

    @Autowired
    private QuizService quizService;

    @Autowired
    private StudyProgressService studyProgressService;

    @Autowired
    private UserImportService userImportService;

    @Value("${file.upload-path}")
    private String uploadPath;

    @GetMapping("/users")
    public Result<PageResult<User>> getUsers(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size,
            @RequestParam(required = false) String keyword) {
        Page<User> pageParam = new Page<>(page, size);
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        if (keyword != null && !keyword.isEmpty()) {
            wrapper.like(User::getUsername, keyword)
                    .or().like(User::getEmail, keyword);
        }
        wrapper.orderByDesc(User::getCreateTime);
        Page<User> result = userService.page(pageParam, wrapper);

        result.getRecords().forEach(u -> u.setPassword(null));

        PageResult<User> pageResult = new PageResult<>(
                result.getRecords(), result.getTotal(), result.getSize(), result.getCurrent());
        return Result.success(pageResult);
    }

    @GetMapping("/users/import-template")
    public void downloadUserImportTemplate(HttpServletResponse response) throws IOException {
        // 后端动态生成模板，保证用户下载到的列顺序和导入服务校验的列顺序一致。
        String filename = URLEncoder.encode("用户导入模板.xlsx", StandardCharsets.UTF_8.toString())
                .replaceAll("\\+", "%20");
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename*=UTF-8''" + filename);

        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("用户导入模板");
            Row header = sheet.createRow(0);
            String[] headers = {"用户名", "初始密码", "角色", "邮箱", "状态"};
            for (int i = 0; i < headers.length; i++) {
                header.createCell(i).setCellValue(headers[i]);
                sheet.setColumnWidth(i, 20 * 256);
            }

            Row sampleStudent = sheet.createRow(1);
            sampleStudent.createCell(0).setCellValue("2305100324");
            sampleStudent.createCell(1).setCellValue("123456");
            sampleStudent.createCell(2).setCellValue("0");
            sampleStudent.createCell(3).setCellValue("lsx8188lx@qq.com");
            sampleStudent.createCell(4).setCellValue("1");

            Row sampleAdmin = sheet.createRow(2);
            sampleAdmin.createCell(0).setCellValue("admin02");
            sampleAdmin.createCell(1).setCellValue("Admin@123");
            sampleAdmin.createCell(2).setCellValue("1");
            sampleAdmin.createCell(3).setCellValue("");
            sampleAdmin.createCell(4).setCellValue("1");

            workbook.write(response.getOutputStream());
        }
    }

    @PostMapping("/users/import")
    public Result<UserImportResult> importUsers(@RequestParam("file") MultipartFile file) {
        try {
            // Controller 只负责接收文件和返回结果，具体解析、校验、入库交给 UserImportService。
            UserImportResult result = userImportService.importUsers(file);
            return Result.success("导入完成", result);
        } catch (IllegalArgumentException ex) {
            return Result.error(ex.getMessage());
        }
    }

    @PutMapping("/user/{id}/status")
    public Result<Void> updateUserStatus(@PathVariable Long id, @RequestParam Integer status) {
        User user = new User();
        user.setId(id);
        user.setStatus(status);
        userService.updateById(user);
        return Result.success();
    }

    @GetMapping("/kg/roots")
    public Result<List<KgRoot>> getRoots() {
        List<KgRoot> roots = kgRootService.list(
                new LambdaQueryWrapper<KgRoot>().orderByAsc(KgRoot::getId));
        return Result.success(roots);
    }

    @PostMapping("/kg/root")
    public Result<Void> addRoot(@RequestBody KgRoot root) {
        kgRootService.save(root);
        return Result.success();
    }

    @PutMapping("/kg/root")
    public Result<Void> updateRoot(@RequestBody KgRoot root) {
        kgRootService.updateById(root);
        return Result.success();
    }

    @DeleteMapping("/kg/root/{id}")
    public Result<Void> deleteRoot(@PathVariable Long id) {
        kgRootService.removeById(id);
        return Result.success();
    }

    @GetMapping("/kg/big-modules")
    public Result<List<KgBigModule>> getBigModules(
            @RequestParam(required = false) Long rootId) {
        List<KgBigModule> modules;
        if (rootId != null) {
            modules = kgBigModuleService.getByRootId(rootId);
        } else {
            modules = kgBigModuleService.getAllWithRootName();
        }
        return Result.success(modules);
    }

    @PostMapping("/kg/big-module")
    public Result<Void> addBigModule(@RequestBody KgBigModule module) {
        if (module.getRootId() == null) {
            module.setRootId(1L);
        }
        kgBigModuleService.save(module);
        return Result.success();
    }

    @PutMapping("/kg/big-module")
    public Result<Void> updateBigModule(@RequestBody KgBigModule module) {
        kgBigModuleService.updateById(module);
        return Result.success();
    }

    @DeleteMapping("/kg/big-module/{id}")
    public Result<Void> deleteBigModule(@PathVariable Long id) {
        kgBigModuleService.removeById(id);
        return Result.success();
    }

    @PutMapping("/kg/big-modules/order")
    public Result<Void> updateBigModuleOrder(@RequestBody List<Long> ids) {
        for (int i = 0; i < ids.size(); i++) {
            KgBigModule module = new KgBigModule();
            module.setId(ids.get(i));
            module.setOrderNum(i + 1);
            kgBigModuleService.updateById(module);
        }
        return Result.success();
    }

    @GetMapping("/kg/small-modules")
    public Result<List<KgSmallModule>> getSmallModules(
            @RequestParam(required = false) Long bigModuleId) {
        List<KgSmallModule> modules;
        if (bigModuleId != null) {
            modules = kgSmallModuleService.getByBigModuleId(bigModuleId);
        } else {
            modules = kgSmallModuleService.getAllWithBigModuleName();
        }
        return Result.success(modules);
    }

    @PostMapping("/kg/small-module")
    public Result<Void> addSmallModule(@RequestBody KgSmallModule module) {
        kgSmallModuleService.save(module);
        return Result.success();
    }

    @PutMapping("/kg/small-module")
    public Result<Void> updateSmallModule(@RequestBody KgSmallModule module) {
        kgSmallModuleService.updateById(module);
        return Result.success();
    }

    @DeleteMapping("/kg/small-module/{id}")
    public Result<Void> deleteSmallModule(@PathVariable Long id) {
        kgSmallModuleService.removeById(id);
        return Result.success();
    }

    @PutMapping("/kg/small-modules/order")
    public Result<Void> updateSmallModuleOrder(@RequestBody List<Long> ids) {
        for (int i = 0; i < ids.size(); i++) {
            KgSmallModule module = new KgSmallModule();
            module.setId(ids.get(i));
            module.setOrderNum(i + 1);
            kgSmallModuleService.updateById(module);
        }
        return Result.success();
    }

    @GetMapping("/kg/knowledge-points")
    public Result<List<KgKnowledgePoint>> getKnowledgePoints(
            @RequestParam(required = false) Long smallModuleId) {
        List<KgKnowledgePoint> points;
        if (smallModuleId != null) {
            points = kgKnowledgePointService.getBySmallModuleId(smallModuleId);
        } else {
            points = kgKnowledgePointService.getAllWithModuleName();
        }
        return Result.success(points);
    }

    @PostMapping("/kg/knowledge-point")
    public Result<Void> addKnowledgePoint(@RequestBody KgKnowledgePoint point) {
        kgKnowledgePointService.save(point);
        return Result.success();
    }

    @PutMapping("/kg/knowledge-point")
    public Result<Void> updateKnowledgePoint(@RequestBody KgKnowledgePoint point) {
        kgKnowledgePointService.updateById(point);
        return Result.success();
    }

    @DeleteMapping("/kg/knowledge-point/{id}")
    public Result<Void> deleteKnowledgePoint(@PathVariable Long id) {
        kgKnowledgePointService.removeById(id);
        return Result.success();
    }

    @PutMapping("/kg/knowledge-points/order")
    public Result<Void> updateKnowledgePointOrder(@RequestBody List<Long> ids) {
        kgKnowledgePointService.updateOrder(ids);
        return Result.success();
    }

    @GetMapping("/resources")
    public Result<PageResult<Resource>> getResources(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size) {
        Page<Resource> pageParam = new Page<>(page, size);
        Page<Resource> result = resourceService.page(
                pageParam, new LambdaQueryWrapper<Resource>().orderByDesc(Resource::getCreateTime));

        PageResult<Resource> pageResult = new PageResult<>(
                result.getRecords(), result.getTotal(), result.getSize(), result.getCurrent());
        return Result.success(pageResult);
    }

    @PostMapping("/resource")
    public Result<Resource> uploadResource(
            @RequestParam("file") MultipartFile file,
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) String title,
            @RequestParam(required = false) String description) throws IOException {
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String originalFilename = file.getOriginalFilename();
        String extension = originalFilename.substring(originalFilename.lastIndexOf("."));
        String newFilename = UUID.randomUUID().toString() + extension;
        String filePath = uploadPath + newFilename;

        file.transferTo(new File(filePath));

        Resource resource = new Resource();
        resource.setCategoryId(categoryId);
        resource.setTitle(title != null ? title : originalFilename);
        resource.setDescription(description);
        resource.setFileName(originalFilename);
        resource.setFilePath(filePath);
        resource.setFileSize(file.getSize());
        resource.setFileType(extension.substring(1));
        resource.setDownloadCount(0);
        resource.setStatus(1);
        resourceService.save(resource);

        return Result.success(resource);
    }

    @DeleteMapping("/resource/{id}")
    public Result<Void> deleteResource(@PathVariable Long id) {
        Resource resource = resourceService.getById(id);
        if (resource != null) {
            File file = new File(resource.getFilePath());
            if (file.exists()) {
                file.delete();
            }
            resourceService.removeById(id);
        }
        return Result.success();
    }

    @GetMapping("/announcements")
    public Result<PageResult<Announcement>> getAnnouncements(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer size) {
        Page<Announcement> pageParam = new Page<>(page, size);
        Page<Announcement> result = announcementService.page(
                pageParam, new LambdaQueryWrapper<Announcement>().orderByDesc(Announcement::getCreateTime));

        PageResult<Announcement> pageResult = new PageResult<>(
                result.getRecords(), result.getTotal(), result.getSize(), result.getCurrent());
        return Result.success(pageResult);
    }

    @PostMapping("/announcement")
    public Result<Void> addAnnouncement(@RequestBody Announcement announcement) {
        announcement.setViewCount(0);
        announcement.setStatus(1);
        announcement.setPublishTime(LocalDateTime.now());
        announcementService.save(announcement);
        return Result.success();
    }

    @PutMapping("/announcement")
    public Result<Void> updateAnnouncement(@RequestBody Announcement announcement) {
        announcementService.updateById(announcement);
        return Result.success();
    }

    @DeleteMapping("/announcement/{id}")
    public Result<Void> deleteAnnouncement(@PathVariable Long id) {
        announcementService.removeById(id);
        return Result.success();
    }

    @GetMapping("/statistics")
    public Result<Map<String, Object>> getStatistics() {
        Map<String, Object> stats = new HashMap<>();

        long totalUsers = userService.count(new LambdaQueryWrapper<User>().eq(User::getRole, 0));
        long totalModules = kgSmallModuleService.count(
                new LambdaQueryWrapper<KgSmallModule>().eq(KgSmallModule::getStatus, 1));
        long totalKnowledgePoints = kgKnowledgePointService.count(
                new LambdaQueryWrapper<KgKnowledgePoint>().eq(KgKnowledgePoint::getStatus, 1));
        long totalResources = resourceService.count(
                new LambdaQueryWrapper<Resource>().eq(Resource::getStatus, 1));
        long totalAnnouncements = announcementService.count(
                new LambdaQueryWrapper<Announcement>().eq(Announcement::getStatus, 1));

        stats.put("totalUsers", totalUsers);
        stats.put("totalModules", totalModules);
        stats.put("totalKnowledgePoints", totalKnowledgePoints);
        stats.put("totalResources", totalResources);
        stats.put("totalAnnouncements", totalAnnouncements);

        return Result.success(stats);
    }
}

