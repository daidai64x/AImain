<template>
  <div class="research-paper-page">
    <div class="paper-shell" v-if="paper">
      <div class="paper-topbar">
        <el-button type="text" icon="el-icon-arrow-left" @click="$router.push('/ability/3')">返回论文展示</el-button>
        <div>
          <span v-for="keyword in paper.keywords" :key="keyword">{{ keyword }}</span>
        </div>
      </div>

      <section class="paper-detail-hero">
        <div class="paper-cover-frame" :class="{ empty: !paper.cover, clickable: paper.cover }" @click="openCoverPreview">
          <template v-if="paper.cover">
            <img :src="paper.cover" :alt="paper.title">
            <div class="cover-mask">
              <i class="el-icon-zoom-in"></i>
              <span>点击查看完整封面</span>
            </div>
          </template>
          <div v-else>
            <i class="el-icon-document-checked"></i>
            <span>科研论文</span>
          </div>
        </div>
        <div class="paper-title-card">
          <span class="paper-type">{{ paper.field }}</span>
          <h1>{{ paper.title }}</h1>
          <p>{{ paper.abstract }}</p>
          <div class="paper-meta-row">
            <span><i class="el-icon-user"></i>{{ paper.author }}</span>
            <span><i class="el-icon-school"></i>{{ paper.className }}</span>
            <span><i class="el-icon-time"></i>{{ paper.publishTime }}</span>
          </div>
        </div>
      </section>

      <main class="paper-detail-layout">
        <section class="paper-main-content">
          <div class="detail-section">
            <h2><i class="el-icon-reading"></i> 论文简介</h2>
            <p>{{ paper.abstract }}</p>
          </div>
          <div v-for="section in paper.sections" :key="section.title" class="detail-section">
            <h2><i class="el-icon-collection"></i> {{ section.title }}</h2>
            <p>{{ section.text }}</p>
          </div>
          <div class="detail-section">
            <h2><i class="el-icon-files"></i> 论文与证明材料</h2>
            <div class="paper-file-grid">
              <button v-for="file in paper.files" :key="file.url" @click="openFile(file.url)">
                <i :class="getFileIcon(file.type)"></i>
                <div>
                  <strong>{{ file.label }}</strong>
                  <span>{{ getFileTypeName(file.type) }}</span>
                </div>
                <em class="el-icon-right"></em>
              </button>
            </div>
          </div>
        </section>

        <aside class="paper-side-panel">
          <div class="side-stat">
            <strong>已发布</strong>
            <span>展示状态</span>
          </div>
          <div class="side-info">
            <h3>学习价值</h3>
            <p>该成果用于体现学生在人工智能导论课程中的高阶创新能力、科研表达能力和跨场景应用意识。</p>
          </div>
          <el-button type="primary" icon="el-icon-download" @click="openFile(primaryFile.url)" :disabled="!primaryFile">
            查看论文正文
          </el-button>
        </aside>
      </main>
    </div>

    <el-empty v-else description="未找到该论文成果">
      <el-button type="primary" @click="$router.push('/ability/3')">返回高阶创新能力</el-button>
    </el-empty>

    <el-dialog
      :visible.sync="coverPreviewVisible"
      :title="paper ? paper.title : '论文封面'"
      width="76%"
      custom-class="cover-preview-dialog"
      append-to-body>
      <div class="cover-preview-body" v-if="paper && paper.cover">
        <img :src="paper.cover" :alt="paper.title">
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { getPublishedResearchPapers } from '@/utils/researchPaperStore'

export default {
  name: 'ResearchPaperDetail',
  data() {
    return {
      coverPreviewVisible: false
    }
  },
  computed: {
    paper() {
      return getPublishedResearchPapers().find(item => item.id === this.$route.params.id)
    },
    primaryFile() {
      return this.paper?.files?.find(file => file.type === 'pdf') || this.paper?.files?.[0] || null
    }
  },
  methods: {
    openCoverPreview() {
      if (!this.paper?.cover) return
      this.coverPreviewVisible = true
    },
    openFile(url) {
      if (!url) return
      window.open(url, '_blank', 'noopener,noreferrer')
    },
    getFileIcon(type) {
      const map = {
        pdf: 'el-icon-document',
        docx: 'el-icon-document-copy',
        image: 'el-icon-picture-outline'
      }
      return map[type] || 'el-icon-files'
    },
    getFileTypeName(type) {
      const map = {
        pdf: 'PDF 文档',
        docx: 'Word 文档',
        image: '图片证明'
      }
      return map[type] || '成果附件'
    }
  }
}
</script>

<style scoped>
.research-paper-page {
  min-height: calc(100vh - 60px);
  padding: 22px;
  background: #eef2f7;
}

.paper-shell {
  max-width: 1280px;
  margin: 0 auto;
}

.paper-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 14px;
}

