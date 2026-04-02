package com.crm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 商机实体类
 */
@Data
@TableName("crm_opportunity")
public class Opportunity {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    private String name;
    private Long customerId;
    private BigDecimal amount;
    private Integer stage;
    private Long ownerId;
    private String source;
    private String remark;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
    
    @TableLogic
    private Integer deleted;
}
