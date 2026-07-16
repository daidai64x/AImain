<template>
  <div class="showcase-detail-page">
    <!-- 返回按钮 -->
    <div class="back-bar">
      <div class="back-btn" @click="goBack">
        <i class="el-icon-arrow-left"></i>
        <span>返回作品列表</span>
      </div>
    </div>

    <div class="detail-container" v-if="work">
      <!-- 左侧：内容展示区 -->
      <div class="video-section">
        <div class="video-wrapper">
          <!-- 视频作品 -->
          <video 
            ref="videoPlayer"
            :src="work.cover" 
            controls
            preload="metadata"
            poster=""
            @play="onPlay"
            @pause="onPause"
            v-if="work.isVideo"
          >
            您的浏览器不支持视频播放
          </video>
          
          <!-- 图片作品 -->
          <img 
            :src="work.cover" 
            :alt="work.title"
            v-else-if="work.categoryName === '图片海报'"
            class="detail-image"
            @click="previewImage"
            style="cursor: zoom-in"
          >
          
          <!-- 文档作品（PPT、Word等） -->
          <div v-else class="document-preview">
            <img :src="work.cover" class="document-bg-image" :alt="work.title">
            <div class="document-overlay">
              <div class="document-icon">
                <i :class="getDocumentIcon(work.categoryName)"></i>
              </div>
              <h3 class="document-title">{{ work.title }}</h3>
              <p class="document-type">{{ work.categoryName }}</p>
              <div class="document-actions">
                <el-button type="primary" size="large" @click="downloadWork" v-if="work.categoryName !== '仿真演示'">
                  <i class="el-icon-download"></i> 下载文件
                </el-button>
                <el-button :type="work.categoryName === '仿真演示' ? 'primary' : ''" size="large" @click="openFileInNewTab" v-if="canPreviewInBrowser">
                  <i class="el-icon-view"></i> {{ work.categoryName === '仿真演示' ? '在线演示' : '在线预览' }}
                </el-button>
              </div>
              <p class="document-tip">
                <i class="el-icon-info"></i>
                {{ getPreviewTip(work.categoryName) }}
              </p>
            </div>
          </div>
        </div>
        
        <!-- 视频信息 -->
        <div class="video-info">
          <div class="info-header">
            <el-tag size="medium" effect="dark" type="primary">{{ work.categoryName }}</el-tag>
            <h1 class="video-title">{{ work.title }}</h1>
          </div>
          
          <div class="info-meta">
            <span class="meta-item">
              <i class="el-icon-user"></i>
              {{ work.author }}
            </span>
            <span class="meta-item">
              <i class="el-icon-office-building"></i>
              {{ work.className }}
            </span>
            <span class="meta-item">
              <i class="el-icon-time"></i>
              {{ uploadTime }}
            </span>
          </div>

          <div class="video-description">
            <h3>作品简介</h3>
            <p>{{ work.description }}</p>
          </div>

          <!-- 操作按钮 -->
          <div class="action-buttons">
            <el-button type="primary" size="large" @click="toggleLike" :class="{ liked: isLiked }">
              <i :class="isLiked ? 'el-icon-star-on' : 'el-icon-star-off'"></i>
              {{ isLiked ? '已收藏' : '收藏' }}
            </el-button>
            <el-button size="large" @click="shareWork">
              <i class="el-icon-share"></i>
              分享
            </el-button>
            <el-button size="large" @click="downloadWork" v-if="work.isVideo">
              <i class="el-icon-download"></i>
              下载视频
            </el-button>
          </div>
        </div>
      </div>

      <!-- 右侧：相关推荐 -->
      <div class="sidebar">
        <div class="sidebar-title">
          <i class="el-icon-video-camera"></i>
          <span>相关推荐</span>
        </div>
        
        <div class="related-list">
          <div 
            v-for="(item, index) in relatedWorks" 
            :key="index"
            class="related-item"
            :class="{ active: item.id === work.id }"
            @click="goToWork(item)"
          >
            <div class="related-thumb">
              <img :src="item.cover" :alt="item.title" v-if="!item.isVideo">
              <video :src="item.cover" preload="metadata" v-else></video>
              <div class="play-icon" v-if="item.isVideo">
                <i class="el-icon-caret-right"></i>
              </div>
            </div>
            <div class="related-info">
              <h4 class="related-title">{{ item.title }}</h4>
              <p class="related-author">{{ item.author }}</p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 加载状态 -->
    <div class="loading-state" v-if="loading">
      <i class="el-icon-loading"></i>
      <span>加载中...</span>
    </div>
    <div v-else-if="!work" class="loading-state">
      <i class="el-icon-warning"></i>
      <span>作品不存在</span>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ShowcaseDetail',
  data() {
    return {
      work: null,
      viewCount: 128,
      uploadTime: '',
      isLiked: false,
      allWorks: [],
      loading: true
    }
  },
  computed: {
    relatedWorks() {
      return this.allWorks.filter(w => w.categoryName === this.work?.categoryName)
    },
    canPreviewInBrowser() {
      // 判断文件是否可以直接在浏览器中预览
      if (!this.work) return false
      const previewableTypes = ['PPT汇报', 'Word文档', '程序源码', '仿真演示']
      return previewableTypes.includes(this.work.categoryName)
    }
  },
  mounted() {
    this.loadAllWorks()
  },
  methods: {
    async loadAllWorks() {
      try {
        console.log('===== ShowcaseDetail 开始加载所有作品数据')
        const res = await this.$http.showcase.getAllShowcaseWorks()
        if (res.code === 200 && res.data) {
          this.allWorks = res.data.map(work => ({
            id: work.id,
            title: work.title,
            author: work.author,
            className: work.className,
            categoryName: work.categoryName,
            description: work.description,
            cover: work.coverUrl || work.filePath,
            filePath: work.filePath,
            isVideo: work.isVideo === 1
          }))
          console.log('===== ShowcaseDetail 加载作品成功，总数=', this.allWorks.length)
        }
        await this.loadWorkDetail()
      } catch (e) {
        console.error('加载作品数据失败', e)
        this.$message.error('加载作品数据失败')
      } finally {
        this.loading = false
      }
    },
    async loadWorkDetail() {
      const workId = parseInt(this.$route.params.id)
      if (!workId) {
        this.$message.error('无效的作品ID')
        this.$router.push('/showcase')
        return
      }
      
      try {
        console.log('===== 请求作品详情，ID=', workId)
        const res = await this.$http.showcase.getShowcaseWorkDetail(workId)
        console.log('===== 后端返回作品详情=', res)
        
        if (res.code === 200 && res.data) {
          const workData = res.data
          this.work = {
            id: workData.id,
            title: workData.title,
            author: workData.author,
            className: workData.className,
            categoryName: workData.categoryName,
            description: workData.description,
            cover: workData.coverUrl || workData.filePath,
            filePath: workData.filePath,
            isVideo: workData.isVideo === 1
          }
          
          if (workData.createTime) {
            this.uploadTime = new Date(workData.createTime).toLocaleString().replace('T', ' ')
          }
        } else {
          this.$message.error(res.msg || '作品不存在')
          this.$router.push('/showcase')
        }
      } catch (e) {
        console.error('加载作品详情失败', e)
        this.$message.error('作品不存在')
        this.$router.push('/showcase')
      }
    },
    goBack() {
      this.$router.push('/showcase')
    },
    goToWork(item) {
      if (item.id !== this.work.id) {
        this.$router.push(`/showcase/detail/${item.id}`)
        this.work = null
        this.loading = true
        this.$nextTick(async () => {
          await this.loadAllWorks()
          this.loading = false
        })
      }
    },
    onPlay() {
      console.log('视频开始播放')
    },
    onPause() {
      console.log('视频暂停')
    },
    toggleLike() {
      this.isLiked = !this.isLiked
      this.$message.success(this.isLiked ? '已收藏该作品' : '取消收藏')
    },
    shareWork() {
      const url = window.location.href
      if (navigator.clipboard) {
        navigator.clipboard.writeText(url).then(() => {
          this.$message.success('链接已复制到剪贴板')
        }).catch(() => {
          this.$message.success('链接复制失败，请手动复制')
        })
      } else {
        this.$message.success('请手动复制浏览器地址栏链接')
      }
    },
    downloadWork() {
      // 使用实际的文件路径，而不是封面路径
      const downloadPath = this.work.filePath || this.work.cover
      if (!this.work || !downloadPath) return
      const link = document.createElement('a')
      link.href = downloadPath
      // 根据类别设置文件扩展名
      const extMap = {
        '视频作品': '.mp4',
        'PPT汇报': '.pptx',
        'Word文档': '.docx',
        '程序源码': '.zip',
        '仿真演示': '.zip'
      }
      const ext = extMap[this.work.categoryName] || ''
      link.download = `${this.work.title || '作品'}${ext}`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      this.$message.success('开始下载文件')
    },
    openFileInNewTab() {
      // 使用实际的文件路径
      const previewPath = this.work.filePath || this.work.cover
      if (!this.work || !previewPath) return
      
      if (this.work.categoryName === '仿真演示') {
        // 对于仿真演示，尝试直接打开HTML文件
        let fileUrl = previewPath
        // 如果不是以http开头，加上origin
        if (!fileUrl.startsWith('http')) {
          fileUrl = window.location.origin + fileUrl
        }
        window.open(fileUrl, '_blank')
      } else {
        const fileUrl = window.location.origin + previewPath
        window.open(fileUrl, '_blank')
      }
    },
    previewImage() {
      // 图片预览
      if (!this.work || !this.work.cover) return
      this.$message.info('点击图片可查看大图')
    },
    getDocumentIcon(categoryName) {
      const iconMap = {
        'PPT汇报': 'el-icon-document-copy',
        'Word文档': 'el-icon-document',
        '程序源码': 'el-icon-code',
        '仿真演示': 'el-icon-cpu'
      }
      return iconMap[categoryName] || 'el-icon-document'
    },
    getPreviewTip(categoryName) {
      const tipMap = {
        'PPT汇报': 'PPT文件需要下载后使用PowerPoint或WPS打开查看',
        'Word文档': 'Word文档需要下载后使用Office或WPS打开查看',
        '程序源码': '程序源码为压缩包，下载后解压查看',
        '仿真演示': '点击"在线演示"可直接在浏览器中查看'
      }
      return tipMap[categoryName] || '请下载文件后查看'
    }
  }
}
</script>

