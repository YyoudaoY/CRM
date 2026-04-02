package com.crm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 线索实体类
 */
@Data
@TableName("crm_lead")
public class Lead {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    private String name;
    private String company;
    private String industry;
    private String position;
    private String phone;
    private String email;
    private Integer stage;
    private String source;
    private Long ownerId;
    private String remark;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
    
    @TableLogic
    private Integer deleted;
}
