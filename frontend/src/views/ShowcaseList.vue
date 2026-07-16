<template>
  <div class="showcase-page">
    <div class="page-header">
      <div class="header-left">
        <h2>优秀作品展示</h2>
        <p class="subtitle">人工智能导论课程优秀参赛作品展示</p>
      </div>
      <div class="header-right">
        <el-button type="success" size="medium" @click="openMyUploadsDialog">
          <i class="el-icon-document"></i> 我的上传
        </el-button>
        <el-button type="primary" size="medium" @click="openUploadDialog">
          <i class="el-icon-upload2"></i> 上传我的作品
        </el-button>
      </div>
    </div>

    <!-- 精选推荐大图轮播 -->
    <div class="featured-carousel-section">
      <div class="section-header">
        <div class="section-title">
          <i class="el-icon-star-on"></i>
          <span>精选推荐</span>
        </div>
      </div>
      <div class="carousel-container">
        <div 
          class="carousel-slide"
          v-for="(work, index) in featuredWorks" 
          :key="index"
          :class="{ active: currentSlide === index }"
          @click="viewWorkDetail(work)"
        >
          <img :src="work.cover" :alt="work.title" v-if="!work.isVideo">
          <video :src="work.cover" preload="metadata" v-else></video>
          <div class="video-play-btn" v-if="work.isVideo">
            <i class="el-icon-video-play"></i>
          </div>
          <div class="slide-overlay">
            <div class="slide-badge">{{ work.categoryName }}</div>
            <h3 class="slide-title">{{ work.title }}</h3>
            <p class="slide-author">{{ work.author }} · {{ work.className }}</p>
            <p class="slide-desc">{{ work.description }}</p>
          </div>
        </div>
        
        <!-- 轮播指示器 -->
        <div class="carousel-indicators">
          <span 
            v-for="(work, index) in featuredWorks" 
            :key="index"
            :class="{ active: currentSlide === index }"
            @click="goToSlide(index)"
          ></span>
        </div>
        
        <!-- 左右箭头 -->
        <div class="carousel-arrow carousel-prev" @click="prevSlide">
          <i class="el-icon-arrow-left"></i>
        </div>
        <div class="carousel-arrow carousel-next" @click="nextSlide">
          <i class="el-icon-arrow-right"></i>
        </div>
      </div>
    </div>

    <!-- 分类浏览 -->
    <div class="category-section">
      <div class="section-header">
        <div class="section-title">
          <i class="el-icon-menu"></i>
          <span>按类别浏览</span>
        </div>
      </div>
      <div class="category-tabs">
        <div 
          v-for="(category, index) in categories" 
          :key="index"
          class="category-tab"
          :class="{ active: activeCategory === category.key }"
          @click="selectCategory(category.key)"
        >
          {{ category.name }}
          <span class="tab-count">{{ category.count }}</span>
        </div>
      </div>
      
      <!-- 分类作品列表 -->
      <div class="category-works" v-if="categoryWorks.length > 0">
        <div class="works-grid">
          <div 
            v-for="(work, index) in categoryWorks" 
            :key="index"
            class="work-card"
            @click="viewWorkDetail(work)"
          >
            <div class="work-cover">
              <img :src="work.cover" :alt="work.title" v-if="!work.isVideo">
              <video :src="work.cover" preload="metadata" v-else></video>
              <div class="work-video-play-btn" v-if="work.isVideo">
                <i class="el-icon-video-play"></i>
              </div>
              <div class="work-badge">{{ work.categoryName }}</div>
            </div>
            <div class="work-content">
              <h4 class="work-title">{{ work.title }}</h4>
              <p class="work-meta">{{ work.author }} · {{ work.className }}</p>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="empty-category">
        <i class="el-icon-folder-opened"></i>
        <p>该分类下暂无作品</p>
      </div>
    </div>

    <!-- 上传作品对话框 -->
    <el-dialog 
      title="上传我的作品" 
      :visible.sync="uploadDialogVisible" 
      width="600px"
      :close-on-click-modal="false"
    >
      <el-form :model="uploadForm" :rules="uploadRules" ref="uploadForm" label-width="100px" @submit.native.prevent>
        <el-form-item label="作品标题" prop="title">
          <el-input v-model="uploadForm.title" placeholder="请输入作品标题" />
        </el-form-item>
        
        <el-form-item label="作者姓名" prop="author">
          <el-input v-model="uploadForm.author" placeholder="请输入你的姓名（不超过8字）" maxlength="8" show-word-limit />
        </el-form-item>
        
        <el-form-item label="班级" prop="className">
          <el-input v-model="uploadForm.className" placeholder="例如：人工智能23级1班" />
        </el-form-item>
        
        <el-form-item label="作品类别" prop="category">
          <el-select v-model="uploadForm.category" placeholder="请选择作品类别" style="width: 100%">
            <el-option 
              v-for="item in categoryOptions" 
              :key="item.value" 
              :label="item.label" 
              :value="item.value"
            >
              <span style="float: left">{{ item.label }}</span>
              <span style="float: right; color: #8492a6; font-size: 13px">{{ item.desc }}</span>
            </el-option>
          </el-select>
          <div v-if="uploadForm.category" class="category-hint">
            <i class="el-icon-info"></i>
            {{ categoryOptions.find(c => c.value === uploadForm.category)?.desc }}
          </div>
        </el-form-item>
        
        <el-form-item v-if="templateLinks[uploadForm.category]" label="">
          <el-button type="text" @click="downloadTemplate" native-type="button">
            <i class="el-icon-download"></i> 下载{{ uploadForm.category }}模板
          </el-button>
        </el-form-item>
        
        <el-form-item label="作品简介" prop="description">
          <el-input 
            v-model="uploadForm.description" 
            type="textarea" 
            :rows="3"
            placeholder="请简要描述你的作品内容、创新点和实现方法"
          />
        </el-form-item>
        
        <el-form-item label="上传文件" required>
          <el-upload
            ref="upload"
            :action="''"
            :auto-upload="false"
            :on-change="handleFileChange"
            :before-upload="beforeUpload"
            :accept="getAcceptTypes(uploadForm.category)"
            :file-list="uploadFileList"
            :limit="1"
            drag
            style="width: 100%"
          >
            <i class="el-icon-upload"></i>
            <div class="el-upload__text">
              将文件拖到此处，或<em>点击上传</em>
            </div>
            <div class="el-upload__tip" slot="tip">
              <div v-if="uploadForm.category">
                请上传{{ uploadForm.category }}文件，{{ categoryOptions.find(c => c.value === uploadForm.category)?.desc.split('，')[1] || '单个文件不超过500MB' }}
              </div>
              <div v-else>请先选择作品类别</div>
            </div>
          </el-upload>
        </el-form-item>
        
        <el-form-item label="上传封面" v-if="needCoverUpload" required>
          <el-upload
            ref="coverUpload"
            :action="''"
            :auto-upload="false"
            :on-change="handleCoverChange"
            :before-upload="beforeCoverUpload"
            accept="image/jpeg,image/png,image/jpg"
            :file-list="coverFileList"
            :limit="1"
            list-type="picture-card"
            style="width: 100%"
          >
            <i class="el-icon-plus"></i>
            <div class="el-upload__tip" slot="tip">
              请上传封面图片（支持jpg、png格式，建议尺寸1920x1080）
            </div>
          </el-upload>
        </el-form-item>
        
        <el-alert
          title="提示"
          type="info"
          :closable="false"
          show-icon
          style="margin-left: 100px"
        >
          <div>作品提交后将进入审核流程，审核通过后将在优秀作品展示页面展示。</div>
        </el-alert>
      </el-form>
      
      <div slot="footer">
        <el-button native-type="button" @click="uploadDialogVisible = false">取消</el-button>
        <el-button type="primary" native-type="button" @click="submitUpload($event)" :loading="uploading">
          {{ uploading ? '提交中...' : '提交作品' }}
        </el-button>
      </div>
    </el-dialog>

    <!-- 我的上传对话框 -->
    <el-dialog 
      title="我的上传" 
      :visible.sync="myUploadsDialogVisible" 
      width="900px"
    >
      <div v-if="myUploadsLoading" class="loading-container">
        <i class="el-icon-loading"></i> 加载中...
      </div>
      <div v-else-if="myUploads.length === 0" class="empty-container">
        <i class="el-icon-document"></i>
        <p>还没有上传过作品</p>
      </div>
      <div v-else class="my-uploads-list">
        <div v-for="work in myUploads" :key="work.id" class="my-upload-item">
          <div class="upload-item-header">
            <h4 class="upload-title">{{ work.title }}</h4>
            <el-tag :type="getStatusType(work.status)" size="small">
              {{ getStatusText(work.status) }}
            </el-tag>
          </div>
          <div class="upload-item-info">
            <div class="info-row">
              <span class="label">作者：</span>
              <span>{{ work.author }}</span>
            </div>
            <div class="info-row">
              <span class="label">班级：</span>
              <span>{{ work.className }}</span>
            </div>
            <div class="info-row">
              <span class="label">类别：</span>
              <span>{{ work.categoryName }}</span>
            </div>
            <div class="info-row">
              <span class="label">上传时间：</span>
              <span>{{ work.createTime ? formatDateTime(work.createTime) : '未知' }}</span>
            </div>
          </div>
          <div class="upload-item-desc">
            <span class="label">简介：</span>
            <span>{{ work.description || '暂无简介' }}</span>
          </div>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: 'ShowcaseList',
  data() {
    return {
      currentSlide: 0,
      autoPlayTimer: null,
      activeCategory: 'video',
      categoryWorks: [],
      allApprovedWorks: [],
      categories: [
        {
          key: 'video',
          name: '视频作品',
          desc: '创意短视频、动画、纪录片',
          icon: 'el-icon-video-play',
          class: 'video',
          count: 0
        },
        {
          key: 'poster',
          name: '图片海报',
          desc: '宣传海报、信息图表、视觉设计',
          icon: 'el-icon-picture',
          class: 'poster',
          count: 0
        },
        {
          key: 'ppt',
          name: 'PPT汇报',
          desc: '课程汇报、项目展示、学术报告',
          icon: 'el-icon-document-copy',
          class: 'ppt',
          count: 0
        },
        {
          key: 'word',
          name: 'Word文档',
          desc: '研究报告、论文、课程作业',
          icon: 'el-icon-document',
          class: 'word',
          count: 0
        },
        {
          key: 'code',
          name: '程序源码',
          desc: 'AI应用、算法实现、项目代码',
          icon: 'el-icon-code',
          class: 'code',
          count: 0
        },
        {
          key: 'simulation',
          name: '仿真演示',
          desc: '模型仿真、交互演示、可视化',
          icon: 'el-icon-cpu',
          class: 'simulation',
          count: 0
        }
      ],
      featuredWorks: [],
      // 上传相关
      uploadDialogVisible: false,
      // 我的上传相关
      myUploadsDialogVisible: false,
      myUploads: [],
      myUploadsLoading: false,
      uploadForm: {
        title: '',
        author: '',
        className: '',
        category: '',
        description: '',
        file: null
      },
      uploadRules: {
        title: [
          { required: true, message: '请输入作品标题', trigger: 'blur' },
          { max: 20, message: '作品标题不能超过20字', trigger: 'blur' }
        ],
        author: [
          { required: true, message: '请输入作者姓名', trigger: 'blur' },
          { max: 8, message: '作者姓名不能超过8字', trigger: 'blur' }
        ],
        className: [{ required: true, message: '请输入班级', trigger: 'blur' }],
        category: [{ required: true, message: '请选择作品类别', trigger: 'change' }],
        description: [{ required: true, message: '请输入作品简介', trigger: 'blur' }]
      },
      uploadFileList: [],
      coverFileList: [],
      uploading: false,
      // 类别选项
      categoryOptions: [
        { label: '视频作品', value: '视频作品', desc: '支持mp4、mov格式，单个文件不超过500MB' },
        { label: '图片海报', value: '图片海报', desc: '支持jpg、png格式，建议尺寸1920x1080' },
        { label: 'PPT汇报', value: 'PPT汇报', desc: '支持ppt、pptx格式' },
        { label: 'Word文档', value: 'Word文档', desc: '支持doc、docx、pdf格式' },
        { label: '程序源码', value: '程序源码', desc: '请打包为zip或rar格式上传' },
        { label: '仿真演示', value: '仿真演示', desc: '支持html、exe或视频格式' }
      ],
      // 模板下载链接
      templateLinks: {
        '视频作品': null,
        '图片海报': '/templates/海报模板.pptx',
        'PPT汇报': '/templates/PPT汇报模板.pptx',
        'Word文档': '/templates/报告模板.docx',
        '程序源码': null,
        '仿真演示': null
      }
    }
  },
  computed: {
    needCoverUpload() {
      return this.uploadForm.category && this.uploadForm.category !== '视频作品'
    }
  },
  mounted() {
    this.loadFeaturedWorks()
    this.loadAllApprovedWorks()
  },
  beforeDestroy() {
    this.stopAutoPlay()
  },
  methods: {
    // ========== 加载数据库已审核作品 ==========
    async loadAllApprovedWorks() {
      try {
        console.log('===== 开始从数据库拿全部已审核作品')
        const allWorksRes = await this.$http.showcase.getAllShowcaseWorks()
        if (allWorksRes.code === 200 && allWorksRes.data) {
          this.allApprovedWorks = allWorksRes.data
          console.log('===== 全部已审核作品列表', this.allApprovedWorks)
          
          // 统计数量
          const countMap = {}
          this.allApprovedWorks.forEach(w => {
            const catName = w.categoryName
            countMap[catName] = (countMap[catName] || 0) + 1
          })
          console.log('===== 统计出来的类别数量映射', countMap)
          this.categories = [
            { ...this.categories[0], count: countMap['视频作品'] || 0 },
            { ...this.categories[1], count: countMap['图片海报'] || 0 },
            { ...this.categories[2], count: countMap['PPT汇报'] || 0 },
            { ...this.categories[3], count: countMap['Word文档'] || 0 },
            { ...this.categories[4], count: countMap['程序源码'] || 0 },
            { ...this.categories[5], count: countMap['仿真演示'] || 0 }
          ]
          
          // 加载当前选中分类的作品
          this.loadCategoryWorks()
          this.$forceUpdate()
        }
      } catch (e) {
        console.error('加载已审核作品失败', e)
      }
    },
    // ========== 选择分类 ==========
    selectCategory(categoryKey) {
      this.activeCategory = categoryKey
      this.loadCategoryWorks()
    },
    // ========== 加载当前分类的作品 ==========
    loadCategoryWorks() {
      const category = this.categories.find(c => c.key === this.activeCategory)
      if (!category) return
      
      const filteredWorks = this.allApprovedWorks.filter(w => w.categoryName === category.name)
      this.categoryWorks = filteredWorks.map(work => ({
        id: work.id,
        title: work.title,
        author: work.author,
        className: work.className,
        categoryName: work.categoryName,
        description: work.description,
        cover: work.coverUrl || work.filePath,
        isVideo: work.isVideo === 1
      }))
    },
    // ========== 上传作品 ==========
    openUploadDialog() {
      this.uploadDialogVisible = true
      this.uploadForm = {
        title: '',
        author: '',
        className: '',
        category: '',
        description: '',
        file: null
      }
      this.uploadFileList = []
    },
    handleFileChange(file, fileList) {
      this.uploadFileList = fileList
      if (fileList.length > 0) {
        this.uploadForm.file = fileList[0].raw
      }
    },
    beforeUpload(file) {
      // 检查文件大小
      const maxSize = 500 * 1024 * 1024 // 500MB
      if (file.size > maxSize) {
        this.$message.error('文件大小不能超过500MB')
        return false
      }
      return true
    },
    handleCoverChange(file, fileList) {
      this.coverFileList = fileList
    },
    beforeCoverUpload(file) {
      // 检查文件大小
      const maxSize = 10 * 1024 * 1024 // 10MB
      if (file.size > maxSize) {
        this.$message.error('封面图片大小不能超过10MB')
        return false
      }
      // 检查文件类型
      const isImage = file.type === 'image/jpeg' || file.type === 'image/png' || file.type === 'image/jpg'
      if (!isImage) {
        this.$message.error('封面只能是jpg或png格式')
        return false
      }
      return true
    },
    getAcceptTypes(category) {
      const acceptMap = {
        '视频作品': '.mp4,.mov,.avi',
        '图片海报': '.jpg,.jpeg,.png,.gif',
        'PPT汇报': '.ppt,.pptx',
        'Word文档': '.doc,.docx,.pdf',
        '程序源码': '.zip,.rar,.7z',
        '仿真演示': '.html,.exe,.mp4,.zip'
      }
      return acceptMap[category] || '*'
    },
    downloadTemplate() {
      const link = this.templateLinks[this.uploadForm.category]
      if (link) {
        window.open(link, '_blank')
      } else {
        this.$message.info('该类别暂无模板，请参考其他优秀作品')
      }
    },
    submitUpload(event) {
        if (event) {
          event.preventDefault()
          event.stopPropagation()
        }
        console.log('===== 点击了提交按钮，开始表单验证 =====')
        console.log('===== 当前表单数据=', this.uploadForm)
        console.log('===== 已选择文件数量=', this.uploadFileList.length)
        console.log('===== 已选择封面数量=', this.coverFileList.length)
        
        this.$refs.uploadForm.validate(async valid => {
          console.log('===== 表单验证结果=', valid)
          if (!valid) {
            console.log('===== 表单验证失败，不发送请求')
            return
          }
          
          if (this.uploadFileList.length === 0) {
            this.$message.warning('请选择要上传的文件')
            return
          }
          
          if (this.needCoverUpload && this.coverFileList.length === 0) {
            this.$message.warning('请上传封面图片')
            return
          }
        
        this.uploading = true
        try {
          console.log('===== 开始提交上传 =====')
          const formData = new FormData()
          formData.append('title', this.uploadForm.title)
          formData.append('author', this.uploadForm.author)
          formData.append('className', this.uploadForm.className)
          formData.append('categoryName', this.uploadForm.category)
          formData.append('description', this.uploadForm.description)
          formData.append('file', this.uploadFileList[0].raw)
          
          if (this.needCoverUpload && this.coverFileList.length > 0) {
            formData.append('coverFile', this.coverFileList[0].raw)
          }
          
          console.log('===== 准备发请求，formData已构建')
          const res = await this.$http.showcase.studentUploadWork(formData)
          console.log('===== 后端完整返回=', res)
          if (res.code === 200) {
            this.$message.success(res.msg || '作品提交成功！已进入审核流程')
            this.uploadDialogVisible = false
            this.uploadForm = { title: '', author: '', className: '', category: '', description: '', file: null }
            this.uploadFileList = []
            this.coverFileList = []
          } else {
            alert('后端返回错误：' + (res.msg || '未知错误'))
            this.$message.error(res.msg || '上传失败')
          }
        } catch (e) {
          console.error('===== 上传异常，完整错误对象=', e)
          if(e.response) {
            console.error('===== HTTP状态码=', e.response.status)
            console.error('===== 响应体=', e.response.data)
            alert('请求异常：HTTP' + e.response.status + ' - ' + JSON.stringify(e.response.data))
          } else {
            alert('请求异常：' + e.message)
          }
          this.$message.error('上传失败')
        } finally {
          this.uploading = false
        }
      })
    },
    async loadFeaturedWorks() {
      try {
        const res = await this.$http.showcase.getCarouselWorks()
        if (res.code === 200 && res.data) {
          this.featuredWorks = res.data.map(work => ({
            id: work.id,
            title: work.title,
            author: work.author,
            className: work.className,
            categoryName: work.categoryName,
            description: work.description,
            cover: work.coverUrl || work.filePath,
            isVideo: work.isVideo === 1
          }))
        } else {
          this.featuredWorks = []
        }

        // 数据加载完成后启动轮播
        if (this.featuredWorks.length > 0) {
          this.startAutoPlay()
        }
      } catch (error) {
        console.error('加载轮播作品失败', error)
        this.featuredWorks = []
      }
    },
    startAutoPlay() {
      this.autoPlayTimer = setInterval(() => {
        this.nextSlide()
      }, 5000)
    },
    stopAutoPlay() {
      if (this.autoPlayTimer) {
        clearInterval(this.autoPlayTimer)
      }
    },
    nextSlide() {
      if (this.featuredWorks.length === 0) return
      this.currentSlide = (this.currentSlide + 1) % this.featuredWorks.length
    },
    prevSlide() {
      if (this.featuredWorks.length === 0) return
      this.currentSlide = (this.currentSlide - 1 + this.featuredWorks.length) % this.featuredWorks.length
    },
    goToSlide(index) {
      this.currentSlide = index
      this.stopAutoPlay()
      this.startAutoPlay()
    },
    goToCategory(categoryKey) {
      this.$router.push(`/showcase/${categoryKey}`)
    },
    viewWorkDetail(work) {
      this.$router.push(`/showcase/detail/${work.id}`)
    },
    // 我的上传相关方法
    openMyUploadsDialog() {
      this.myUploadsDialogVisible = true
      this.loadMyUploads()
    },
    async loadMyUploads() {
      this.myUploadsLoading = true
      try {
        const res = await this.$http.showcase.getMyUploads()
        console.log('===== 我的上传记录返回：', res)
        if (res.code === 200 && res.data) {
          this.myUploads = res.data
        } else {
          this.myUploads = []
        }
      } catch (error) {
        console.error('加载我的上传记录失败', error)
        this.myUploads = []
      } finally {
        this.myUploadsLoading = false
      }
    },
    getStatusType(status) {
      if (status === 0) return 'warning'
      if (status === 1) return 'success'
      if (status === 2) return 'danger'
      return 'info'
    },
    getStatusText(status) {
      if (status === 0) return '待审核'
      if (status === 1) return '审核通过'
      if (status === 2) return '审核打回'
      return '未知状态'
    },
    formatDateTime(timeStr) {
      if (!timeStr) return '未知'
      const t = timeStr.replace('T', ' ')
      return t
    }
  }
}
</script>

