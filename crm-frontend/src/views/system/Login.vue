<template>
  <div class="login-container">
    <el-card class="login-card">
      <div class="login-header">
        <h1>CRM客户管理系统</h1>
        <p>欢迎使用</p>
      </div>
      <el-form
        ref="loginFormRef"
        :model="loginForm"
        :rules="loginRules"
        @keyup.enter="handleLogin"
      >
        <el-form-item prop="username">
          <el-input
            v-model="loginForm.username"
            placeholder="请输入用户名"
            :prefix-icon="User"
            size="large"
          />
        </el-form-item>
        <el-form-item prop="password">
          <el-input
            v-model="loginForm.password"
            type="password"
            placeholder="请输入密码"
            :prefix-icon="Lock"
            size="large"
            show-password
          />
        </el-form-item>
        <el-form-item>
          <el-button
            type="primary"
            size="large"
            :loading="loading"
            @click="handleLogin"
            style="width: 100%"
          >
            {{ loading ? '登录中...' : '登录' }}
          </el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()

const loginFormRef = ref()
const loading = ref(false)

const loginForm = reactive({
  username: '',
  password: ''
})

const loginRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
  ]
}

const handleLogin = async () => {
  if (!loginFormRef.value) return
  
  await loginFormRef.value.validate((valid) => {
    if (valid) {
      loading.value = true
      // 模拟登录
      setTimeout(() => {
        userStore.setToken('mock-token-123456')
        userStore.setUserInfo({
          id: 1,
          username: 'admin',
          realName: '管理员',
          email: 'admin@example.com',
          roleId: 1,
          roleName: '系统管理员',
          status: 1,
          createdAt: '2024-01-01 00:00:00'
        })
        ElMessage.success('登录成功')
        router.push('/dashboard')
        loading.value = false
      }, 1000)
    }
  })
}
</script>

<style scoped lang="scss">
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  padding: 20px;

  .login-card {
    width: 100%;
    max-width: 420px;

    :deep(.el-card__body) {
      padding: 40px;
    }
  }

  .login-header {
    text-align: center;
    margin-bottom: 30px;

    h1 {
      font-size: 28px;
      color: #303133;
      margin: 0 0 10px 0;
    }

    p {
      font-size: 14px;
      color: #909399;
      margin: 0;
    }
  }
}

// 响应式设计
@media (max-width: 480px) {
  .login-container {
    .login-card {
      :deep(.el-card__body) {
        padding: 30px 20px;
      }
    }

    .login-header {
      h1 {
        font-size: 24px;
      }
    }
  }
}
</style>
