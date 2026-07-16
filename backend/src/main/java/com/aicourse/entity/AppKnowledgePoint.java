package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("app_knowledge_point")
public class AppKnowledgePoint {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String title;

    private String desc;

    private String categoryGroup;

    private String categoryName;

    private String iconCode;

    private Integer sortWeight;

    private String keyCode;

    private Integer status;

    private LocalDateTime createTime;

    private LocalDateTime updateTime;
}
