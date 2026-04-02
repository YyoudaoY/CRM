<template>
  <div class="search-bar">
    <el-form :model="formData" :inline="true" :label-width="labelWidth">
      <el-row :gutter="20">
        <el-col v-for="item in searchItems" :key="item.prop" :span="item.span || 6">
          <el-form-item :label="item.label">
            <!-- 输入框 -->
            <el-input
              v-if="item.type === 'input' || !item.type"
              v-model="formData[item.prop]"
              :placeholder="item.placeholder || `请输入${item.label}`"
              :clearable="item.clearable !== false"
              @keyup.enter="handleSearch"
            />
            
            <!-- 选择器 -->
            <el-select
              v-else-if="item.type === 'select'"
              v-model="formData[item.prop]"
              :placeholder="item.placeholder || `请选择${item.label}`"
              :clearable="item.clearable !== false"
              :filterable="item.filterable"
              style="width: 100%"
            >
              <el-option
                v-for="opt in item.options"
                :key="opt.value"
                :label="opt.label"
                :value="opt.value"
              />
            </el-select>
            
            <!-- 日期范围 -->
            <el-date-picker
              v-else-if="item.type === 'daterange'"
              v-model="formData[item.prop]"
              type="daterange"
              :placeholder="item.placeholder || ['开始日期', '结束日期']"
              :clearable="item.clearable !== false"
              :value-format="item.valueFormat || 'YYYY-MM-DD'"
              style="width: 100%"
            />
            
            <!-- 日期时间范围 -->
            <el-date-picker
              v-else-if="item.type === 'datetimerange'"
              v-model="formData[item.prop]"
              type="datetimerange"
              :placeholder="item.placeholder || ['开始时间', '结束时间']"
              :clearable="item.clearable !== false"
              :value-format="item.valueFormat || 'YYYY-MM-DD HH:mm:ss'"
              style="width: 100%"
            />
          </el-form-item>
        </el-col>
        
        <el-col :span="btnSpan || 6">
          <el-form-item>
            <el-button type="primary" :icon="Search" @click="handleSearch">
              查询
            </el-button>
            <el-button :icon="Refresh" @click="handleReset">
              重置
            </el-button>
            <slot name="extra"></slot>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import { Search, Refresh } from '@element-plus/icons-vue'

interface SearchItem {
  prop: string
  label: string
  type?: 'input' | 'select' | 'daterange' | 'datetimerange'
  placeholder?: string | string[]
  clearable?: boolean
  span?: number
  options?: Array<{ label: string; value: any }>
  filterable?: boolean
  valueFormat?: string
}

interface Props {
  searchItems: SearchItem[]
  labelWidth?: string | number
  btnSpan?: number
}

const props = withDefaults(defineProps<Props>(), {
  labelWidth: 'auto',
  btnSpan: 6
})

const emit = defineEmits<{
  (e: 'search', data: Record<string, any>): void
  (e: 'reset'): void
}>()

const formData = ref<Record<string, any>>({})

// 初始化表单数据
props.searchItems.forEach(item => {
  formData.value[item.prop] = ''
})

const handleSearch = () => {
  emit('search', formData.value)
}

const handleReset = () => {
  props.searchItems.forEach(item => {
    formData.value[item.prop] = ''
  })
  emit('reset')
  emit('search', formData.value)
}

defineExpose({
  formData,
  reset: handleReset
})
</script>

<style scoped lang="scss">
.search-bar {
  background: #fff;
  padding: 20px;
  border-radius: 4px;
  margin-bottom: 20px;

  :deep(.el-form-item) {
    margin-bottom: 0;
  }
}

// 响应式设计
@media (max-width: 768px) {
  .search-bar {
    padding: 15px;

    :deep(.el-col) {
      width: 100% !important;
      flex: 0 0 100%;
      max-width: 100%;
      margin-bottom: 10px;
    }

    :deep(.el-form-item__label) {
      width: 100px !important;
    }
  }
}
</style>
