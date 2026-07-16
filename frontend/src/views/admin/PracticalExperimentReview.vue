<template>
  <div class="experiment-review">
    <div class="page-head">
      <div>
        <h2>瀹為獙浣滀笟瀹℃牳</h2>
        <p>瀹℃牳瀹炶返搴旂敤鑳藉姏妯″潡涓殑闆ㄨ鍫傚疄鎿嶄綔涓氾紝骞跺皢鎴愮哗鍚屾鍒拌兘鍔涜瘎娴嬨€?/p>
      </div>
      <el-button icon="el-icon-refresh" @click="loadSubmissions">鍒锋柊</el-button>
    </div>

    <el-card shadow="never" class="filter-card">
      <el-form :inline="true" :model="filters">
        <el-form-item label="瀹為獙">
          <el-select v-model="filters.assignmentId" clearable placeholder="鍏ㄩ儻瀹為獙" style="width: 220px" @change="handleFilterChange">
            <el-option label="鍏ㄩ儻" :value="null" />
            <el-option
              v-for="item in assignments"
              :key="item.id"
              :label="`瀹為獙${item.experimentNo} ${item.title}`"
              :value="item.id"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="鐘舵€?>
          <el-select v-model="filters.status" clearable placeholder="鍏ㄩ儻鐘舵€?" style="width: 140px" @change="handleFilterChange">
            <el-option label="鍏ㄩ儻" value="" />
            <el-option label="寰呭鏍? value="pending" />
            <el-option label="宸茶瘎鍒? value="graded" />
            <el-option label="宸叉墦鍥? value="rejected" />
          </el-select>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card shadow="never">
      <el-table v-loading="loading" :data="submissions" border>
        <el-table-column label="瀹為獙" width="210">
          <template slot-scope="{ row }">
            <strong>瀹為獙{{ row.experimentNo }}</strong>
            <div class="muted">{{ row.assignmentTitle }}</div>
          </template>
        </el-table-column>
        <el-table-column label="瀛︾敓" width="150">
          <template slot-scope="{ row }">
            <div>{{ row.studentName || '-' }}</div>
            <div class="muted">{{ row.className || '鏈～鍐欑彮绾? }}</div>
          </template>
        </el-table-column>
        <el-table-column label="鏂囦欢" min-width="220">
          <template slot-scope="{ row }">
            <el-link type="primary" :href="fileUrl(row.filePath)" target="_blank">{{ row.fileName }}</el-link>
            <div class="muted">{{ row.fileType }} 路 {{ formatFileSize(row.fileSize) }}</div>
          </template>
        </el-table-column>
        <el-table-column label="鐘舵€? width="100">
          <template slot-scope="{ row }">
            <el-tag size="small" :type="statusTag(row.status)">{{ statusText(row.status) }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="鍒嗘暟" width="90">
          <template slot-scope="{ row }">
            <span v-if="row.status === 'graded'">{{ row.score }}</span>
            <span v-else class="muted">-</span>
          </template>
        </el-table-column>
        <el-table-column label="瀹℃牳鎰忚" min-width="180">
          <template slot-scope="{ row }">{{ row.reviewComment || '鏆傛棤' }}</template>
        </el-table-column>
        <el-table-column label="鏇存柊鏃堕棿" width="160">
          <template slot-scope="{ row }">{{ formatTime(row.updateTime || row.createTime) }}</template>
        </el-table-column>
        <el-table-column label="鎿嶄綔" width="250" fixed="right">
          <template slot-scope="{ row }">
            <el-button size="mini" type="success" @click="openGradeDialog(row)">璇勫垎</el-button>
            <el-button size="mini" type="warning" @click="openRejectDialog(row)">鎵撳洖</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(row)">鍒犻櫎</el-button>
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

    <el-dialog title="浣滀笟璇勫垎" :visible.sync="gradeDialogVisible" width="460px">
      <el-form :model="gradeForm" label-width="80px">
        <el-form-item label="瀹為獙">
          <span>{{ currentRow ? currentRow.assignmentTitle : '' }}</span>
        </el-form-item>
        <el-form-item label="鍒嗘暟">
          <el-input-number v-model="gradeForm.score" :min="0" :max="100" :precision="1" controls-position="right" />
        </el-form-item>
        <el-form-item label="鎰忚">
          <el-input v-model="gradeForm.comment" type="textarea" :rows="4" placeholder="璇疯緭鍏ュ鏍告剰瑙侊紝鍙€? />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="gradeDialogVisible = false">鍙栨秷</el-button>
        <el-button type="primary" :loading="submitting" @click="submitGrade">纭璇勫垎</el-button>
      </span>
    </el-dialog>

    <el-dialog title="鎵撳洖浣滀笟" :visible.sync="rejectDialogVisible" width="460px">
      <el-form :model="rejectForm" label-width="80px">
        <el-form-item label="鍘熷洜">
          <el-input v-model="rejectForm.comment" type="textarea" :rows="4" placeholder="璇峰～鍐欐墦鍥炲師鍥狅紝瀛︾敓浼氱湅鍒拌鎰忚" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="rejectDialogVisible = false">鍙栨秷</el-button>
        <el-button type="warning" :loading="submitting" @click="submitReject">纭鎵撳洖</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'

export default {
  name: 'PracticalExperimentReview',
  data() {
    return {
      loading: false,
      submitting: false,
      assignments: [],
      submissions: [],
      filters: {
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
        await this.$confirm('鍒犻櫎鍚庝細鍚屾鍒犻櫎瀛︾敓宸叉彁浜ょ殑瀹為獙鏂囦欢锛屽苟閲嶇畻瀹炶返搴旂敤鑳藉姏鎴愮哗銆傛槸鍚︾户缁紵', '鎻愮ず', {
          type: 'warning'
        })
      } catch (error) {
        return
      }

      this.submitting = true
      try {
        const res = await api.experimentAdmin.deleteSubmission(row.id)
        if (res.code === 200) {
          this.$message.success('鍒犻櫎鎴愬姛')
          await this.loadSubmissions()
        } else {
          this.$message.error(res.message || '鍒犻櫎澶辫触')
        }
      } catch (error) {
        this.$message.error(this.getRequestErrorMessage(error, '鍒犻櫎澶辫触'))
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
        pending: '寰呭鏍?,
        graded: '宸茶瘎鍒?,
        rejected: '宸叉墦鍥?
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

