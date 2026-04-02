<template>
  <div class="roles-page">
    <PageHeader title="角色管理">
      <el-button type="primary" :icon="Plus" @click="handleAdd">
        新增角色
      </el-button>
    </PageHeader>

    <DataTable
      v-model:data="tableData"
      :loading="loading"
      :actions="actions"
      @page-change="handlePageChange"
      @size-change="handleSizeChange"
    >
      <el-table-column prop="roleName" label="角色名称" min-width="150" />
      <el-table-column prop="roleKey" label="权限标识" min-width="150" />
      <el-table-column prop="sort" label="排序" width="80" />
      <el-table-column prop="status" label="状态" width="80">
        <template #default="{ row }">
          <el-tag :type="row.status === 1 ? 'success' : 'danger'">
            {{ row.status === 1 ? '启用' : '禁用' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="createdAt" label="创建时间" min-width="160" />
    </DataTable>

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
const dialogTitle = ref('新增角色')
const tableData = ref([])

const formData = reactive({
  roleName: '',
  roleKey: '',
  sort: 0,
  status: 1,
  remark: ''
})

const formItems = [
  { prop: 'roleName', label: '角色名称', span: 12 },
  { prop: 'roleKey', label: '权限标识', span: 12 },
  { prop: 'sort', label: '排序', type: 'number', span: 12, min: 0 },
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
  { prop: 'remark', label: '备注', type: 'textarea', span: 24 }
]

const formRules = {
  roleName: [{ required: true, message: '请输入角色名称', trigger: 'blur' }],
  roleKey: [{ required: true, message: '请输入权限标识', trigger: 'blur' }]
}

const actions = [
  { key: 'edit', label: '编辑', handler: handleEdit },
  { key: 'permission', label: '权限', type: 'warning', handler: handlePermission },
  { key: 'delete', label: '删除', type: 'danger', handler: handleDelete }
]

function handleAdd() {
  dialogTitle.value = '新增角色'
  Object.assign(formData, { roleName: '', roleKey: '', sort: 0, status: 1, remark: '' })
  dialogVisible.value = true
}

function handleEdit(row: any) {
  dialogTitle.value = '编辑角色'
  Object.assign(formData, row)
  dialogVisible.value = true
}

function handlePermission(row: any) {
  ElMessage.info('权限配置功能')
}

function handleDelete(row: any) {
  ElMessage.success('删除成功')
}

function handleSave() {
  ElMessage.success('保存成功')
  dialogVisible.value = false
}

function handlePageChange() {}
function handleSizeChange() {}
</script>

<style scoped lang="scss">
.roles-page {
  padding: 20px;
}
</style>
