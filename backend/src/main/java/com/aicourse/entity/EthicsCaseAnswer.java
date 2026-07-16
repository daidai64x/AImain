package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("ethics_case_answer")
public class EthicsCaseAnswer implements Serializable {
    private static final long serialVersionUID = 1L;

    @TableId(value = "answer_id", type = IdType.AUTO)
    private Long answerId;

    private Long caseId;
    private Long userId;
    private String userName;
    private String riskPoints;
    private String harms;
    private String legalBasis;
    private String responsibilitySubjects;
    private String rectification;
    private String status;
    private Integer score;
    private String comment;
    private String aiFeedback;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
