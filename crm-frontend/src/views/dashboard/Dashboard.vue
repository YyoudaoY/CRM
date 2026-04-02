<template>
  <div class="dashboard">
    <div class="stats-cards">
      <el-row :gutter="20">
        <el-col v-for="stat in stats" :key="stat.key" :xs="24" :sm="12" :md="6">
          <el-card class="stat-card">
            <div class="stat-content">
              <div class="stat-icon" :style="{ backgroundColor: stat.color }">
                <el-icon :size="32">
                  <component :is="stat.icon" />
                </el-icon>
              </div>
              <div class="stat-info">
                <div class="stat-value">{{ stat.value }}</div>
                <div class="stat-label">{{ stat.label }}</div>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <el-row :gutter="20" class="charts-row">
      <el-col :xs="24" :md="16">
        <el-card class="chart-card">
          <template #header>
            <span>销售趋势</span>
          </template>
          <div class="chart-placeholder">图表区域</div>
        </el-card>
      </el-col>
      <el-col :xs="24" :md="8">
        <el-card class="chart-card">
          <template #header>
            <span>客户分布</span>
          </template>
          <div class="chart-placeholder">图表区域</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20">
      <el-col :xs="24" :md="12">
        <el-card>
          <template #header>
            <span>待处理线索</span>
          </template>
          <el-table :data="leads" style="width: 100%">
            <el-table-column prop="name" label="线索名称" />
            <el-table-column prop="company" label="公司名称" />
            <el-table-column prop="stage" label="阶段">
              <template #default="{ row }">
                <el-tag size="small">{{ row.stage }}</el-tag>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
      <el-col :xs="24" :md="12">
        <el-card>
          <template #header>
            <span>跟进计划</span>
          </template>
          <el-timeline>
            <el-timeline-item
              v-for="item in followUpItems"
              :key="item.id"
              :timestamp="item.date"
              :type="item.type"
            >
              <div class="follow-up-item">
                <div class="item-title">{{ item.title }}</div>
                <div class="item-desc">{{ item.desc }}</div>
              </div>
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { User, Shop, Document, TrendCharts } from '@element-plus/icons-vue'

const stats = ref([
  { key: 'customers', label: '客户总数', value: '1,234', icon: User, color: '#67C23A' },
  { key: 'leads', label: '线索数量', value: '567', icon: Shop, color: '#409EFF' },
  { key: 'contracts', label: '合同金额', value: '¥89万', icon: Document, color: '#E6A23C' },
  { key: 'opportunities', label: '商机数量', value: '89', icon: TrendCharts, color: '#F56C6C' }
])

const leads = ref([
  { name: '张三线索', company: '示例公司A', stage: '初步接触' },
  { name: '李四线索', company: '示例公司B', stage: '需求确认' },
  { name: '王五线索', company: '示例公司C', stage: '方案报价' },
  { name: '赵六线索', company: '示例公司D', stage: '谈判中' }
])

const followUpItems = ref([
  { id: 1, title: '回访客户张三', desc: '了解产品使用情况', date: '2024-01-15 10:00', type: 'primary' },
  { id: 2, title: '跟进李四商机', desc: '提交最新报价方案', date: '2024-01-15 14:00', type: 'success' },
  { id: 3, title: '签署合同', desc: '与王五签署年度服务合同', date: '2024-01-16 09:30', type: 'warning' },
  { id: 4, title: '产品演示', desc: '为赵六团队进行产品演示', date: '2024-01-17 15:00', type: '' }
])
</script>

<style scoped lang="scss">
.dashboard {
  .stats-cards {
    margin-bottom: 20px;

    .stat-card {
      :deep(.el-card__body) {
        padding: 20px;
      }

      .stat-content {
        display: flex;
        align-items: center;
        gap: 15px;

        .stat-icon {
          width: 60px;
          height: 60px;
          border-radius: 8px;
          display: flex;
          align-items: center;
          justify-content: center;
          color: #fff;
          flex-shrink: 0;
        }

        .stat-info {
          flex: 1;

          .stat-value {
            font-size: 24px;
            font-weight: bold;
            color: #303133;
            margin-bottom: 5px;
          }

          .stat-label {
            font-size: 14px;
            color: #909399;
          }
        }
      }
    }
  }

  .charts-row {
    margin-bottom: 20px;

    .chart-card {
      height: 350px;

      .chart-placeholder {
        height: 250px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #f5f7fa;
        border-radius: 4px;
        color: #909399;
      }
    }
  }

  .follow-up-item {
    .item-title {
      font-weight: 500;
      margin-bottom: 5px;
    }

    .item-desc {
      color: #909399;
      font-size: 13px;
    }
  }
}

// 响应式设计
@media (max-width: 768px) {
  .dashboard {
    .stats-cards {
      .stat-content {
        flex-direction: column;
        text-align: center;
      }
    }

    .charts-row {
      .chart-card {
        height: auto;
        margin-bottom: 20px;

        .chart-placeholder {
          height: 200px;
        }
      }
    }
  }
}
</style>
