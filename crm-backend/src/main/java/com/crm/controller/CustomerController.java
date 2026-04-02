package com.crm.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.crm.common.Result;
import com.crm.entity.Customer;
import com.crm.service.CustomerService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 客户控制器
 */
@RestController
@RequestMapping("/customers")
@RequiredArgsConstructor
public class CustomerController {

    private final CustomerService customerService;

    /**
     * 分页查询客户列表
     */
    @GetMapping
    public Result<Page<Customer>> getCustomerList(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize,
            Customer customer) {
        Page<Customer> pageParam = new Page<>(page, pageSize);
        Page<Customer> result = customerService.getCustomerList(pageParam, customer);
        return Result.success(result);
    }

    /**
     * 获取客户详情
     */
    @GetMapping("/{id}")
    public Result<Customer> getCustomerDetail(@PathVariable Long id) {
        Customer customer = customerService.getById(id);
        return Result.success(customer);
    }

    /**
     * 新增客户
     */
    @PostMapping
    public Result<Void> createCustomer(@RequestBody Customer customer) {
        boolean success = customerService.save(customer);
        return success ? Result.success("新增成功", null) : Result.error("新增失败");
    }

    /**
     * 修改客户
     */
    @PutMapping("/{id}")
    public Result<Void> updateCustomer(@PathVariable Long id, @RequestBody Customer customer) {
        customer.setId(id);
        boolean success = customerService.updateById(customer);
        return success ? Result.success("修改成功", null) : Result.error("修改失败");
    }

    /**
     * 删除客户
     */
    @DeleteMapping("/{id}")
    public Result<Void> deleteCustomer(@PathVariable Long id) {
        boolean success = customerService.removeById(id);
        return success ? Result.success("删除成功", null) : Result.error("删除失败");
    }

    /**
     * 客户查重
     */
    @GetMapping("/check/name")
    public Result<Boolean> checkName(@RequestParam String name) {
        boolean exists = customerService.checkNameExists(name);
        return Result.success(exists);
    }

    @GetMapping("/check/company")
    public Result<Boolean> checkCompany(@RequestParam String company) {
        boolean exists = customerService.checkCompanyExists(company);
        return Result.success(exists);
    }
}
