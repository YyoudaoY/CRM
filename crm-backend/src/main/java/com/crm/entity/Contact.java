package com.crm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 联系人实体类
 */
@Data
@TableName("crm_contact")
public class Contact {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    private Long customerId;
    private String name;
    private String position;
    private String phone;
    private String email;
    private Boolean isPrimary;
    private String remark;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
    
    @TableLogic
    private Integer deleted;
}
