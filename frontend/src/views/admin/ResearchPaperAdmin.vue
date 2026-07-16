<template>
  <div class="paper-admin-page">
    <section class="admin-hero">
      <div>
        <span class="eyebrow">Research Paper Review</span>
        <h2>论文审核管理</h2>
        <p>管理高阶创新能力中的学生论文投稿，审核通过后才会进入前台论文成果展示。</p>
      </div>
      <div class="hero-actions">
        <el-button icon="el-icon-refresh" @click="loadData">刷新</el-button>
        <el-button type="primary" icon="el-icon-view" @click="$router.push('/ability/3')">查看前台</el-button>
      </div>
    </section>

    <section class="stat-grid">
      <div class="stat-card pending">
        <span>待审核</span>
        <strong>{{ stats.pending }}</strong>
      </div>
      <div class="stat-card approved">
        <span>学生已通过</span>
        <strong>{{ stats.approved }}</strong>
      </div>
      <div class="stat-card rejected">
        <span>已驳回</span>
        <strong>{{ stats.rejected }}</strong>
      </div>
      <div class="stat-card published">
        <span>前台展示总数</span>
        <strong>{{ stats.published }}</strong>
      </div>
    </section>

    <el-card class="review-card" shadow="never">
      <div slot="header" class="review-card-head">
        <div>
          <h3>审核队列</h3>
          <p>学生提交的高质量论文会先进入待审核，管理员通过后公开展示。</p>
        </div>
      </div>

      <el-tabs v-model="activeTab" class="review-tabs">
        <el-tab-pane :label="`待审核 ${pendingPapers.length}`" name="pending">
          <el-table :data="pendingPapers" stripe empty-text="暂无待审核论文">
            <el-table-column label="论文信息" min-width="320">
              <template slot-scope="{ row }">
                <div class="paper-cell">
                  <div class="paper-icon pending"><i class="el-icon-document"></i></div>
                  <div>
                    <strong>{{ row.title }}</strong>
                    <span>{{ row.author }} / {{ row.className }}</span>
                  </div>
                </div>
              </template>
            </el-table-column>
            <el-table-column prop="field" label="方向" width="150" />
            <el-table-column prop="fileName" label="附件" min-width="180" />
            <el-table-column prop="submitTime" label="提交时间" width="170" />
            <el-table-column label="操作" width="260" fixed="right">
              <template slot-scope="{ row }">
                <el-button size="mini" @click="openPreview(row)">查看</el-button>
                <el-button size="mini" type="success" @click="approve(row)">通过</el-button>
                <el-button size="mini" type="danger" plain @click="openReject(row)">驳回</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>

        <el-tab-pane :label="`已通过 ${approvedPapers.length}`" name="approved">
          <el-table :data="approvedPapers" stripe empty-text="暂无已通过论文">
            <el-table-column label="论文信息" min-width="340">
              <template slot-scope="{ row }">
                <div class="paper-cell">
                  <div class="paper-icon approved"><i class="el-icon-finished"></i></div>
                  <div>
                    <strong>{{ row.title }}</strong>
                    <span>{{ row.author }} / {{ row.className }}</span>
                  </div>
                </div>
              </template>
            </el-table-column>
            <el-table-column prop="field" label="方向" width="150" />
            <el-table-column prop="publishTime" label="发布时间" width="170" />
            <el-table-column label="来源" width="120">
              <template slot-scope="{ row }">
                <el-tag size="mini" :type="row.source === 'built-in' ? 'info' : 'success'">
                  {{ row.source === 'built-in' ? '系统展示' : '学生投稿' }}
                </el-tag>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="210" fixed="right">
              <template slot-scope="{ row }">
                <el-button size="mini" @click="openPreview(row)">查看</el-button>
                <el-button size="mini" type="primary" plain @click="openFront(row)" :disabled="row.source !== 'built-in' && !isPublished(row)">前台页</el-button>
                <el-button v-if="row.source !== 'built-in'" size="mini" type="danger" plain @click="remove(row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>

        <el-tab-pane :label="`已驳回 ${rejectedPapers.length}`" name="rejected">
          <el-table :data="rejectedPapers" stripe empty-text="暂无已驳回论文">
            <el-table-column label="论文信息" min-width="320">
              <template slot-scope="{ row }">
                <div class="paper-cell">
                  <div class="paper-icon rejected"><i class="el-icon-warning-outline"></i></div>
                  <div>
                    <strong>{{ row.title }}</strong>
                    <span>{{ row.author }} / {{ row.className }}</span>
                  </div>
                </div>
              </template>
            </el-table-column>
            <el-table-column prop="field" label="方向" width="150" />
            <el-table-column prop="rejectReason" label="驳回原因" min-width="220" />
            <el-table-column prop="reviewTime" label="处理时间" width="170" />
            <el-table-column label="操作" width="210" fixed="right">
              <template slot-scope="{ row }">
                <el-button size="mini" @click="openPreview(row)">查看</el-button>
                <el-button size="mini" type="success" @click="approve(row)">重新通过</el-button>
                <el-button size="mini" type="danger" plain @click="remove(row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>
      </el-tabs>
    </el-card>

    <el-drawer
      :visible.sync="previewVisible"
      :title="selectedPaper ? selectedPaper.title : '论文详情'"
      size="42%"
      custom-class="paper-preview-drawer"
      append-to-body>
      <div v-if="selectedPaper" class="preview-body">
        <div class="preview-cover" :class="{ empty: !selectedPaper.cover }">
          <img v-if="selectedPaper.cover" :src="selectedPaper.cover" :alt="selectedPaper.title">
          <i v-else class="el-icon-document-checked"></i>
        </div>
        <div class="preview-title">
          <el-tag :type="getStatusType(selectedPaper)" size="small">{{ selectedPaper.status }}</el-tag>
          <h3>{{ selectedPaper.title }}</h3>
          <p>{{ selectedPaper.abstract || selectedPaper.description }}</p>
        </div>
        <el-descriptions :column="1" border size="small">
          <el-descriptions-item label="作者">{{ selectedPaper.author }}</el-descriptions-item>
          <el-descriptions-item label="班级">{{ selectedPaper.className }}</el-descriptions-item>
          <el-descriptions-item label="研究方向">{{ selectedPaper.field }}</el-descriptions-item>
          <el-descriptions-item label="附件">{{ selectedPaper.fileName || getFirstFileName(selectedPaper) }}</el-descriptions-item>
          <el-descriptions-item label="提交时间">{{ selectedPaper.submitTime || '-' }}</el-descriptions-item>
          <el-descriptions-item label="审核时间">{{ selectedPaper.reviewTime || '-' }}</el-descriptions-item>
          <el-descriptions-item v-if="selectedPaper.rejectReason" label="驳回原因">{{ selectedPaper.rejectReason }}</el-descriptions-item>
        </el-descriptions>
        <div class="drawer-actions" v-if="selectedPaper.source !== 'built-in'">
          <el-button type="success" icon="el-icon-check" @click="approve(selectedPaper)">审核通过</el-button>
          <el-button type="danger" plain icon="el-icon-close" @click="openReject(selectedPaper)">驳回</el-button>
        </div>
      </div>
    </el-drawer>

    <el-dialog title="驳回论文" :visible.sync="rejectVisible" width="460px" append-to-body>
      <el-form label-position="top">
        <el-form-item label="驳回原因">
          <el-input v-model="rejectReason" type="textarea" :rows="4" placeholder="请说明需要学生修改或补充的内容" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="rejectVisible = false">取消</el-button>
        <el-button type="danger" @click="reject">确认驳回</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import researchPapers from '@/data/researchPapers'
