package com.crm.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.crm.entity.Customer;
import com.crm.mapper.CustomerMapper;
import com.crm.service.CustomerService;
import org.springframework.stereotype.Service;

@Service
public class CustomerServiceImpl extends ServiceImpl<CustomerMapper, Customer> implements CustomerService {

    @Override
    public Page<Customer> getCustomerList(Page<Customer> page, Customer customer) {
        LambdaQueryWrapper<Customer> wrapper = new LambdaQueryWrapper<>();
        if (customer.getName() != null) {
            wrapper.like(Customer::getName, customer.getName());
        }
        if (customer.getCompany() != null) {
            wrapper.like(Customer::getCompany, customer.getCompany());
        }
        if (customer.getStatus() != null) {
            wrapper.eq(Customer::getStatus, customer.getStatus());
        }
        if (customer.getLevel() != null) {
            wrapper.eq(Customer::getLevel, customer.getLevel());
        }
        return getBaseMapper().selectPage(page, wrapper);
    }

    @Override
    public boolean checkNameExists(String name) {
        Long count = getBaseMapper().selectCount(
                new LambdaQueryWrapper<Customer>()
                        .eq(Customer::getName, name)
        );
        return count > 0;
    }

    @Override
    public boolean checkCompanyExists(String company) {
        Long count = getBaseMapper().selectCount(
                new LambdaQueryWrapper<Customer>()
                        .eq(Customer::getCompany, company)
        );
        return count > 0;
    }
}
