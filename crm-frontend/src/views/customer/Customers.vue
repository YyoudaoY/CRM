<template>
  <div class="customers-page">
    <PageHeader title="客户管理">
      <el-button type="primary" :icon="Plus" @click="handleAdd">
        新增客户
      </el-button>
    </PageHeader>

    <SearchBar
      :search-items="searchItems"
      @search="handleSearch"
    />

    <DataTable
      v-model:data="tableData"
      :loading="loading"
      :actions="actions"
      v-model:page="page"
      v-model:page-size="pageSize"
      :total="total"
      @page-change="fetchData"
      @size-change="fetchData"
    >
      <el-table-column prop="name" label="客户名称" min-width="120" />
      <el-table-column prop="company" label="公司名称" min-width="180" />
      <el-table-column prop="industry" label="行业" min-width="100" />
      <el-table-column prop="status" label="客户状态" min-width="100">
        <template #default="{ row }">
          <el-tag :type="getStatusType(row.status)">{{ getStatusLabel(row.status) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="level" label="客户级别" min-width="100">
        <template #default="{ row }">
          <el-tag :type="getLevelType(row.level)">{{ getLevelLabel(row.level) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="source" label="来源" min-width="100" />
      <el-table-column prop="createdAt" label="创建时间" min-width="160" />
    </DataTable>

    <FormDialog
      v-model="dialogVisible"
      :title="dialogTitle"
      :form-data="formData"
      :form-items="formItems"
      :form-rules="formRules"
      width="700px"
      @confirm="handleSave"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import PageHeader from '@/components/common/PageHeader.vue'
import DataTable from '@/components/common/DataTable.vue'
import SearchBar from '@/components/common/SearchBar.vue'
import FormDialog from '@/components/common/FormDialog.vue'
import * as customerApi from '@/api/customer'
import type { Customer } from '@/api/customer'

const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('新增客户')
const tableData = ref<Customer[]>([])
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)

const formData = reactive<Customer>({
  name: '',
  company: '',
  industry: '',
  scale: '',
  status: 'potential',
  level: 'normal',
  source: '',
  ownerId: 0,
  address: '',
  website: '',
  remark: ''
})

const searchItems = [
  { prop: 'name', label: '客户名称', type: 'input', span: 6 },
  { prop: 'company', label: '公司名称', type: 'input', span: 6 },
  {
    prop: 'status',
    label: '客户状态',
    type: 'select',
    span: 6,
    options: [
      { label: '潜在客户', value: 'potential' },
      { label: '意向客户', value: 'interested' },
      { label: '成交客户', value: 'signed' },
      { label: '流失客户', value: 'lost' }
    ]
  },
  {
    prop: 'level',
    label: '客户级别',
    type: 'select',
    span: 6,
    options: [
      { label: '普通客户', value: 'normal' },
      { label: '重要客户', value: 'important' },
      { label: '核心客户', value: 'core' }
    ]
  }
]

const formItems = [
  { prop: 'name', label: '客户名称', span: 12 },
  { prop: 'company', label: '公司名称', span: 12 },
  {
    prop: 'industry',
    label: '行业',
    type: 'select',
    span: 12,
    options: [
      { label: '互联网', value: 'internet' },
      { label: '金融', value: 'finance' },
      { label: '制造业', value: 'manufacturing' },
      { label: '零售', value: 'retail' },
      { label: '其他', value: 'other' }
    ]
  },
  {
    prop: 'scale',
    label: '公司规模',
    type: 'select',
    span: 12,
    options: [
      { label: '1-50人', value: '1-50' },
      { label: '50-200人', value: '50-200' },
      { label: '200-1000人', value: '200-1000' },
      { label: '1000人以上', value: '1000+' }
    ]
  },
  {
    prop: 'status',
    label: '客户状态',
    type: 'select',
    span: 12,
    options: [
      { label: '潜在客户', value: 'potential' },
      { label: '意向客户', value: 'interested' },
      { label: '成交客户', value: 'signed' },
      { label: '流失客户', value: 'lost' }
    ]
  },
  {
    prop: 'level',
    label: '客户级别',
    type: 'select',
    span: 12,
    options: [
      { label: '普通客户', value: 'normal' },
      { label: '重要客户', value: 'important' },
      { label: '核心客户', value: 'core' }
    ]
  },
  {
    prop: 'source',
    label: '客户来源',
    type: 'select',
    span: 12,
    options: [
      { label: '网站推广', value: 'website' },
      { label: '社交媒体', value: 'social' },
      { label: '电话咨询', value: 'phone' },
      { label: '参加展会', value: 'exhibition' },
      { label: '客户推荐', value: 'referral' }
    ]
  },
  { prop: 'address', label: '地址', span: 12 },
  { prop: 'website', label: '网站', span: 12 },
  { prop: 'remark', label: '备注', type: 'textarea', span: 24, rows: 3 }
]

const formRules = {
  name: [{ required: true, message: '请输入客户名称', trigger: 'blur' }],
  company: [{ required: true, message: '请输入公司名称', trigger: 'blur' }]
}

const actions = [
  { key: 'edit', label: '编辑', handler: handleEdit },
  { key: 'delete', label: '删除', type: 'danger', handler: handleDelete }
]

function fetchData() {
  loading.value = true
  customerApi.getCustomerListApi({ page: page.value, pageSize: pageSize.value }).then((res: any) => {
    tableData.value = res.data.records
    total.value = res.data.total
  }).finally(() => {
    loading.value = false
  })
}

function handleSearch(params: any) {
  Object.assign(params, { page: 1 })
  // TODO: 实现搜索
  fetchData()
}

function handleAdd() {
  dialogTitle.value = '新增客户'
  Object.assign(formData, {
    name: '',
    company: '',
    industry: '',
    scale: '',
    status: 'potential',
    level: 'normal',
    source: '',
    ownerId: 0,
    address: '',
    website: '',
    remark: ''
  })
  dialogVisible.value = true
}

function handleEdit(row: Customer) {
  dialogTitle.value = '编辑客户'
  Object.assign(formData, row)
  dialogVisible.value = true
}

function handleDelete(row: Customer) {
  ElMessage.success('删除成功')
}

function handleSave() {
  ElMessage.success('保存成功')
  dialogVisible.value = false
  fetchData()
}

function getStatusType(status: string) {
  const map: Record<string, string> = {
    potential: 'info',
    interested: 'warning',
    signed: 'success',
    lost: 'danger'
  }
  return map[status] || ''
}

function getStatusLabel(status: string) {
  const map: Record<string, string> = {
    potential: '潜在客户',
    interested: '意向客户',
    signed: '成交客户',
    lost: '流失客户'
  }
  return map[status] || status
}

function getLevelType(level: string) {
  const map: Record<string, string> = {
    normal: 'info',
    important: 'warning',
    core: 'danger'
  }
  return map[level] || ''
}

function getLevelLabel(level: string) {
  const map: Record<string, string> = {
    normal: '普通客户',
    important: '重要客户',
    core: '核心客户'
  }
  return map[level] || level
}

onMounted(() => {
  fetchData()
})
</script>

<style scoped lang="scss">
.customers-page {
  padding: 20px;
}
</style>
