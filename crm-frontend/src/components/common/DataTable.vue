<template>
  <div class="data-table">
    <div class="table-header" v-if="$slots.header">
      <slot name="header"></slot>
    </div>
    <el-table
      :data="tableData"
      :loading="loading"
      v-loading="loading"
      element-loading-text="加载中..."
      v-bind="$attrs"
      @selection-change="handleSelectionChange"
    >
      <el-table-column v-if="selection" type="selection" width="55" fixed="left" />
      <el-table-column v-if="index" type="index" label="序号" width="60" fixed="left" />
      
      <slot></slot>
      
      <el-table-column
        v-if="actions && actions.length > 0"
        label="操作"
        :width="actionWidth"
        fixed="right"
      >
        <template #default="scope">
          <slot name="actions" :row="scope.row">
            <el-button
              v-for="action in actions"
              :key="action.key"
              :type="action.type || 'primary'"
              :link="action.link !== false"
              :size="action.size || 'small'"
              :disabled="action.disabled?.(scope.row)"
              @click="action.handler?.(scope.row)"
              v-show="action.show?.(scope.row) !== false"
            >
              {{ action.label }}
            </el-button>
          </slot>
        </template>
      </el-table-column>
    </el-table>
    <div class="table-footer" v-if="pagination">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50, 100]"
        :total="total"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handlePageChange"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'

interface TableAction {
  key: string
  label: string
  type?: 'primary' | 'success' | 'warning' | 'danger' | 'info'
  size?: 'large' | 'default' | 'small'
  link?: boolean
  disabled?: (row: any) => boolean
  show?: (row: any) => boolean
  handler?: (row: any) => void
}

interface Props {
  data?: any[]
  loading?: boolean
  selection?: boolean
  index?: boolean
  actions?: TableAction[]
  actionWidth?: number | string
  pagination?: boolean
  total?: number
  page?: number
  pageSize?: number
}

const props = withDefaults(defineProps<Props>(), {
  data: () => [],
  loading: false,
  selection: false,
  index: true,
  actions: () => [],
  actionWidth: 200,
  pagination: true,
  total: 0,
  page: 1,
  pageSize: 10
})

const emit = defineEmits<{
  (e: 'update:data', value: any[]): void
  (e: 'update:total', value: number): void
  (e: 'update:page', value: number): void
  (e: 'update:pageSize', value: number): void
  (e: 'selection-change', selection: any[]): void
  (e: 'page-change', page: number): void
  (e: 'size-change', size: number): void
}>()

const tableData = computed({
  get: () => props.data,
  set: (value) => emit('update:data', value)
})

const currentPage = computed({
  get: () => props.page,
  set: (value) => emit('update:page', value)
})

const pagePageSize = computed({
  get: () => props.pageSize,
  set: (value) => emit('update:pageSize', value)
})

const handleSelectionChange = (selection: any[]) => {
  emit('selection-change', selection)
}

const handlePageChange = (page: number) => {
  emit('page-change', page)
}

const handleSizeChange = (size: number) => {
  emit('size-change', size)
}
</script>

<style scoped lang="scss">
.data-table {
  background: #fff;
  padding: 20px;
  border-radius: 4px;

  .table-header {
    margin-bottom: 15px;
  }

  .table-footer {
    margin-top: 15px;
    display: flex;
    justify-content: flex-end;
  }
}

// 响应式设计
@media (max-width: 768px) {
  .data-table {
    padding: 10px;

    :deep(.el-table) {
      font-size: 12px;
      
      .el-button--small {
        padding: 4px 8px;
      }
    }

    .table-footer {
      :deep(.el-pagination) {
        .el-pagination__sizes,
        .el-pagination__jump {
          display: none;
        }
      }
    }
  }
}
</style>
