<template>
  <div class="showcase-category-page">
    <div class="page-header">
      <div class="back-btn" @click="goBack">
        <i class="el-icon-arrow-left"></i>
        <span>返回</span>
      </div>
      <h2>{{ categoryName }}</h2>
      <p class="subtitle">{{ categoryDesc }}</p>
    </div>

    <!-- 筛选排序 -->
    <div class="filter-bar">
      <div class="filter-left">
        <el-input 
          v-model="searchKeyword" 
          placeholder="搜索作品名称/作者" 
          prefix-icon="el-icon-search"
          style="width: 250px"
        ></el-input>
      </div>
      <div class="filter-right">
        <span class="sort-label">排序：</span>
        <el-radio-group v-model="sortBy" size="small">
          <el-radio-button label="newest">最新发布</el-radio-button>
          <el-radio-button label="popular">最多浏览</el-radio-button>
          <el-radio-button label="score">评分最高</el-radio-button>
        </el-radio-group>
      </div>
    </div>

    <!-- 作品列表 -->
    <div class="works-list">
      <div 
        v-for="(work, index) in filteredWorks" 
        :key="index"
        class="work-card"
        @click="viewDetail(work)"
      >
        <div class="work-cover">
          <img :src="work.cover" :alt="work.title" v-if="!work.isVideo">
          <video :src="work.cover" preload="metadata" v-else></video>
          <div class="work-video-play-btn" v-if="work.isVideo">
            <i class="el-icon-video-play"></i>
          </div>
          <div class="work-type-icon" v-if="!work.isVideo">
            <i :class="typeIcon"></i>
          </div>
        </div>
        <div class="work-info">
          <h3 class="work-title">{{ work.title }}</h3>
          <p class="work-desc">{{ work.description }}</p>
          <div class="work-meta">
            <span class="meta-item"><i class="el-icon-user"></i>{{ work.author }}</span>
            <span class="meta-item"><i class="el-icon-office-building"></i>{{ work.className }}</span>
            <span class="meta-item"><i class="el-icon-view"></i>{{ work.views }}次浏览</span>
          </div>
          <div class="work-footer">
            <div class="work-tags">
              <el-tag size="mini" v-for="tag in work.tags" :key="tag" effect="plain">{{ tag }}</el-tag>
            </div>
            <div class="work-score" v-if="work.score">
              <i class="el-icon-star-on"></i>
              <span>{{ work.score }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 空状态 -->
    <div v-if="filteredWorks.length === 0 && !loading" class="empty-state">
      <i class="el-icon-folder-opened"></i>
      <p>该分类下暂无作品</p>
    </div>

    <!-- 加载状态 -->
    <div v-if="loading" class="loading-state">
      <i class="el-icon-loading"></i>
      <p>加载中...</p>
    </div>

    <!-- 分页 -->
    <div class="pagination-wrapper" v-if="works.length > 0">
      <el-pagination
        background
        layout="prev, pager, next"
        :total="totalWorks"
        :page-size="pageSize"
        :current-page="currentPage"
        @current-change="handlePageChange"
      ></el-pagination>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ShowcaseCategory',
  data() {
    return {
      categoryKey: '',
      searchKeyword: '',
      sortBy: 'newest',
      currentPage: 1,
      pageSize: 10,
      totalWorks: 0,
      loading: false,
      
      categoryMap: {
        video: { 
          name: '视频作品', 
          chineseCat: '视频作品',
          desc: '创意短视频、动画、纪录片', 
          icon: 'el-icon-video-play' 
        },
        poster: { 
          name: '图片海报', 
          chineseCat: '图片海报',
          desc: '宣传海报、信息图表、视觉设计', 
          icon: 'el-icon-picture' 
        },
        ppt: { 
          name: 'PPT汇报', 
          chineseCat: 'PPT汇报',
          desc: '课程汇报、项目展示、学术报告', 
          icon: 'el-icon-document-copy' 
        },
        word: { 
          name: 'Word文档', 
          chineseCat: 'Word文档',
          desc: '研究报告、论文、课程作业', 
          icon: 'el-icon-document' 
        },
        code: { 
          name: '程序源码', 
          chineseCat: '程序源码',
          desc: 'AI应用、算法实现、项目代码', 
          icon: 'el-icon-code' 
        },
        simulation: { 
          name: '仿真演示', 
          chineseCat: '仿真演示',
          desc: '模型仿真、交互演示、可视化', 
          icon: 'el-icon-cpu' 
        }
      },
      
      works: []
    }
  },
  computed: {
    categoryName() {
      return this.categoryMap[this.categoryKey]?.name || '作品分类'
    },
    categoryDesc() {
      return this.categoryMap[this.categoryKey]?.desc || ''
    },
    chineseCategory() {
      return this.categoryMap[this.categoryKey]?.chineseCat || this.categoryKey
    },
    typeIcon() {
      return this.categoryMap[this.categoryKey]?.icon || 'el-icon-document'
    },
    filteredWorks() {
      let result = this.works
      if (this.searchKeyword) {
        result = result.filter(w => 
          w.title.includes(this.searchKeyword) || 
          w.author.includes(this.searchKeyword)
        )
      }
      return result
    }
  },
  mounted() {
    this.categoryKey = this.$route.params.category
    this.loadWorks()
  },
  methods: {
    async loadWorks() {
      this.loading = true
      try {
        console.log('===== 开始加载全部已审核作品，然后筛选分类：', this.chineseCategory)
        const res = await this.$http.showcase.getAllShowcaseWorks()
        console.log('===== 后端返回全部已审核作品：', res)
        
        if (res.code === 200 && res.data) {
          const allWorks = res.data
          console.log('===== 全部作品总数：', allWorks.length)
          
          // 在前端自己筛选对应类别的作品，绝对保证数据和首页统计一致
          const filteredWorks = allWorks.filter(w => w.categoryName === this.chineseCategory)
          console.log('===== 筛选出 [' + this.chineseCategory + '] 类别作品数量：', filteredWorks.length)
          
          this.works = filteredWorks.map((work) => ({
            id: work.id,
            title: work.title,
            author: work.author,
            className: work.className,
            description: work.description,
            isVideo: work.isVideo,
            views: 0,
            score: null,
            cover: work.coverUrl || work.filePath,
            tags: [work.categoryName]
          }))
          this.totalWorks = this.works.length
        } else {
          this.works = []
          this.totalWorks = 0
        }
      } catch (e) {
        console.error('加载作品列表失败', e)
        this.works = []
        this.totalWorks = 0
      } finally {
        this.loading = false
      }
    },
    goBack() {
      this.$router.push('/showcase')
    },
    viewDetail(work) {
      this.$router.push(`/showcase/detail/${work.id}`)
    },
    handlePageChange(page) {
      this.currentPage = page
    }
  }
}
</script>

