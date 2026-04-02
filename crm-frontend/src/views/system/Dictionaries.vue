<template>
  <div class="dictionaries-page">
    <PageHeader title="数据字典">
      <el-button type="primary" :icon="Plus" @click="handleAdd">
        新增字典
      </el-button>
    </PageHeader>

    <el-tabs v-model="activeTab" @tab-change="handleTabChange">
      <el-tab-pane
        v-for="dictType in dictTypes"
        :key="dictType.value"
        :label="dictType.label"
        :name="dictType.value"
      >
        <DataTable
          v-model:data="tableData"
          :loading="loading"
          :actions="actions"
          :index="true"
          @page-change="handlePageChange"
          @size-change="handleSizeChange"
        >
          <el-table-column prop="dictLabel" label="字典标签" min-width="120" />
          <el-table-column prop="dictValue" label="字典值" min-width="120" />
          <el-table-column prop="dictSort" label="排序" width="80" />
          <el-table-column prop="status" label="状态" width="80">
            <template #default="{ row }">
              <el-tag :type="row.status === 1 ? 'success' : 'danger'">
                {{ row.status === 1 ? '启用' : '禁用' }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column prop="remark" label="备注" min-width="150" />
          <el-table-column prop="createdAt" label="创建时间" min-width="160" />
        </DataTable>
      </el-tab-pane>
    </el-tabs>

    <FormDialog
      v-model="dialogVisible"
      :title="dialogTitle"
      :form-data="formData"
      :form-items="formItems"
      :form-rules="formRules"
      width="600px"
      @confirm="handleSave"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { ElMessage } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import PageHeader from '@/components/common/PageHeader.vue'
import DataTable from '@/components/common/DataTable.vue'
import FormDialog from '@/components/common/FormDialog.vue'

const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('新增字典')
const activeTab = ref('customer_status')
const tableData = ref([])

const dictTypes = [
  { label: '客户状态', value: 'customer_status' },
  { label: '客户级别', value: 'customer_level' },
  { label: '线索来源', value: 'lead_source' },
  { label: '商机阶段', value: 'opportunity_stage' }
]

const formData = reactive({
  dictType: 'customer_status',
  dictLabel: '',
  dictValue: '',
  dictSort: 0,
  status: 1,
  remark: ''
})

const formItems = [
  { 
    prop: 'dictType', 
    label: '字典类型', 
    type: 'select', 
    span: 12,
    options: dictTypes
  },
  { prop: 'dictLabel', label: '字典标签', span: 12 },
  { prop: 'dictValue', label: '字典值', span: 12 },
  { prop: 'dictSort', label: '排序', type: 'number', span: 12, min: 0 },
  { 
    prop: 'status', 
    label: '状态', 
    type: 'select', 
    span: 12,
    options: [
      { label: '启用', value: 1 },
      { label: '禁用', value: 0 }
    ]
  },
  { prop: 'remark', label: '备注', type: 'textarea', span: 24, rows: 3 }
]

const formRules = {
  dictType: [{ required: true, message: '请选择字典类型', trigger: 'change' }],
  dictLabel: [{ required: true, message: '请输入字典标签', trigger: 'blur' }],
  dictValue: [{ required: true, message: '请输入字典值', trigger: 'blur' }]
}

const actions = [
  { key: 'edit', label: '编辑', handler: handleEdit },
  { key: 'delete', label: '删除', type: 'danger', handler: handleDelete }
]

function handleAdd() {
  dialogTitle.value = '新增字典'
  formData.dictType = activeTab.value
  Object.assign(formData, { dictType: activeTab.value, dictLabel: '', dictValue: '', dictSort: 0, status: 1, remark: '' })
  dialogVisible.value = true
}

function handleEdit(row: any) {
  dialogTitle.value = '编辑字典'
  Object.assign(formData, row)
  dialogVisible.value = true
}

function handleDelete(row: any) {
  ElMessage.success('删除成功')
}

function handleTabChange(tabName: string) {
  formData.dictType = tabName
  ElMessage.info(`切换到标签: ${tabName}`)
}

function handleSave() {
  ElMessage.success('保存成功')
  dialogVisible.value = false
}

function handlePageChange() {}
function handleSizeChange() {}
</script>

<style scoped lang="scss">
.dictionaries-page {
  padding: 20px;

  :deep(.el-tabs) {
    background: #fff;
    padding: 20px;
    border-radius: 4px;

    .el-tabs__content {
      padding: 0;
    }
  }
}
</style>
