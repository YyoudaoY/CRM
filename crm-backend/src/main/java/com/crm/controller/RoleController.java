package com.crm.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.crm.common.Result;
import com.crm.entity.Role;
import com.crm.service.RoleService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

/**
 * 角色控制器
 */
@RestController
@RequestMapping("/system/roles")
@RequiredArgsConstructor
public class RoleController {

    private final RoleService roleService;

    /**
     * 分页查询角色列表
     */
    @GetMapping
    public Result<Page<Role>> getRoleList(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize) {
        Page<Role> pageParam = new Page<>(page, pageSize);
        Page<Role> result = roleService.page(pageParam);
        return Result.success(result);
    }

    /**
     * 获取角色详情
     */
    @GetMapping("/{id}")
    public Result<Role> getRoleDetail(@PathVariable Long id) {
        Role role = roleService.getById(id);
        return Result.success(role);
    }

    /**
     * 新增角色
     */
    @PostMapping
    public Result<Void> createRole(@RequestBody Role role) {
        boolean success = roleService.save(role);
        return success ? Result.success("新增成功", null) : Result.error("新增失败");
    }

    /**
     * 修改角色
     */
    @PutMapping("/{id}")
    public Result<Void> updateRole(@PathVariable Long id, @RequestBody Role role) {
        role.setId(id);
        boolean success = roleService.updateById(role);
        return success ? Result.success("修改成功", null) : Result.error("修改失败");
    }

    /**
     * 删除角色
     */
    @DeleteMapping("/{id}")
    public Result<Void> deleteRole(@PathVariable Long id) {
        boolean success = roleService.removeById(id);
        return success ? Result.success("删除成功", null) : Result.error("删除失败");
    }
}
