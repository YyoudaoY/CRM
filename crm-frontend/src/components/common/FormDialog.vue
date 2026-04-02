<template>
  <el-dialog
    v-model="visible"
    :title="title"
    :width="width"
    :close-on-click-modal="false"
    :close-on-press-escape="false"
    @close="handleClose"
  >
    <el-form
      ref="formRef"
      :model="formData"
      :rules="formRules"
      :label-width="labelWidth"
      :label-position="labelPosition"
    >
      <el-row :gutter="20">
        <el-col v-for="item in formItems" :key="item.prop" :span="item.span || 24">
          <el-form-item :label="item.label" :prop="item.prop">
            <!-- 输入框 -->
            <el-input
              v-if="item.type === 'input' || !item.type"
              v-model="formData[item.prop]"
              :placeholder="item.placeholder || `请输入${item.label}`"
              :disabled="item.disabled"
              :clearable="item.clearable !== false"
              :type="item.inputType || 'text'"
              :rows="item.rows"
              :maxlength="item.maxlength"
              :show-word-limit="item.showWordLimit"
            />
            
            <!-- 文本域 -->
            <el-input
              v-else-if="item.type === 'textarea'"
              v-model="formData[item.prop]"
              type="textarea"
              :placeholder="item.placeholder || `请输入${item.label}`"
              :disabled="item.disabled"
              :rows="item.rows || 4"
              :maxlength="item.maxlength"
              :show-word-limit="item.showWordLimit"
            />
            
            <!-- 数字输入 -->
            <el-input-number
              v-else-if="item.type === 'number'"
              v-model="formData[item.prop]"
              :min="item.min"
              :max="item.max"
              :step="item.step"
              :disabled="item.disabled"
              :controls-position="item.controlsPosition || 'right'"
              style="width: 100%"
            />
            
            <!-- 选择器 -->
            <el-select
              v-else-if="item.type === 'select'"
              v-model="formData[item.prop]"
              :placeholder="item.placeholder || `请选择${item.label}`"
              :disabled="item.disabled"
              :clearable="item.clearable !== false"
              :multiple="item.multiple"
              :filterable="item.filterable"
              style="width: 100%"
            >
              <el-option
                v-for="opt in item.options"
                :key="opt.value"
                :label="opt.label"
                :value="opt.value"
                :disabled="opt.disabled"
              />
            </el-select>
            
            <!-- 日期选择器 -->
            <el-date-picker
              v-else-if="item.type === 'date'"
              v-model="formData[item.prop]"
              type="date"
              :placeholder="item.placeholder || `请选择${item.label}`"
              :disabled="item.disabled"
              :clearable="item.clearable !== false"
              :value-format="item.valueFormat || 'YYYY-MM-DD'"
              style="width: 100%"
            />
            
            <!-- 日期时间选择器 -->
            <el-date-picker
              v-else-if="item.type === 'datetime'"
              v-model="formData[item.prop]"
              type="datetime"
              :placeholder="item.placeholder || `请选择${item.label}`"
              :disabled="item.disabled"
              :clearable="item.clearable !== false"
              :value-format="item.valueFormat || 'YYYY-MM-DD HH:mm:ss'"
              style="width: 100%"
            />
            
            <!-- 单选框 -->
            <el-radio-group
              v-else-if="item.type === 'radio'"
              v-model="formData[item.prop]"
              :disabled="item.disabled"
            >
              <el-radio
                v-for="opt in item.options"
                :key="opt.value"
                :label="opt.value"
                :disabled="opt.disabled"
              >
                {{ opt.label }}
              </el-radio>
            </el-radio-group>
            
            <!-- 复选框 -->
            <el-checkbox-group
              v-else-if="item.type === 'checkbox'"
              v-model="formData[item.prop]"
              :disabled="item.disabled"
            >
              <el-checkbox
                v-for="opt in item.options"
                :key="opt.value"
                :label="opt.value"
                :disabled="opt.disabled"
              >
                {{ opt.label }}
              </el-checkbox>
            </el-checkbox-group>
            
            <!-- 开关 -->
            <el-switch
              v-else-if="item.type === 'switch'"
              v-model="formData[item.prop]"
              :disabled="item.disabled"
              :active-text="item.activeText"
              :inactive-text="item.inactiveText"
            />
            
            <!-- 级联选择器 -->
            <el-cascader
              v-else-if="item.type === 'cascader'"
              v-model="formData[item.prop]"
              :options="item.options"
              :placeholder="item.placeholder || `请选择${item.label}`"
              :disabled="item.disabled"
              :clearable="item.clearable !== false"
              :props="item.props"
              style="width: 100%"
            />
            
            <!-- 自定义插槽 -->
            <slot v-else-if="item.type === 'slot'" :name="item.prop" :item="item"></slot>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    
    <template #footer>
      <div class="dialog-footer">
        <el-button @click="handleClose" :size="btnSize">取消</el-button>
        <el-button type="primary" @click="handleConfirm" :loading="loading" :size="btnSize">
          确定
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { FormInstance, FormRules } from 'element-plus'

interface FormItem {
  prop: string
  label: string
  type?: 'input' | 'textarea' | 'number' | 'select' | 'date' | 'datetime' | 'radio' | 'checkbox' | 'switch' | 'cascader' | 'slot'
  placeholder?: string
  disabled?: boolean
  clearable?: boolean
  span?: number
  // input
  inputType?: 'text' | 'password' | 'textarea'
  rows?: number
  maxlength?: number
  showWordLimit?: boolean
  // number
  min?: number
  max?: number
  step?: number
  controlsPosition?: 'right' | ''
  // select, radio, checkbox, cascader
  options?: Array<{ label: string; value: any; disabled?: boolean }>
  multiple?: boolean
  filterable?: boolean
  props?: Record<string, any>
  // date
  valueFormat?: string
  // switch
  activeText?: string
  inactiveText?: string
}

interface Props {
  modelValue: boolean
  title: string
  formData: Record<string, any>
  formItems: FormItem[]
  formRules?: FormRules
  width?: string | number
  labelWidth?: string | number
  labelPosition?: 'left' | 'right' | 'top'
  loading?: boolean
  btnSize?: 'large' | 'default' | 'small'
}

const props = withDefaults(defineProps<Props>(), {
  width: '600px',
  labelWidth: '100px',
  labelPosition: 'right',
  loading: false,
  btnSize: 'default'
})

const emit = defineEmits<{
  (e: 'update:modelValue', value: boolean): void
  (e: 'confirm'): void
  (e: 'close'): void
}>()

const formRef = ref<FormInstance>()
const visible = computed({
  get: () => props.modelValue,
  set: (value) => emit('update:modelValue', value)
})

const handleClose = () => {
  formRef.value?.resetFields()
  emit('close')
  visible.value = false
}

const handleConfirm = async () => {
  if (!formRef.value) return
  await formRef.value.validate((valid) => {
    if (valid) {
      emit('confirm')
    }
  })
}

defineExpose({
  validate: () => formRef.value?.validate(),
  resetFields: () => formRef.value?.resetFields(),
  clearValidate: () => formRef.value?.clearValidate()
})
</script>

<style scoped lang="scss">
.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

// 响应式设计
@media (max-width: 768px) {
  :deep(.el-dialog) {
    width: 95% !important;
    margin: 0 auto;
  }
  
  :deep(.el-form-item__label) {
    width: 100% !important;
    text-align: left;
  }
}
</style>
