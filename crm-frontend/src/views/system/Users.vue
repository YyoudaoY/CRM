<template>
  <div class="users-page">
    <PageHeader title="用户管理">
      <el-button type="primary" :icon="Plus" @click="handleAdd">
        新增用户
      </el-button>
    </PageHeader>

    <DataTable
      v-model:data="tableData"
      :loading="loading"
      :actions="actions"
      @page-change="handlePageChange"
      @size-change="handleSizeChange"
    >
      <el-table-column prop="username" label="用户名" min-width="120" />
      <el-table-column prop="realName" label="姓名" min-width="100" />
      <el-table-column prop="email" label="邮箱" min-width="180" />
      <el-table-column prop="phone" label="手机号" min-width="130" />
      <el-table-column prop="roleName" label="角色" min-width="100">
        <template #default="{ row }">
          <el-tag type="primary">{{ row.roleName }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" min-width="80">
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
const dialogTitle = ref('新增用户')
const tableData = ref([])

const formData = reactive({
  username: '',
  realName: '',
  email: '',
  phone: '',
  roleId: null,
  status: 1
})

const formItems = [
  { prop: 'username', label: '用户名', span: 12 },
  { prop: 'realName', label: '姓名', span: 12 },
  { prop: 'email', label: '邮箱', span: 12 },
  { prop: 'phone', label: '手机号', span: 12 },
  { 
    prop: 'roleId', 
    label: '角色', 
    type: 'select', 
    span: 12,
    options: [
      { label: '系统管理员', value: 1 },
      { label: '销售总监', value: 2 },
      { label: '销售经理', value: 3 },
      { label: '销售人员', value: 4 },
      { label: '客服人员', value: 5 }
    ]
  },
  { 
    prop: 'status', 
    label: '状态', 
    type: 'select', 
    span: 12,
    options: [
      { label: '启用', value: 1 },
      { label: '禁用', value: 0 }
    ]
  }
]

const formRules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  realName: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
  email: [
    { required: true, message: '请输入邮箱', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱格式', trigger: 'blur' }
  ],
  phone: [{ required: true, message: '请输入手机号', trigger: 'blur' }],
  roleId: [{ required: true, message: '请选择角色', trigger: 'change' }]
}

const actions = [
  { key: 'edit', label: '编辑', handler: handleEdit },
  { key: 'delete', label: '删除', type: 'danger', handler: handleDelete }
]

function handleAdd() {
  dialogTitle.value = '新增用户'
  Object.assign(formData, { username: '', realName: '', email: '', phone: '', roleId: null, status: 1 })
  dialogVisible.value = true
}

function handleEdit(row: any) {
  dialogTitle.value = '编辑用户'
  Object.assign(formData, row)
  dialogVisible.value = true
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
.users-page {
  padding: 20px;
}
</style>