<style scoped>
.showcase-detail-page {
  min-height: 100vh;
  background: #f5f7fa;
}

/* 返回栏 */
.back-bar {
  background: white;
  padding: 15px 30px;
  border-bottom: 1px solid #ebeef5;
}

.back-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  color: #606266;
  cursor: pointer;
  font-size: 14px;
  transition: all 0.3s;
}

.back-btn:hover {
  color: #409EFF;
}

.back-btn i {
  font-size: 18px;
}

/* 主容器 */
.detail-container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 30px;
  display: flex;
  gap: 30px;
}

/* 左侧视频区 */
.video-section {
  flex: 1;
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
}

.video-wrapper {
  position: relative;
  background: #000;
}

.video-wrapper video,
.video-wrapper .detail-image {
  width: 100%;
  height: auto;
  max-height: 600px;
  display: block;
}

.video-wrapper .detail-image {
  object-fit: contain;
  margin: 0 auto;
}

/* 文档预览区域 */
.document-preview {
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 500px;
  border-radius: 12px;
  overflow: hidden;
}

.document-bg-image {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  z-index: 1;
}

.document-overlay {
  position: relative;
  z-index: 2;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 80px 40px;
  color: white;
}

.document-icon {
  font-size: 80px;
  margin-bottom: 20px;
  opacity: 0.9;
}

