package com.crm.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.crm.entity.Role;
import com.crm.mapper.RoleMapper;
import com.crm.service.RoleService;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

/**
 * 角色Service实现类
 */
@Service
public class RoleServiceImpl extends ServiceImpl<RoleMapper, Role> implements RoleService {
}
