package com.crm.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 合同实体类
 */
@Data
@TableName("crm_contract")
public class Contract {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    private String name;
    private String contractNo;
    private Long customerId;
    private BigDecimal amount;
    private LocalDateTime startDate;
    private LocalDateTime endDate;
    private Integer status;
    private String remark;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;
    
    @TableLogic
    private Integer deleted;
}
