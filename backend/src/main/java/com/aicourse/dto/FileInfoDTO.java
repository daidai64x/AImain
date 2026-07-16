package com.aicourse.dto;

import lombok.Data;

/**
 * 文件信息DTO
 */
@Data
public class FileInfoDTO {
    
    /**
     * 文件名
     */
    private String name;
    
    /**
     * 文件路径
     */
    private String path;
    
    /**
     * 文件大小（字节）
     */
    private Long size;
    
    /**
     * 是否为视频
     */
    private Boolean isVideo;
    
    /**
     * 修改时间（格式化字符串）
     */
    private String modifyTime;
    
    /**
     * 文件类型（扩展名）
     */
    private String fileType;
}
