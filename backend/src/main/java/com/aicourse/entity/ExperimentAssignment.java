package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("experiment_assignment")
public class ExperimentAssignment {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Integer experimentNo;

    private String title;

    private String description;

    private String theoryContent;

    private String requirementContent;

    private BigDecimal maxScore;

    private Integer sortOrder;

    private Integer status;

    private String category;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
