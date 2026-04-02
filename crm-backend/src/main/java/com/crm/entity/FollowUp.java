package com.crm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 跟进记录实体类
 */
@Data
@TableName("crm_follow_up")
public class FollowUp {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    private Long customerId;
    private Long leadId;
    private Long opportunityId;
    private String title;
    private String content;
    private LocalDateTime followUpTime;
    private Long ownerId;
    private String status;
    private String remark;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
    
    @TableLogic
    private Integer deleted;
}