import {
  approvePaperSubmission,
  deletePaperSubmission,
  getPaperReviewStats,
  getPaperSubmissions,
  rejectPaperSubmission
} from '@/utils/researchPaperStore'

export default {
  name: 'ResearchPaperAdmin',
  data() {
    return {
      activeTab: 'pending',
      submissions: [],
      stats: {
        pending: 0,
        approved: 0,
        rejected: 0,
        published: 0
      },
      previewVisible: false,
      selectedPaper: null,
      rejectVisible: false,
      rejectTarget: null,
      rejectReason: ''
    }
  },
  computed: {
    pendingPapers() {
      return this.submissions.filter(item => item.reviewStatus === 'pending')
    },
    approvedPapers() {
      return [
        ...researchPapers.map(item => ({ ...item, source: 'built-in' })),
        ...this.submissions.filter(item => item.reviewStatus === 'approved')
      ]
    },
    rejectedPapers() {
      return this.submissions.filter(item => item.reviewStatus === 'rejected')
    }
  },
  created() {
    this.loadData()
  },
  methods: {
    loadData() {
      this.submissions = getPaperSubmissions()
      this.stats = getPaperReviewStats()
    },
    openPreview(row) {
      this.selectedPaper = row
      this.previewVisible = true
    },
    openFront(row) {
      this.$router.push(`/research-paper/${row.id}`)
    },
    isPublished(row) {
      return row.reviewStatus === 'approved' || row.source === 'built-in'
    },
    approve(row) {
      if (row.source === 'built-in') return
      this.$confirm(`确认通过《${row.title}》并公开展示吗？`, '审核通过', {
        type: 'success',
        confirmButtonText: '通过',
        cancelButtonText: '取消'
      }).then(() => {
        approvePaperSubmission(row.id)
        this.$message.success('已通过审核，论文已进入前台展示')
        this.previewVisible = false
        this.loadData()
      }).catch(() => {})
    },
    openReject(row) {
      if (row.source === 'built-in') return
      this.rejectTarget = row
      this.rejectReason = row.rejectReason || ''
      this.rejectVisible = true
    },
    reject() {
      if (!this.rejectTarget) return
      rejectPaperSubmission(this.rejectTarget.id, this.rejectReason)
      this.$message.success('已驳回论文')
      this.rejectVisible = false
      this.previewVisible = false
      this.loadData()
    },
    remove(row) {
      if (row.source === 'built-in') return
      this.$confirm(`确认删除《${row.title}》的审核记录吗？`, '删除记录', {
        type: 'warning',
        confirmButtonText: '删除',
        cancelButtonText: '取消'
      }).then(() => {
        deletePaperSubmission(row.id)
        this.$message.success('已删除')
        this.previewVisible = false
        this.loadData()
      }).catch(() => {})
    },
    getStatusType(row) {
      const map = {
        pending: 'warning',
        approved: 'success',
        published: 'success',
        rejected: 'danger'
      }
      return map[row.reviewStatus] || map[row.statusType] || 'info'
    },
    getFirstFileName(row) {
      return row.files?.[0]?.label || '-'
    }
  }
}
</script>

