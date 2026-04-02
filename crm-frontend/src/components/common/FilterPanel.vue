<template>
  <div class="filter-panel" :class="{ collapsed: collapsed }">
    <div class="filter-toggle" @click="toggleCollapse">
      <el-icon>
        <ArrowUp v-if="collapsed" />
        <ArrowDown v-else />
      </el-icon>
      <span>{{ collapsed ? '展开' : '收起' }}</span>
    </div>
    <div v-show="!collapsed" class="filter-content">
      <slot></slot>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { ArrowUp, ArrowDown } from '@element-plus/icons-vue'

interface Props {
  defaultCollapsed?: boolean
}

withDefaults(defineProps<Props>(), {
  defaultCollapsed: false
})

const collapsed = ref(false)

const toggleCollapse = () => {
  collapsed.value = !collapsed.value
}
</script>

<style scoped lang="scss">
.filter-panel {
  background: #fff;
  padding: 15px 20px;
  border-radius: 4px;
  margin-bottom: 20px;

  .filter-toggle {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
    cursor: pointer;
    color: #409eff;
    font-size: 14px;
    margin-bottom: 15px;

    &:hover {
      opacity: 0.8;
    }
  }

  .filter-content {
    animation: slideDown 0.3s ease-in-out;
  }
}

@keyframes slideDown {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>