<style scoped>
.showcase-page {
  padding: 30px;
  max-width: 1200px;
  margin: 0 auto;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 35px;
  padding: 0 20px;
}

.header-left {
  text-align: left;
}

.header-right {
  display: flex;
  align-items: center;
}

.page-header h2 {
  font-size: 32px;
  color: #303133;
  margin: 0 0 12px 0;
  font-weight: 600;
}

.category-hint {
  margin-top: 8px;
  color: #909399;
  font-size: 13px;
}

.category-hint i {
  color: #409EFF;
  margin-right: 4px;
}

.subtitle {
  font-size: 16px;
  color: #909399;
  margin: 0;
}

/* 精选轮播大图 */
.featured-carousel-section {
  margin-bottom: 40px;
}

.carousel-container {
  position: relative;
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 10px 40px rgba(0,0,0,0.15);
}

.carousel-slide {
  position: relative;
  width: 100%;
  height: 400px;
  display: none;
  cursor: pointer;
}

.carousel-slide.active {
  display: block;
}

.carousel-slide img,
.carousel-slide video {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.video-play-btn {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 80px;
  height: 80px;
  background: rgba(255,255,255,0.9);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s;
  box-shadow: 0 4px 20px rgba(0,0,0,0.3);
}

.video-play-btn:hover {
  transform: translate(-50%, -50%) scale(1.1);
  background: white;
}

.video-play-btn i {
  font-size: 36px;
  color: #409EFF;
  margin-left: 5px;
}

.slide-overlay {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 40px;
  background: linear-gradient(transparent, rgba(0,0,0,0.8));
  color: white;
}

.slide-badge {
  display: inline-block;
  padding: 6px 16px;
  background: #409EFF;
  border-radius: 20px;
  font-size: 13px;
  margin-bottom: 15px;
}

.slide-title {
  font-size: 28px;
  font-weight: 600;
  margin: 0 0 10px 0;
}

.slide-author {
  font-size: 15px;
  opacity: 0.9;
  margin: 0 0 10px 0;
}

.slide-desc {
  font-size: 14px;
  opacity: 0.8;
  margin: 0;
  line-height: 1.6;
  max-width: 600px;
}

/* 轮播指示器 */
.carousel-indicators {
  position: absolute;
  bottom: 20px;
  right: 40px;
  display: flex;
  gap: 8px;
}

.carousel-indicators span {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: rgba(255,255,255,0.4);
  cursor: pointer;
  transition: all 0.3s;
}

.carousel-indicators span.active {
  background: white;
  width: 30px;
  border-radius: 5px;
}

/* 轮播箭头 */
.carousel-arrow {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  width: 44px;
  height: 44px;
  background: rgba(255,255,255,0.2);
  backdrop-filter: blur(10px);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  color: white;
  font-size: 20px;
  transition: all 0.3s;
}

.carousel-arrow:hover {
  background: rgba(255,255,255,0.35);
}

.carousel-prev {
  left: 20px;
}

.carousel-next {
  right: 20px;
}

/* 分类浏览 */
.category-section {
  margin-bottom: 50px;
  background: white;
  border-radius: 16px;
  padding: 30px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
}

.section-header {
  margin-bottom: 25px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 20px;
  font-weight: 600;
  color: #303133;
}

.section-title i {
  color: #409EFF;
  font-size: 22px;
}

.category-tabs {
  display: flex;
  gap: 12px;
  margin-bottom: 30px;
  padding-bottom: 20px;
  border-bottom: 2px solid #f0f2f5;
}

.category-tab {
  padding: 10px 24px;
  background: #f5f7fa;
  border-radius: 25px;
  font-size: 15px;
  color: #606266;
  cursor: pointer;
  transition: all 0.3s;
  display: flex;
  align-items: center;
  gap: 8px;
  font-weight: 500;
}

.category-tab:hover {
  background: #ecf5ff;
  color: #409EFF;
}

.category-tab.active {
  background: linear-gradient(135deg, #409EFF, #66b1ff);
  color: white;
  box-shadow: 0 4px 15px rgba(64,158,255,0.3);
}

.tab-count {
  background: rgba(255,255,255,0.3);
  padding: 2px 10px;
  border-radius: 12px;
  font-size: 13px;
  font-weight: 600;
}

.category-tab:not(.active) .tab-count {
  background: rgba(64,158,255,0.1);
  color: #409EFF;
}

/* 分类作品列表 */
.works-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}

.work-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(0,0,0,0.06);
  cursor: pointer;
  transition: all 0.3s;
  border: 2px solid #f5f7fa;
}

