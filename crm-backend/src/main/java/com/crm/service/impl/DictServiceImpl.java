package com.crm.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.crm.entity.Dict;
import com.crm.mapper.DictMapper;
import com.crm.service.DictService;
import org.springframework.stereotype.Service;

/**
 * 数据字典Service实现类
 */
@Service
public class DictServiceImpl extends ServiceImpl<DictMapper, Dict> implements DictService {
}
