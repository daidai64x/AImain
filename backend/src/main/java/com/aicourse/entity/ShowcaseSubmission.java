package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 优秀作品提交记录实体类（学生上传，管理员审核）
 */
@Data
@TableName("showcase_submission")
public class ShowcaseSubmission {
    
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 作品标题
     */
    private String title;
    
    /**
     * 作者姓名
     */
    private String author;
    
    /**
     * 班级
     */
    private String className;
    
    /**
     * 作品类别
     */
    private String categoryName;
    
    /**
     * 作品简介
     */
    private String description;
    
    /**
     * 文件名
     */
    private String fileName;
    
    /**
     * 文件路径
     */
    private String filePath;
    
    /**
     * 文件大小（字节）
     */
    private Long fileSize;
    
    /**
     * 是否为视频：0-否，1-是
     */
    private Integer isVideo;
    
    /**
     * 状态：pending-待审核，approved-已通过，rejected-已打回
     */
    private String status;
    
    /**
     * 打回原因
     */
    private String rejectReason;
    
    /**
     * 审核人ID
     */
    private Long reviewerId;
    
    /**
     * 审核时间
     */
    private LocalDateTime reviewTime;
    
    /**
     * 提交人ID（学生）
     */
    private Long submitterId;
    
    /**
     * 提交时间
     */
    private LocalDateTime submitTime;
    
    /**
     * 更新时间
     */
    private LocalDateTime updateTime;
}
