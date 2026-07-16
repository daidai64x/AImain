<template>
  <div class="student-upload-container">
    <el-card class="upload-card">
      <template #header>
        <div class="card-header">
          <span>上传我的作品</span>
          <el-button @click="goMyUploads" type="text">我的上传记录</el-button>
        </div>
      </template>
      
      <el-form :model="form" label-width="100px" @submit.native.prevent>
        <el-form-item label="作品类别" prop="categoryName">
          <el-select v-model="form.categoryName" placeholder="请选择作品类别" style="width: 100%" @change="onCategoryChange">
            <el-option label="视频作品" value="视频作品" />
            <el-option label="图片海报" value="图片海报" />
            <el-option label="PPT汇报" value="PPT汇报" />
            <el-option label="Word文档" value="Word文档" />
            <el-option label="程序源码" value="程序源码" />
            <el-option label="仿真演示" value="仿真演示" />
          </el-select>
          <div class="error-tip" v-if="errors.categoryName">{{ errors.categoryName }}</div>
        </el-form-item>

        <el-form-item label="作品标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入作品标题" maxlength="20" show-word-limit />
          <div class="error-tip" v-if="errors.title">{{ errors.title }}</div>
        </el-form-item>

        <el-form-item label="作者姓名" prop="author">
          <el-input v-model="form.author" placeholder="请输入你的姓名" maxlength="8" show-word-limit />
          <div class="error-tip" v-if="errors.author">{{ errors.author }}</div>
        </el-form-item>

        <el-form-item label="学号" prop="studentNo">
          <el-input v-model="form.studentNo" placeholder="请输入10位数字学号" maxlength="10" />
          <div class="error-tip" v-if="errors.studentNo">{{ errors.studentNo }}</div>
        </el-form-item>

        <el-form-item label="班级" prop="className">
          <el-input v-model="form.className" placeholder="例如：人工智能23级1班" />
          <div class="error-tip" v-if="errors.className">{{ errors.className }}</div>
        </el-form-item>

        <el-form-item label="作品简介" prop="description">
          <el-input v-model="form.description" type="textarea" :rows="4" placeholder="请简要描述你的作品内容、创新点和实现方法" />
          <div class="error-tip" v-if="errors.description">{{ errors.description }}</div>
        </el-form-item>

        <el-form-item label="上传文件" prop="file">
          <el-upload
            ref="uploadRef"
            :action="''"
            :auto-upload="false"
            :limit="1"
            :on-change="handleFileChange"
            :file-list="fileList"
            drag
            :accept="form.categoryName ? allowedExtMap[form.categoryName] : ''"
          >
            <el-icon class="el-icon--upload"><upload-filled /></el-icon>
            <div class="el-upload__text">
              将文件拖到此处，或<em>点击上传</em>
            </div>
            <template #tip>
              <div class="el-upload__tip">
                <span v-if="form.categoryName">当前类别允许上传格式: {{ allowedExtText }}</span>
                <span v-else>请先选择作品类别</span>
              </div>
            </template>
          </el-upload>
          <div class="error-tip" v-if="errors.file">{{ errors.file }}</div>
        </el-form-item>

        <el-form-item>
          <div class="submit-tip">
            ⚠️ 作品提交后将进入审核流程，审核通过后将在优秀作品展示页面展示。
          </div>
        </el-form-item>

        <el-form-item>
          <el-button type="primary" native-type="button" @click="submitWork($event)" :loading="submitting" style="width:100%">提交作品</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </div>
</template>

<script>
import { UploadFilled } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'

export default {
  name: 'StudentUploadWork',
  components: { UploadFilled },
  data() {
    return {
      form: {
        categoryName: '',
        title: '',
        author: '',
        studentNo: '',
        className: '',
        description: ''
      },
      errors: {},
      fileList: [],
      selectedFile: null,
      submitting: false,
      allowedExtMap: {
        '视频作品': '.mp4,.webm,.ogg,.mov',
        '图片海报': '.jpg,.jpeg,.png,.gif',
        'PPT汇报': '.ppt,.pptx',
        'Word文档': '.doc,.docx,.pdf',
        '程序源码': '.zip,.rar,.7z',
        '仿真演示': '.html,.htm,.zip,.rar'
      }
    }
  },
  computed: {
    allowedExtText() {
      if (!this.form.categoryName) return ''
      return this.allowedExtMap[this.form.categoryName] || ''
    }
  },
  methods: {
    onCategoryChange() {
      this.selectedFile = null
      this.fileList = []
    },
    handleFileChange(file) {
      this.selectedFile = file.raw
    },
    validate() {
      this.errors = {}
      let valid = true
      
      if (!this.form.categoryName) {
        this.errors.categoryName = '请选择作品类别'
        valid = false
      }
      
      if (!this.form.title || this.form.title.length > 20) {
        this.errors.title = '请输入作品标题，不超过20字'
        valid = false
      }
      
      if (!this.form.author || this.form.author.length > 8) {
        this.errors.author = '请输入作者姓名，不超过8字'
        valid = false
      }
      
      if (!/^\d{10}$/.test(this.form.studentNo)) {
        this.errors.studentNo = '请输入10位数字的学号'
        valid = false
      }
      
      if (!this.form.className) {
        this.errors.className = '请输入班级，格式如：人工智能23级1班'
        valid = false
      }
      
      if (!this.form.description) {
        this.errors.description = '请填写作品简介'
        valid = false
      }
      
      if (!this.selectedFile) {
        this.errors.file = '请选择要上传的文件'
        valid = false
      } else {
        const fileName = this.selectedFile.name
        const ext = '.' + fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase()
        const allowedExts = this.allowedExtMap[this.form.categoryName]
        if (!allowedExts || !allowedExts.toLowerCase().includes(ext)) {
          this.errors.file = `文件类型不匹配！当前类别不允许上传${ext}格式`
          valid = false
        }
      }
      
      return valid
    },
    async submitWork(event) {
      if (event) {
        event.preventDefault()
        event.stopPropagation()
      }
      
      if (!this.validate()) {
        ElMessage.error('请检查表单填写')
        return
      }
      
      this.submitting = true
      try {
        const formData = new FormData()
        formData.append('title', this.form.title)
        formData.append('author', this.form.author)
        formData.append('studentNo', this.form.studentNo)
        formData.append('className', this.form.className)
        formData.append('categoryName', this.form.categoryName)
        formData.append('description', this.form.description)
        formData.append('file', this.selectedFile)
        
        const res = await this.$http.showcase.studentUploadWork(formData)
        if (res.code === 200) {
          ElMessage.success(res.msg)
          this.resetForm()
        } else {
          ElMessage.error(res.msg || '上传失败')
        }
      } catch (e) {
        ElMessage.error('上传失败')
      } finally {
        this.submitting = false
      }
    },
    resetForm() {
      this.form = { categoryName: '', title: '', author: '', studentNo: '', className: '', description: '' }
      this.errors = {}
      this.fileList = []
      this.selectedFile = null
    },
    goMyUploads() {
      this.$router.push('/my-uploads')
    }
  }
}
</script>

<style scoped>
.student-upload-container {
  max-width: 700px;
  margin: 30px auto;
  padding: 20px;
}
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 18px;
  font-weight: bold;
}
.error-tip {
  color: #f56c6c;
  font-size: 12px;
  margin-top: 5px;
}
.submit-tip {
  color: #e6a23c;
  padding: 12px 16px;
  background-color: #fdf6ec;
  border-radius: 4px;
  box-sizing: border-box;
  width: 100% !important;
  max-width: 100% !important;
  overflow: hidden;
  word-break: break-all;
  text-align: left;
}
</style>
