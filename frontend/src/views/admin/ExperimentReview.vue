<template>
  <div class="experiment-review">
    <div class="page-head">
      <div>
        <h2>实践作业审核</h2>
        <p>审核学生提交的实践作业（含实践应用能力和算法建模能力），并将成绩同步到能力评测。</p>
      </div>
      <el-button icon="el-icon-refresh" @click="loadSubmissions">刷新</el-button>
    </div>

    <el-card shadow="never" class="filter-card">
      <el-form :inline="true" :model="filters">
        <el-form-item label="能力分类">
          <el-select v-model="filters.category" clearable placeholder="全部分类" style="width: 160px" @change="handleCategoryChange">
            <el-option label="全部" value="" />
            <el-option label="实践应用能力" value="practical" />
            <el-option label="算法建模能力" value="algorithm_modeling" />
          </el-select>
        </el-form-item>
        <el-form-item label="实验">
          <el-select v-model="filters.assignmentId" clearable placeholder="全部实验" style="width: 220px" @change="handleFilterChange">
            <el-option label="全部" :value="null" />
            <el-option
              v-for="item in filteredAssignments"
              :key="item.id"
              :label="`实验${item.experimentNo} ${item.title}`"
              :value="item.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="filters.status" clearable placeholder="全部状态" style="width: 140px" @change="handleFilterChange">
            <el-option label="全部" value="" />
            <el-option label="待审核" value="pending" />
            <el-option label="已评分" value="graded" />
            <el-option label="已打回" value="rejected" />
          </el-select>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card shadow="never">
      <el-table v-loading="loading" :data="submissions" border>
        <el-table-column label="实验" width="240">
          <template slot-scope="{ row }">
            <el-tag size="mini" :type="row.category === 'algorithm_modeling' ? 'warning' : 'info'" style="margin-bottom: 4px">
              {{ row.category === 'algorithm_modeling' ? '算法建模' : '实践应用' }}
            </el-tag>
            <div><strong>实验{{ row.experimentNo }}</strong></div>
            <div class="muted">{{ row.assignmentTitle }}</div>
          </template>
        </el-table-column>
        <el-table-column label="学生" width="150">
          <template slot-scope="{ row }">
            <div>{{ row.studentName || '-' }}</div>
            <div class="muted">{{ row.className || '未填写班级' }}</div>
          </template>
        </el-table-column>
        <el-table-column label="文件" min-width="220">
          <template slot-scope="{ row }">
            <el-link type="primary" :href="fileUrl(row.filePath)" target="_blank">{{ row.fileName }}</el-link>
            <div class="muted">{{ row.fileType }} · {{ formatFileSize(row.fileSize) }}</div>
          </template>
        </el-table-column>
        <el-table-column label="状态" width="100">
          <template slot-scope="{ row }">
            <el-tag size="small" :type="statusTag(row.status)">{{ statusText(row.status) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="分数" width="90">
          <template slot-scope="{ row }">
            <span v-if="row.status === 'graded'">{{ row.score }}</span>
            <span v-else class="muted">-</span>
          </template>
        </el-table-column>
        <el-table-column label="审核意见" min-width="180">
          <template slot-scope="{ row }">{{ row.reviewComment || '暂无' }}</template>
        </el-table-column>
        <el-table-column label="更新时间" width="160">
          <template slot-scope="{ row }">{{ formatTime(row.updateTime || row.createTime) }}</template>
        </el-table-column>
        <el-table-column label="操作" width="250" fixed="right">
          <template slot-scope="{ row }">
            <el-button size="mini" type="success" @click="openGradeDialog(row)">评分</el-button>
            <el-button size="mini" type="warning" @click="openRejectDialog(row)">打回</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pager">
        <el-pagination
          background
          layout="total, prev, pager, next, sizes"
          :total="pagination.total"
          :current-page.sync="pagination.page"
          :page-size.sync="pagination.size"
          :page-sizes="[10, 20, 50]"
          @current-change="loadSubmissions"
          @size-change="handleSizeChange"
        />
      </div>
    </el-card>

    <el-dialog title="作业评分" :visible.sync="gradeDialogVisible" width="460px">
      <el-form :model="gradeForm" label-width="80px">
        <el-form-item label="实验">
          <span>{{ currentRow ? currentRow.assignmentTitle : '' }}</span>
        </el-form-item>
        <el-form-item label="分数">
          <el-input-number v-model="gradeForm.score" :min="0" :max="100" :precision="1" controls-position="right" />
        </el-form-item>
        <el-form-item label="意见">
          <el-input v-model="gradeForm.comment" type="textarea" :rows="4" placeholder="请输入审核意见，可选" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="gradeDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="submitting" @click="submitGrade">确认评分</el-button>
      </span>
    </el-dialog>

    <el-dialog title="打回作业" :visible.sync="rejectDialogVisible" width="460px">
      <el-form :model="rejectForm" label-width="80px">
        <el-form-item label="原因">
          <el-input v-model="rejectForm.comment" type="textarea" :rows="4" placeholder="请填写打回原因，学生会看到该意见" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="rejectDialogVisible = false">取消</el-button>
        <el-button type="warning" :loading="submitting" @click="submitReject">确认打回</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'

export default {
  name: 'ExperimentReview',
  data() {
    return {
      loading: false,
      submitting: false,
      assignments: [],
      submissions: [],
      filters: {
        category: '',
        assignmentId: null,
        status: ''
      },
      pagination: {
        page: 1,
        size: 10,
        total: 0
      },
      currentRow: null,
      gradeDialogVisible: false,
      rejectDialogVisible: false,
      gradeForm: {
        score: 85,
        comment: ''
      },
      rejectForm: {
        comment: ''
      }
    }
  },
  created() {
    this.loadAssignments()
    this.loadSubmissions()
  },
  computed: {
    filteredAssignments() {
      if (!this.filters.category) return this.assignments
      return this.assignments.filter(a => a.category === this.filters.category)
    }
  },
  methods: {
    async loadAssignments() {
      try {
        const res = await api.experimentAdmin.getAssignments()
        if (res.code === 200) {
          this.assignments = res.data || []
        }
      } catch (error) {
        this.$message.error('Load assignments failed')
      }
    },
    async loadSubmissions() {
      this.loading = true
      try {
        const params = {
          page: this.pagination.page,
          size: this.pagination.size
        }
        if (this.filters.status) params.status = this.filters.status
        if (this.filters.assignmentId) params.assignmentId = this.filters.assignmentId
        if (this.filters.category) params.category = this.filters.category
        const res = await api.experimentAdmin.getSubmissions(params)
        if (res.code === 200) {
          this.submissions = res.data.records || []
          this.pagination.total = res.data.total || 0
        } else {
          this.$message.error(res.message || 'Load submissions failed')
        }
      } catch (error) {
        this.$message.error('Load submissions failed')
      } finally {
        this.loading = false
      }
    },
    handleFilterChange() {
      this.pagination.page = 1
      this.loadSubmissions()
    },
    handleCategoryChange() {
      this.filters.assignmentId = null
      this.pagination.page = 1
      this.loadSubmissions()
    },
    handleSizeChange() {
      this.pagination.page = 1
      this.loadSubmissions()
    },
    openGradeDialog(row) {
      this.currentRow = row
      this.gradeForm.score = row.score !== null && row.score !== undefined ? Number(row.score) : 85
      this.gradeForm.comment = row.reviewComment || ''
      this.gradeDialogVisible = true
    },
    openRejectDialog(row) {
      this.currentRow = row
      this.rejectForm.comment = row.reviewComment || ''
      this.rejectDialogVisible = true
    },
    async submitGrade() {
      if (!this.currentRow) return
      this.submitting = true
      try {
        const res = await api.experimentAdmin.grade(this.currentRow.id, this.gradeForm.score, this.gradeForm.comment)
        if (res.code === 200) {
          this.$message.success('Grade saved')
          this.gradeDialogVisible = false
          await this.loadSubmissions()
        } else {
          this.$message.error(res.message || 'Grade failed')
        }
      } catch (error) {
        this.$message.error(this.getRequestErrorMessage(error, 'Grade failed'))
      } finally {
        this.submitting = false
      }
    },
    async submitReject() {
      if (!this.currentRow) return
      this.submitting = true
      try {
        const res = await api.experimentAdmin.reject(this.currentRow.id, this.rejectForm.comment)
        if (res.code === 200) {
          this.$message.success('Submission returned')
          this.rejectDialogVisible = false
          await this.loadSubmissions()
        } else {
          this.$message.error(res.message || 'Reject failed')
        }
      } catch (error) {
        this.$message.error(this.getRequestErrorMessage(error, 'Reject failed'))
      } finally {
        this.submitting = false
      }
    },
    async handleDelete(row) {
      try {
        await this.$confirm('删除后会同步删除学生已提交的实验文件，并重算实践应用能力成绩。是否继续？', '提示', {
          type: 'warning'
        })
      } catch (error) {
        return
      }

      this.submitting = true
      try {
        const res = await api.experimentAdmin.deleteSubmission(row.id)
        if (res.code === 200) {
          this.$message.success('删除成功')
          await this.loadSubmissions()
        } else {
          this.$message.error(res.message || '删除失败')
        }
      } catch (error) {
        this.$message.error(this.getRequestErrorMessage(error, '删除失败'))
      } finally {
        this.submitting = false
      }
    },
    getRequestErrorMessage(error, fallback) {
      return error && error.response && error.response.data && error.response.data.message
        ? error.response.data.message
        : fallback
    },
    statusText(status) {
      const map = {
        pending: '待审核',
        graded: '已评分',
        rejected: '已打回'
      }
      return map[status] || status
    },
    statusTag(status) {
      const map = {
        pending: 'warning',
        graded: 'success',
        rejected: 'danger'
      }
      return map[status] || 'info'
    },
    fileUrl(path) {
      if (!path) return ''
      if (/^https?:\/\//.test(path)) return path
      return `/api${path}`
    },
    formatTime(value) {
      if (!value) return '-'
      return String(value).replace('T', ' ').slice(0, 19)
    },
    formatFileSize(size) {
      if (!size) return '0 KB'
      if (size < 1024 * 1024) return `${(size / 1024).toFixed(1)} KB`
      return `${(size / 1024 / 1024).toFixed(1)} MB`
    }
  }
}
</script>

<style scoped>
.experiment-review {
  padding: 20px;
}

.page-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 18px;
}

.page-head h2 {
  margin: 0 0 8px;
}

.page-head p {
  margin: 0;
  color: #667085;
}

.filter-card {
  margin-bottom: 16px;
}

.muted {
  color: #909399;
  font-size: 13px;
  line-height: 1.6;
}

.pager {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}
</style>
