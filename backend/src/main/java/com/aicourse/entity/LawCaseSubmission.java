package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 法律案例提交记录实体类
 */
@Data
@TableName("law_case_submission")
public class LawCaseSubmission {

    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 所属法律类型（cyber-security/data-security/privacy/copyright）
     */
    private String lawKey;

    /**
     * 案例标题
     */
    private String title;

    /**
     * 案例链接
     */
    private String url;

    /**
     * 案例说明
     */
    private String description;

    /**
     * 审核状态：0待审核 1已通过 2已拒绝
     */
    private Integer status;

    /**
     * 提交者ID
     */
    private Long submitterId;

    /**
     * 提交者用户名
     */
    private String submitterName;

    /**
     * 审核备注
     */
    private String remark;

    /**
     * 创建时间
     */
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    private LocalDateTime updateTime;
}
