package com.aicourse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("discussion_topic")
public class DiscussionTopic implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    private Integer categoryId;

    private Long userId;

    private String title;

    private String content;

    private Integer viewCount;

    private Integer replyCount;

    private LocalDateTime lastReplyTime;

    private Integer status;

    private LocalDateTime createTime;

    private LocalDateTime updateTime;
}