<style scoped>
.paper-admin-page {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.admin-hero {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 26px 28px;
  border-radius: 8px;
  color: #fff;
  background: linear-gradient(120deg, #7c3aed, #d45b8a 58%, #f97316);
  box-shadow: 0 18px 34px rgba(124, 58, 237, 0.18);
}

.eyebrow {
  display: inline-block;
  margin-bottom: 8px;
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 2px;
  text-transform: uppercase;
  opacity: 0.82;
}

.admin-hero h2 {
  margin: 0;
  font-size: 30px;
}

.admin-hero p {
  margin: 10px 0 0;
  max-width: 680px;
  line-height: 1.7;
  opacity: 0.9;
}

.hero-actions {
  display: flex;
  gap: 10px;
}

.stat-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 14px;
}

.stat-card {
  padding: 20px;
  border-radius: 8px;
  border: 1px solid #e5edf5;
  background: #fff;
}

.stat-card span {
  display: block;
  color: #718096;
  font-weight: 700;
}

.stat-card strong {
  display: block;
  margin-top: 8px;
  color: #14213d;
  font-size: 34px;
}

.stat-card.pending { border-top: 4px solid #f59e0b; }
.stat-card.approved { border-top: 4px solid #22c55e; }
.stat-card.rejected { border-top: 4px solid #ef4444; }
.stat-card.published { border-top: 4px solid #409eff; }

.review-card {
  border-radius: 8px;
  border: 1px solid #e5edf5;
}

.review-card-head h3 {
  margin: 0;
  color: #14213d;
  font-size: 20px;
}

.review-card-head p {
  margin: 6px 0 0;
  color: #718096;
}

.paper-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.paper-cell strong,
.paper-cell span {
  display: block;
}

.paper-cell strong {
  color: #14213d;
  font-weight: 900;
}

.paper-cell span {
  margin-top: 5px;
  color: #718096;
  font-size: 13px;
}

.paper-icon {
  width: 42px;
  height: 42px;
  display: grid;
  place-items: center;
  border-radius: 8px;
  font-size: 20px;
}

.paper-icon.pending {
  color: #d97706;
  background: #fff7ed;
}

.paper-icon.approved {
  color: #16a34a;
  background: #f0fdf4;
}

.paper-icon.rejected {
  color: #dc2626;
  background: #fef2f2;
}

.preview-body {
  padding: 0 22px 28px;
}

.preview-cover {
  height: 220px;
  display: grid;
  place-items: center;
  overflow: hidden;
  border-radius: 8px;
  background: #eef2f7;
}

.preview-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: top center;
}

.preview-cover.empty i {
  color: #a0aec0;
  font-size: 54px;
}

.preview-title {
  margin: 18px 0;
}

.preview-title h3 {
  margin: 10px 0;
  color: #14213d;
  font-size: 24px;
  line-height: 1.35;
}

.preview-title p {
  margin: 0;
  color: #4a5568;
  line-height: 1.8;
}

.drawer-actions {
  display: flex;
  gap: 10px;
  margin-top: 22px;
}

@media (max-width: 1100px) {
  .admin-hero,
  .hero-actions {
    align-items: flex-start;
    flex-direction: column;
  }

  .stat-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}
</style>
