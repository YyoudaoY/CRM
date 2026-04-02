package com.crm.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.crm.entity.User;

/**
 * 用户Service接口
 */
public interface UserService extends IService<User> {
    
    /**
     * 用户登录
     */
    String login(String username, String password);
    
    /**
     * 根据用户名获取用户
     */
    User getByUsername(String username);
    /**
     * 根据Token获取用户信息
     */
    User getUserInfoByUserId(Long userId);
    
    /**
     * 分页查询用户列表
     */
    Page<User> getUserList(Page<User> page, User user);
    
    /**
     * 新增用户
     */
    boolean createUser(User user);
    
    /**
     * 修改用户
     */
    boolean updateUser(User user);
    
    /**
     * 删除用户
     */
    boolean deleteUser(Long id);
    
    /**
     * 重置密码
     */
    boolean resetPassword(Long id, String password);
    
    /**
     * 修改用户状态
     */
    boolean toggleStatus(Long id, Integer status);
}