<style scoped>
.showcase-category-page {
  padding: 30px;
  max-width: 1200px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 30px;
  position: relative;
}

.back-btn {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  color: #409EFF;
  cursor: pointer;
  margin-bottom: 15px;
  font-size: 14px;
  transition: all 0.3s;
}

.back-btn:hover {
  color: #66b1ff;
}

.page-header h2 {
  font-size: 28px;
  color: #303133;
  margin: 0 0 10px 0;
  font-weight: 600;
}

.subtitle {
  font-size: 14px;
  color: #909399;
  margin: 0;
}

/* 筛选栏 */
.filter-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
  padding: 15px 20px;
  background: #f5f7fa;
  border-radius: 8px;
}

.sort-label {
  font-size: 14px;
  color: #606266;
  margin-right: 10px;
}

/* 作品列表 */
.works-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-bottom: 30px;
}

.work-card {
  display: flex;
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  cursor: pointer;
  transition: all 0.3s;
}

.work-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 25px rgba(0,0,0,0.1);
}

.work-cover {
  position: relative;
  width: 280px;
  height: 180px;
  flex-shrink: 0;
}

.work-cover img,
.work-cover video {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.work-video-play-btn {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 60px;
  height: 60px;
  background: rgba(255,255,255,0.9);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s;
  box-shadow: 0 3px 15px rgba(0,0,0,0.25);
  z-index: 10;
}

.work-video-play-btn:hover {
  transform: translate(-50%, -50%) scale(1.1);
  background: white;
}

.work-video-play-btn i {
  font-size: 26px;
  color: #409EFF;
  margin-left: 4px;
}

.work-type-icon {
  position: absolute;
  top: 10px;
  left: 10px;
  width: 40px;
  height: 40px;
  background: rgba(255,255,255,0.9);
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  color: #409EFF;
}

.work-info {
  flex: 1;
  padding: 20px 25px;
  display: flex;
  flex-direction: column;
}

.work-title {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 10px 0;
}

.work-desc {
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
  margin: 0 0 15px 0;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.work-meta {
  display: flex;
  gap: 20px;
  margin-bottom: 15px;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 13px;
  color: #909399;
}

.meta-item i {
  font-size: 14px;
}

.work-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: auto;
}

.work-tags {
  display: flex;
  gap: 8px;
}

.work-score {
  display: flex;
  align-items: center;
  gap: 5px;
  color: #f7ba2a;
  font-size: 16px;
  font-weight: 600;
}

.work-score i {
  font-size: 18px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 80px 20px;
  color: #909399;
}

.empty-state i {
  font-size: 80px;
  color: #DCDFE6;
  margin-bottom: 20px;
  display: block;
}

.empty-state p {
  font-size: 16px;
  margin: 0;
}

/* 加载状态 */
.loading-state {
  text-align: center;
  padding: 80px 20px;
  color: #909399;
}

.loading-state i {
  font-size: 40px;
  margin-bottom: 15px;
  display: block;
}

.loading-state p {
  font-size: 14px;
  margin: 0;
}

/* 分页 */
.pagination-wrapper {
  display: flex;
  justify-content: center;
  padding: 20px 0;
}

@media (max-width: 768px) {
  .work-card {
    flex-direction: column;
  }
  .work-cover {
    width: 100%;
    height: 200px;
  }
  .filter-bar {
    flex-direction: column;
    gap: 15px;
  }
}
</style>
