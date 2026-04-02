package com.crm.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.crm.entity.Customer;

/**
 * 客户Service接口
 */
public interface CustomerService extends IService<Customer> {
    
    /**
     * 分页查询客户列表
     */
    Page<Customer> getCustomerList(Page<Customer> page, Customer customer);
    
    /**
     * 查重客户名称
     */
    boolean checkNameExists(String name);
    
    /**
     * 查重客户公司
     */
    boolean checkCompanyExists(String company);
}