.document-title {
  font-size: 24px;
  margin-bottom: 10px;
  text-align: center;
}

.document-type {
  font-size: 16px;
  opacity: 0.8;
  margin-bottom: 30px;
}

.document-actions {
  display: flex;
  gap: 15px;
  margin-bottom: 20px;
}

.document-tip {
  font-size: 14px;
  opacity: 0.7;
  text-align: center;
  margin-top: 10px;
}

/* 视频信息 */
.video-info {
  padding: 25px 30px;
}

.info-header {
  display: flex;
  align-items: center;
  gap: 15px;
  margin-bottom: 15px;
}

.video-title {
  font-size: 22px;
  font-weight: 600;
  color: #303133;
  margin: 0;
  flex: 1;
}

.info-meta {
  display: flex;
  gap: 25px;
  margin-bottom: 25px;
  padding-bottom: 20px;
  border-bottom: 1px solid #ebeef5;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #606266;
}

.meta-item i {
  color: #909399;
}

/* 作品简介 */
.video-description {
  margin-bottom: 25px;
}

.video-description h3 {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 12px 0;
}

.video-description p {
  font-size: 14px;
  color: #606266;
  line-height: 1.8;
  margin: 0;
}

/* 操作按钮 */
.action-buttons {
  display: flex;
  gap: 15px;
}

.action-buttons .el-button {
  padding: 12px 30px;
}

.action-buttons .el-button.liked {
  background: #f7ba2a;
  border-color: #f7ba2a;
}

/* 右侧边栏 */
.sidebar {
  width: 320px;
  flex-shrink: 0;
}

.sidebar-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 15px;
}

.sidebar-title i {
  color: #409EFF;
}

.related-list {
  background: white;
  border-radius: 12px;
  padding: 15px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
}

.related-item {
  display: flex;
  gap: 12px;
  padding: 12px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
  margin-bottom: 10px;
}

.related-item:last-child {
  margin-bottom: 0;
}

.related-item:hover,
.related-item.active {
  background: #f5f7fa;
}

.related-item.active {
  border: 2px solid #409EFF;
}

.related-thumb {
  position: relative;
  width: 120px;
  height: 70px;
  border-radius: 6px;
  overflow: hidden;
  flex-shrink: 0;
  background: #000;
}

.related-thumb video,
.related-thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.play-icon {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 30px;
  height: 30px;
  background: rgba(0,0,0,0.6);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 16px;
}

.related-info {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.related-title {
  font-size: 14px;
  font-weight: 500;
  color: #303133;
  margin: 0 0 6px 0;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.related-author {
  font-size: 12px;
  color: #909399;
  margin: 0;
}

/* 加载状态 */
.loading-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 100px;
  color: #909399;
  gap: 15px;
}

.loading-state i {
  font-size: 40px;
}

/* 响应式 */
@media (max-width: 900px) {
  .detail-container {
    flex-direction: column;
    padding: 20px;
  }
  
  .sidebar {
    width: 100%;
  }
  
  .info-meta {
    flex-wrap: wrap;
    gap: 15px;
  }
  
  .action-buttons {
    flex-wrap: wrap;
  }
}
</style>