.paper-topbar > div {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.paper-topbar span {
  padding: 6px 10px;
  border-radius: 999px;
  background: #fff;
  color: #7c3aed;
  font-size: 12px;
  font-weight: 800;
}

.paper-detail-hero {
  display: grid;
  grid-template-columns: minmax(360px, 0.72fr) minmax(0, 1fr);
  gap: 22px;
  align-items: stretch;
}

.paper-cover-frame,
.paper-title-card,
.paper-main-content,
.paper-side-panel {
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  box-shadow: 0 14px 34px rgba(31, 45, 61, 0.08);
}

.paper-cover-frame {
  position: relative;
  height: 430px;
  overflow: hidden;
}

.paper-cover-frame.clickable {
  cursor: zoom-in;
}

.paper-cover-frame img {
  width: 100%;
  height: auto;
  min-height: 0;
  display: block;
  object-fit: unset;
  object-position: top center;
  transition: transform 0.28s ease;
}

.paper-cover-frame.clickable:hover img {
  transform: scale(1.02);
}

.cover-mask {
  position: absolute;
  left: 0;
  right: 0;
  bottom: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 46px 18px 18px;
  color: #fff;
  font-weight: 800;
  background: linear-gradient(180deg, rgba(15, 23, 42, 0), rgba(15, 23, 42, 0.62));
  opacity: 0;
  transition: opacity 0.2s ease;
}

.paper-cover-frame.clickable:hover .cover-mask {
  opacity: 1;
}

.paper-cover-frame.empty {
  display: grid;
  place-items: center;
  background:
    radial-gradient(circle at 75% 20%, rgba(249, 115, 22, 0.18), transparent 28%),
    linear-gradient(135deg, #f5f3ff, #eff6ff);
}

.paper-cover-frame.empty div {
  display: grid;
  place-items: center;
  gap: 14px;
  color: #7c3aed;
  font-size: 18px;
  font-weight: 900;
}

.paper-cover-frame.empty i {
  font-size: 82px;
}

.cover-preview-body {
  display: flex;
  align-items: flex-start;
  justify-content: center;
  max-height: calc(88vh - 96px);
  overflow: auto;
  padding: 8px;
  background: #eef2f7;
}

.cover-preview-body img {
  width: auto;
  max-width: min(900px, 100%);
  max-height: none;
  height: auto;
  object-fit: contain;
  border-radius: 8px;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.16);
}

::v-deep .cover-preview-dialog {
  position: relative;
  top: 50%;
  display: flex;
  flex-direction: column;
  max-height: 88vh;
  margin: 0 auto !important;
  transform: translateY(-50%);
}

::v-deep .cover-preview-dialog .el-dialog__header {
  flex: 0 0 auto;
}

::v-deep .cover-preview-dialog .el-dialog__body {
  flex: 1 1 auto;
  min-height: 0;
  overflow: hidden;
  padding-top: 12px;
}

.paper-title-card {
  padding: 38px;
  background:
    radial-gradient(circle at 86% 18%, rgba(255, 255, 255, 0.24), transparent 24%),
    linear-gradient(135deg, #7c3aed 0%, #f97316 100%);
  color: #fff;
}

.paper-type {
  display: inline-block;
  margin-bottom: 18px;
  padding: 8px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-weight: 900;
}

.paper-title-card h1 {
  margin: 0 0 16px;
  font-size: 34px;
  line-height: 1.35;
}

.paper-title-card p {
  margin: 0;
  color: rgba(255, 255, 255, 0.9);
  font-size: 16px;
  line-height: 1.85;
}

.paper-meta-row {
  display: flex;
  flex-wrap: wrap;
  gap: 18px;
  margin-top: 26px;
  padding-top: 22px;
  border-top: 1px solid rgba(255, 255, 255, 0.22);
}

.paper-meta-row span {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  color: rgba(255, 255, 255, 0.92);
  font-weight: 800;
}

.paper-detail-layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 320px;
  gap: 22px;
  margin-top: 22px;
}

.paper-main-content,
.paper-side-panel {
  padding: 26px;
}

.detail-section + .detail-section {
  margin-top: 26px;
  padding-top: 24px;
  border-top: 1px solid #e8eef5;
}

.detail-section h2 {
  display: flex;
  align-items: center;
  gap: 8px;
  margin: 0 0 14px;
  color: #1f2d3d;
  font-size: 22px;
}

.detail-section h2 i {
  color: #409eff;
  font-size: 18px;
}

.detail-section p {
  margin: 0;
  color: #4b5b6d;
  line-height: 1.9;
}

.paper-file-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.paper-file-grid button {
  display: grid;
  grid-template-columns: 46px minmax(0, 1fr) 18px;
  gap: 12px;
  align-items: center;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fbfdff;
  text-align: left;
  cursor: pointer;
  transition: all 0.18s ease;
}

.paper-file-grid button:hover {
  border-color: #409eff;
  transform: translateY(-2px);
  box-shadow: 0 12px 24px rgba(64, 158, 255, 0.12);
}

.paper-file-grid button > i {
  display: grid;
  place-items: center;
  width: 46px;
  height: 46px;
  border-radius: 8px;
  background: #eef6ff;
  color: #409eff;
  font-size: 22px;
}

.paper-file-grid strong {
  display: block;
  color: #1f2d3d;
}

.paper-file-grid span {
  color: #8a97a8;
  font-size: 12px;
}

.paper-file-grid em {
  color: #a8b3c2;
  font-style: normal;
}

.paper-side-panel {
  align-self: start;
  display: grid;
  gap: 18px;
}

.side-stat {
  display: grid;
  place-items: center;
  min-height: 138px;
  border-radius: 8px;
  background: #ecfdf5;
}

.side-stat strong {
  color: #059669;
  font-size: 28px;
}

.side-stat span {
  color: #64748b;
}

.side-info {
  padding: 16px;
  border: 1px solid #e8eef5;
  border-radius: 8px;
  background: #fbfdff;
}

.side-info h3 {
  margin: 0 0 10px;
}

.side-info p {
  margin: 0;
  color: #64748b;
  line-height: 1.75;
}

@media (max-width: 1000px) {
  .paper-detail-hero,
  .paper-detail-layout {
    grid-template-columns: 1fr;
  }

  .paper-file-grid {
    grid-template-columns: 1fr;
  }
}
</style>
