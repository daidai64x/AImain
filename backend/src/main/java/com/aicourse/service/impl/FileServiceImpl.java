package com.aicourse.service.impl;

import com.aicourse.dto.FileInfoDTO;
import com.aicourse.service.FileService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.BasicFileAttributes;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 文件服务实现类
 */
@Slf4j
@Service
public class FileServiceImpl implements FileService {

    /**
     * 文件存储根目录
     */
    @Value("${file.upload.path:./uploads}")
    private String uploadPath;

    /**
     * 类别到文件夹的映射
     */
    private static final java.util.Map<String, String> CATEGORY_FOLDER_MAP = new java.util.HashMap<>();
    
    static {
        CATEGORY_FOLDER_MAP.put("视频作品", "视频作品");
        CATEGORY_FOLDER_MAP.put("图片海报作品", "图片海报作品");
        CATEGORY_FOLDER_MAP.put("PPT汇报作品", "PPT汇报作品");
        CATEGORY_FOLDER_MAP.put("Word文档报告", "Word文档报告");
        CATEGORY_FOLDER_MAP.put("程序源码作品", "程序源码作品");
        CATEGORY_FOLDER_MAP.put("仿真演示文件", "仿真演示文件");
    }

    @Override
    public List<FileInfoDTO> getFilesByCategory(String category) {
        List<FileInfoDTO> fileList = new ArrayList<>();
        
        // 获取类别对应的文件夹名称
        String folderName = CATEGORY_FOLDER_MAP.get(category);
        if (folderName == null) {
            log.warn("未知的类别: {}", category);
            return fileList;
        }
        
        // 构建完整路径 - 修改为前端public目录下的路径
        // 实际路径应该是项目根目录下的 frontend/public/showcase/
        String basePath = System.getProperty("user.dir");
        Path categoryPath = Paths.get(basePath, "frontend", "public", "showcase", folderName);
        
        log.info("读取目录: {}", categoryPath.toAbsolutePath());
        
        File directory = categoryPath.toFile();
        if (!directory.exists() || !directory.isDirectory()) {
            log.warn("目录不存在: {}", categoryPath);
            return fileList;
        }
        
        File[] files = directory.listFiles();
        if (files == null) {
            return fileList;
        }
        
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        
        for (File file : files) {
            if (file.isFile()) {
                FileInfoDTO dto = new FileInfoDTO();
                dto.setName(file.getName());
                dto.setPath("/showcase/" + folderName + "/" + file.getName());
                dto.setSize(file.length());
                dto.setIsVideo(isVideoFile(file.getName()));
                dto.setModifyTime(sdf.format(new Date(file.lastModified())));
                dto.setFileType(getFileExtension(file.getName()));
                fileList.add(dto);
            }
        }
        
        // 按修改时间倒序排列
        fileList.sort((a, b) -> b.getModifyTime().compareTo(a.getModifyTime()));
        
        return fileList;
    }

    @Override
    public Long getFileSize(String filePath) {
        try {
            String basePath = System.getProperty("user.dir");
            // 将URL路径转换为实际文件路径
            String relativePath = filePath.replace("/showcase/", "frontend/public/showcase/");
            Path path = Paths.get(basePath, relativePath.split("/"));
            File file = path.toFile();
            return file.exists() ? file.length() : 0L;
        } catch (Exception e) {
            log.error("获取文件大小失败: {}", filePath, e);
            return 0L;
        }
    }

    @Override
    public String getFileModifyTime(String filePath) {
        try {
            String basePath = System.getProperty("user.dir");
            String relativePath = filePath.replace("/showcase/", "frontend/public/showcase/");
            Path path = Paths.get(basePath, relativePath.split("/"));
            File file = path.toFile();
            
            if (!file.exists()) {
                return "-";
            }
            
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
            return sdf.format(new Date(file.lastModified()));
        } catch (Exception e) {
            log.error("获取文件修改时间失败: {}", filePath, e);
            return "-";
        }
    }
    
    /**
     * 判断是否为视频文件
     */
    private Boolean isVideoFile(String filename) {
        String ext = getFileExtension(filename).toLowerCase();
        return ext.equals("mp4") || ext.equals("mov") || ext.equals("avi") 
                || ext.equals("webm") || ext.equals("ogg") || ext.equals("mkv");
    }
    
    /**
     * 获取文件扩展名
     */
    private String getFileExtension(String filename) {
        int lastDotIndex = filename.lastIndexOf('.');
        return lastDotIndex > 0 ? filename.substring(lastDotIndex + 1) : "";
    }
}
