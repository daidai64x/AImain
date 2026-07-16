package com.aicourse.controller;

import com.aicourse.common.Result;
import com.aicourse.dto.FileInfoDTO;
import com.aicourse.service.FileService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 文件管理Controller
 */
@RestController
@RequestMapping("/api/admin/showcase")
public class FileController {

    @Autowired
    private FileService fileService;

    /**
     * 获取指定类别下的文件列表（真实文件信息）
     * @param category 类别名称：视频作品、图片海报作品、PPT汇报作品、Word文档报告、程序源码作品、仿真演示文件
     * @return 文件信息列表
     */
    @GetMapping("/files/info")
    public Result<List<FileInfoDTO>> getFilesInfo(@RequestParam String category) {
        List<FileInfoDTO> files = fileService.getFilesByCategory(category);
        return Result.success(files);
    }

    /**
     * 获取单个文件的详细信息
     * @param path 文件路径
     * @return 文件信息
     */
    @GetMapping("/file/detail")
    public Result<FileInfoDTO> getFileDetail(@RequestParam String path) {
        FileInfoDTO dto = new FileInfoDTO();
        dto.setPath(path);
        dto.setSize(fileService.getFileSize(path));
        dto.setModifyTime(fileService.getFileModifyTime(path));
        return Result.success(dto);
    }
}
