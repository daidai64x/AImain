package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 优秀作品实体类
 */
@Data
@TableName("showcase_work")
public class ShowcaseWork {
    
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
     * 上传用户ID
     */
    private Long userId;
    
    /**
     * 作品类别
     */
    private String categoryName;
    
    /**
     * 作品简介
     */
    private String description;
    
    /**
     * 文件路径（临时路径或公开目录路径）
     */
    private String filePath;
    
    /**
     * 封面图URL
     */
    private String coverUrl;
    
    /**
     * 是否为视频
     */
    private Integer isVideo;
    
    /**
     * 排序（1-5）
     */
    private Integer sort;
    
    /**
     * 是否加入首页轮播：0-不加入，1-加入轮播
     */
    private Integer isCarousel;
    
    /**
     * 展示状态：0-待审核，1-审核通过已启用，2-审核拒绝打回
     */
    private Integer status;
    
    /**
     * 审核意见（数据库无此字段）
     */
    @TableField(exist = false)
    private String reviewComment;
    
    /**
     * 创建时间
     */
    private LocalDateTime createTime;
    
    /**
     * 更新时间
     */
    private LocalDateTime updateTime;
}
