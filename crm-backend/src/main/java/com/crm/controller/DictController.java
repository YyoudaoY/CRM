package com.crm.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.crm.common.Result;
import com.crm.entity.Dict;
import com.crm.service.DictService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 数据字典控制器
 */
@RestController
@RequestMapping("/system/dictionaries")
@RequiredArgsConstructor
public class DictController {

    private final DictService dictService;

    /**
     * 分页查询字典列表
     */
    @GetMapping
    public Result<Page<Dict>> getDictList(
            @RequestParam(defaultValue = "1") Integer page,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String dictType) {
        Page<Dict> pageParam = new Page<>(page, pageSize);
        LambdaQueryWrapper<Dict> wrapper = new LambdaQueryWrapper<>();
        if (dictType != null) {
            wrapper.eq(Dict::getDictType, dictType);
        }
        wrapper.orderByAsc(Dict::getDictSort);
        Page<Dict> result = dictService.page(pageParam, wrapper);
        return Result.success(result);
    }

    /**
     * 根据类型获取字典列表
     */
    @GetMapping("/type/{dictType}")
    public Result<List<Dict>> getDictByType(@PathVariable String dictType) {
        LambdaQueryWrapper<Dict> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Dict::getDictType, dictType)
                .eq(Dict::getStatus, 1)
                .orderByAsc(Dict::getDictSort);
        List<Dict> list = dictService.list(wrapper);
        return Result.success(list);
    }

    /**
     * 获取字典详情
     */
    @GetMapping("/{id}")
    public Result<Dict> getDictDetail(@PathVariable Long id) {
        Dict dict = dictService.getById(id);
        return Result.success(dict);
    }

    /**
     * 新增字典
     */
    @PostMapping
    public Result<Void> createDict(@RequestBody Dict dict) {
        boolean success = dictService.save(dict);
        return success ? Result.success("新增成功", null) : Result.error("新增失败");
    }

    /**
     * 修改字典
     */
    @PutMapping("/{id}")
    public Result<Void> updateDict(@PathVariable Long id, @RequestBody Dict dict) {
        dict.setId(id);
        boolean success = dictService.updateById(dict);
        return success ? Result.success("修改成功", null) : Result.error("修改失败");
    }

    /**
     * 删除字典
     */
    @DeleteMapping("/{id}")
    public Result<Void> deleteDict(@PathVariable Long id) {
        boolean success = dictService.removeById(id);
        return success ? Result.success("删除成功", null) : Result.error("删除失败");
    }
}
