package com.crm.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.crm.entity.Dict;
import org.apache.ibatis.annotations.Mapper;

/**
 * 数据字典Mapper接口
 */
@Mapper
public interface DictMapper extends BaseMapper<Dict> {
}
