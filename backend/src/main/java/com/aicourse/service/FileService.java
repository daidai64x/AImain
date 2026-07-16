package com.aicourse.service;

import com.aicourse.dto.FileInfoDTO;

import java.util.List;

/**
 * 文件服务接口
 */
public interface FileService {
    
    /**
     * 获取指定目录下的文件列表（真实文件信息）
     * @param category 类别名称（如：视频作品、图片海报等）
     * @return 文件信息列表
     */
    List<FileInfoDTO> getFilesByCategory(String category);
    
    /**
     * 获取文件的真实大小
     * @param filePath 文件路径
     * @return 文件大小（字节）
     */
    Long getFileSize(String filePath);
    
    /**
     * 获取文件的最后修改时间
     * @param filePath 文件路径
     * @return 格式化的时间字符串
     */
    String getFileModifyTime(String filePath);
}
