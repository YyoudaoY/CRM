<template>
  <el-container class="auth-layout">
    <el-main>
      <router-view />
    </el-main>
  </el-container>
</template>

<script setup lang="ts">
// 认证布局（登录页等）
</script>

<style scoped lang="scss">
.auth-layout {
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;

  .el-main {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
  }
}
</style>
