package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("discussion_reply")
public class DiscussionReply implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    private Long topicId;

    private Long userId;

    private Long parentId;

    private Long replyToUserId;

    private String content;

    private Integer status;

    private LocalDateTime createTime;
}