.work-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0,0,0,0.1);
  border-color: #409EFF;
}

.work-cover {
  position: relative;
  height: 160px;
  overflow: hidden;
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
  width: 50px;
  height: 50px;
  background: rgba(255,255,255,0.9);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s;
  box-shadow: 0 2px 10px rgba(0,0,0,0.2);
  z-index: 10;
}

.work-video-play-btn:hover {
  transform: translate(-50%, -50%) scale(1.1);
  background: white;
}

.work-video-play-btn i {
  font-size: 22px;
  color: #409EFF;
  margin-left: 3px;
}

.work-badge {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 4px 10px;
  background: rgba(102, 126, 234, 0.9);
  color: white;
  border-radius: 10px;
  font-size: 11px;
}

.work-content {
  padding: 15px;
}

.work-title {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 8px 0;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.work-meta {
  font-size: 13px;
  color: #909399;
  margin: 0;
}

.empty-category {
  text-align: center;
  padding: 60px 20px;
  color: #909399;
  font-size: 15px;
}

.empty-category i {
  font-size: 60px;
  margin-bottom: 16px;
  display: block;
  color: #c0c4cc;
}

/* 响应式 */
@media (max-width: 1100px) {
  .works-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 900px) {
  .category-tabs {
    flex-wrap: wrap;
  }
  .category-tab {
    padding: 8px 18px;
    font-size: 14px;
  }
  .works-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 600px) {
  .carousel-slide {
    height: 280px;
  }
  .slide-overlay {
    padding: 20px;
  }
  .slide-title {
    font-size: 20px;
  }
  .category-section {
    padding: 20px;
  }
  .works-grid {
    grid-template-columns: 1fr;
  }
}

/* 我的上传样式 */
.loading-container,
.empty-container {
  text-align: center;
  padding: 60px 20px;
  color: #909399;
  font-size: 16px;
}

.empty-container i {
  font-size: 60px;
  margin-bottom: 16px;
  display: block;
}

.my-uploads-list {
  max-height: 500px;
  overflow-y: auto;
}

.my-upload-item {
  border: 1px solid #ebeef5;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 16px;
  background: #fafafa;
  transition: all 0.3s;
}

.my-upload-item:hover {
  border-color: #c0c4cc;
  background: white;
  box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}

.upload-item-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
}

.upload-title {
  margin: 0;
  font-size: 18px;
  color: #303133;
  font-weight: 600;
}

.upload-item-info {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 8px 20px;
  margin-bottom: 12px;
}

.info-row {
  font-size: 14px;
  color: #606266;
}

.info-row .label {
  color: #909399;
  margin-right: 8px;
}

.upload-item-desc {
  padding-top: 12px;
  border-top: 1px solid #ebeef5;
  font-size: 14px;
  color: #606266;
  line-height: 1.6;
}

.upload-item-desc .label {
  color: #909399;
  margin-right: 8px;
}

@media (max-width: 600px) {
  .carousel-slide {
    height: 280px;
  }
  .slide-overlay {
    padding: 20px;
  }
  .slide-title {
    font-size: 20px;
  }
  .category-quick-item {
    flex: 0 0 calc(50% - 8px);
  }
  .latest-grid {
    grid-template-columns: 1fr;
  }
}
</style>