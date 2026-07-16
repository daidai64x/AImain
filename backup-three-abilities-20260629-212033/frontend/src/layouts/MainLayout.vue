<template>
  <div class="main-layout">
    <header class="top-header">
      <div class="logo-area">
        <i class="el-icon-cpu"></i>
        <span class="logo-text">AI智能体学习系统</span>
        <el-dropdown class="course-dropdown" trigger="click" @command="handleCourseChange">
          <span class="course-name">
            {{ selectedCourse }} 课程
            <i class="el-icon-arrow-down"></i>
          </span>
          <el-dropdown-menu slot="dropdown">
            <el-dropdown-item
              v-for="course in courseOptions"
              :key="course"
              :command="course"
              :class="{ active: selectedCourse === course }"
            >
              {{ course }} 课程
            </el-dropdown-item>
          </el-dropdown-menu>
        </el-dropdown>
      </div>
      
      <div class="ability-nav">
        <div
          v-for="(item, index) in abilityNav"
          :key="index"
          class="ability-item"
          :class="{ active: activeAbility === index }"
          @click="handleAbilityClick(item, index)"
        >
          <i :class="item.icon"></i>
          <span>{{ item.name }}</span>
        </div>
      </div>

      <div class="header-right">
        <template v-if="isLoggedIn">
          <el-dropdown @command="handleCommand">
            <span class="user-info">
              <i class="el-icon-user-solid"></i>
              {{ user.username }}
              <i class="el-icon-arrow-down"></i>
            </span>
            <el-dropdown-menu slot="dropdown">
              <el-dropdown-item command="progress">
                <i class="el-icon-data-line"></i> 学习进度
              </el-dropdown-item>
              <el-dropdown-item command="changePassword">
                <i class="el-icon-lock"></i> 修改密码
              </el-dropdown-item>
              <el-dropdown-item command="bindEmail">
                <i class="el-icon-message"></i> 绑定QQ邮箱
              </el-dropdown-item>
              <el-dropdown-item command="logout" divided>
                <i class="el-icon-switch-button"></i> 退出登录
              </el-dropdown-item>
            </el-dropdown-menu>
          </el-dropdown>
        </template>
        <template v-else>
          <el-button type="primary" size="small" @click="$router.push('/login')">
            登录
          </el-button>
          <el-button size="small" @click="$router.push('/register')">
            注册
          </el-button>
        </template>
      </div>
    </header>

    <div class="main-container">
      <aside class="sidebar">
        <div class="sidebar-section">
          <div class="section-title">
            <i class="el-icon-menu"></i>
            学习导航
          </div>
          <div class="nav-list">
            <div class="nav-item" :class="{ active: $route.path === '/' }" @click="goHome">
              <i class="el-icon-s-home"></i>
              <span>首页</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path === '/roadmap' }" @click="goRoadmap">
              <i class="el-icon-guide"></i>
              <span>学习路线</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/resources') }" @click="goResources">
              <i class="el-icon-document"></i>
              <span>课程PPT</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/tech') }" @click="goTech">
              <i class="el-icon-star-on"></i>
              <span>前沿技术</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path === '/wechat' }" @click="goWechat">
              <i class="el-icon-chat-dot-round"></i>
              <span>微信公众号</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/competition') }" @click="goCompetition">
              <i class="el-icon-trophy"></i>
              <span>学科竞赛</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/showcase') }" @click="goShowcase">
              <i class="el-icon-medal"></i>
              <span>优秀作品展示</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/ability-cluster') }" @click="goAbilityCluster">
              <i class="el-icon-pie-chart"></i>
              <span>能力聚类</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/recommendation') }" @click="goRecommendation">
              <i class="el-icon-s-opportunity"></i>
              <span>个性化推荐</span>
            </div>
          </div>
        </div>

        <div class="sidebar-section">
          <div class="section-title">
            <i class="el-icon-bell"></i>
            快捷入口
          </div>
          <div class="nav-list">
            <div class="nav-item" :class="{ active: $route.path.startsWith('/announcements') }" @click="$router.push('/announcements')">
              <i class="el-icon-bell"></i>
              <span>课程公告</span>
            </div>
            <div class="nav-item" :class="{ active: $route.path === '/progress' }" @click="goProgress">
              <i class="el-icon-data-line"></i>
              <span>学习进度</span>
              <el-tag v-if="!isLoggedIn" size="mini" type="warning">需登录</el-tag>
            </div>
            <div class="nav-item" :class="{ active: $route.path.startsWith('/quiz') }" @click="goQuizzes">
              <i class="el-icon-edit-outline"></i>
              <span>在线测验</span>
              <el-tag v-if="!isLoggedIn" size="mini" type="warning">需登录</el-tag>
            </div>
          </div>
        </div>

        <div class="sidebar-footer" v-if="isLoggedIn && user && user.role === 1">
          <el-button type="danger" plain size="small" @click="$router.push('/admin')">
            <i class="el-icon-setting"></i> 管理后台
          </el-button>
        </div>
      </aside>

      <main class="content-area">
        <router-view />
      </main>
    </div>

    <el-dialog
      title="AI课程助教"
      :visible.sync="chatBotVisible"
      width="500px"
      :append-to-body="true"
      custom-class="chat-dialog"
    >
      <ChatBot v-if="chatBotVisible" />
    </el-dialog>

    <el-dialog
      title="修改密码"
      :visible.sync="passwordDialogVisible"
      width="420px"
      :append-to-body="true"
      @closed="resetPasswordForm"
    >
      <el-form
        ref="passwordFormRef"
        :model="passwordForm"
        :rules="passwordRules"
        label-position="top"
      >
        <el-form-item label="原密码" prop="oldPassword">
          <el-input
            v-model="passwordForm.oldPassword"
            type="password"
            placeholder="请输入原密码"
            prefix-icon="el-icon-lock"
            show-password
          />
        </el-form-item>
        <el-form-item label="新密码" prop="newPassword">
          <el-input
            v-model="passwordForm.newPassword"
            type="password"
            placeholder="请输入新密码"
            prefix-icon="el-icon-key"
            show-password
          />
        </el-form-item>
        <el-form-item label="确认新密码" prop="confirmPassword">
          <el-input
            v-model="passwordForm.confirmPassword"
            type="password"
            placeholder="请再次输入新密码"
            prefix-icon="el-icon-key"
            show-password
            @keyup.enter.native="submitPasswordChange"
          />
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="passwordDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="passwordLoading" @click="submitPasswordChange">
          保存
        </el-button>
      </span>
    </el-dialog>

    <el-dialog
      title="绑定QQ邮箱"
      :visible.sync="emailDialogVisible"
      width="420px"
      :append-to-body="true"
      @closed="resetEmailForm"
    >
      <el-form
        ref="emailFormRef"
        :model="emailForm"
        :rules="emailRules"
        label-position="top"
      >
        <el-form-item label="QQ邮箱" prop="email">
          <el-input
            v-model="emailForm.email"
            placeholder="请输入QQ邮箱，例如 123456@qq.com"
            prefix-icon="el-icon-message"
            @keyup.enter.native="submitEmailBind"
          />
        </el-form-item>
      </el-form>
      <span slot="footer" class="dialog-footer">
        <el-button @click="emailDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="emailLoading" @click="submitEmailBind">
          保存
        </el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import ChatBot from '@/components/ChatBot.vue'
import api from '@/api'

export default {
  name: 'MainLayout',
  components: {
    ChatBot
  },
  data() {
    const validateConfirmPassword = (rule, value, callback) => {
      if (value !== this.passwordForm.newPassword) {
        callback(new Error('两次输入的新密码不一致'))
        return
      }
      callback()
    }

    return {
      activeAbility: null,
      selectedCourse: '《人工智能导论》',
      courseOptions: ['《人工智能导论》', '《机器学习》'],
      chatBotVisible: false,
      emailDialogVisible: false,
      emailLoading: false,
      passwordDialogVisible: false,
      passwordLoading: false,
      emailForm: {
        email: ''
      },
      passwordForm: {
        oldPassword: '',
        newPassword: '',
        confirmPassword: ''
      },
      emailRules: {
        email: [
          { required: true, message: '请输入QQ邮箱', trigger: 'blur' },
          { pattern: /^[A-Za-z0-9._-]+@qq\.com$/, message: '请输入有效的QQ邮箱', trigger: 'blur' }
        ]
      },
      passwordRules: {
        oldPassword: [
          { required: true, message: '请输入原密码', trigger: 'blur' }
        ],
        newPassword: [
          { required: true, message: '请输入新密码', trigger: 'blur' },
          { min: 6, max: 20, message: '密码长度在 6 到 20 个字符之间', trigger: 'blur' }
        ],
        confirmPassword: [
          { required: true, message: '请再次输入新密码', trigger: 'blur' },
          { validator: validateConfirmPassword, trigger: 'blur' }
        ]
      },
      abilityNav: [
        { name: '专业知识能力', icon: 'el-icon-reading', categoryId: 1 },
        { name: '实践应用能力', icon: 'el-icon-s-tools', categoryId: 2 },
        { name: '高阶创新能力', icon: 'el-icon-s-promotion', categoryId: 3 },
        { name: '算法建模能力', icon: 'el-icon-s-custom', categoryId: 4 },
        { name: 'AI应用能力', icon: 'el-icon-cpu', categoryId: 5 },
        { name: 'AI安全与伦理', icon: 'el-icon-warning', categoryId: 6 }
      ]
    }
  },
  computed: {
    isLoggedIn() {
      return !!localStorage.getItem('token')
    },
    user() {
      const userStr = localStorage.getItem('user')
      return userStr ? JSON.parse(userStr) : null
    }
  },
  methods: {
    handleCourseChange(course) {
      if (course === this.selectedCourse) return
      this.selectedCourse = course
      this.$message.success(`已切换到${course}课程`)
    },
    handleAbilityClick(item, index) {
      this.activeAbility = index
      const target = { path: `/ability/${item.categoryId}` }

      if (!this.isLoggedIn) {
        this.$message.warning('请先登录')
        this.$router.push({
          path: '/login',
          query: {
            redirect: this.$router.resolve(target).route.fullPath
          }
        })
        return
      }

      this.$router.push(target)
    },
    goToAbility() {
      if (!this.isLoggedIn) {
        this.$message.warning('请先登录')
        this.$router.push('/login?redirect=/ability/1')
        return
      }
      this.$router.push('/ability/1')
    },
    goProgress() {
      if (!this.isLoggedIn) {
        this.$message.warning('请先登录')
        this.$router.push('/login?redirect=/progress')
        return
      }
      this.$router.push('/progress')
    },
    goQuizzes() {
      if (!this.isLoggedIn) {
        this.$message.warning('请先登录')
        this.$router.push('/login?redirect=/quizzes')
        return
      }
      this.$router.push('/quizzes')
    },
    goHome() {
      this.activeAbility = null
      this.$router.push('/')
    },
    goRoadmap() {
      this.activeAbility = null
      this.$router.push('/roadmap')
    },
    goResources() {
      this.activeAbility = null
      this.$router.push('/resources')
    },
    goTech() {
      this.activeAbility = null
      this.$router.push('/tech')
    },
    goWechat() {
      this.activeAbility = null
      this.$router.push('/wechat')
    },
    goCompetition() {
      this.activeAbility = null
      this.$router.push('/competition')
    },
    goShowcase() {
      this.activeAbility = null
      this.$router.push('/showcase')
    },
    goAbilityCluster() {
      this.activeAbility = null
      this.$router.push('/ability-cluster')
    },
    goRecommendation() {
      this.activeAbility = null
      this.$router.push('/recommendation')
    },
    handleCommand(command) {
      if (command === 'logout') {
        localStorage.removeItem('token')
        localStorage.removeItem('user')
        localStorage.removeItem('needBindEmail')
        this.$message.success('已退出登录')
        this.$router.push('/login')
      } else if (command === 'progress') {
        this.$router.push('/progress')
      } else if (command === 'changePassword') {
        this.passwordDialogVisible = true
      } else if (command === 'bindEmail') {
        this.emailForm.email = this.user?.email || ''
        this.emailDialogVisible = true
      }
    },
    resetEmailForm() {
      this.emailForm = {
        email: this.user?.email || ''
      }
      this.emailLoading = false
      this.$nextTick(() => {
        if (this.$refs.emailFormRef) {
          this.$refs.emailFormRef.clearValidate()
        }
      })
    },
    async submitEmailBind() {
      const valid = await this.$refs.emailFormRef.validate().catch(() => false)
      if (!valid) return

      this.emailLoading = true
      try {
        const res = await api.auth.bindEmail({
          email: this.emailForm.email
        })
        if (res.code === 200) {
          this.$message.success(res.message || 'QQ邮箱绑定成功')
          if (res.data) {
            localStorage.setItem('user', JSON.stringify({
              ...res.data,
              needBindEmail: false
            }))
            localStorage.removeItem('needBindEmail')
          }
          this.emailDialogVisible = false
        } else {
          this.$message.error(res.message || 'QQ邮箱绑定失败')
        }
      } catch (error) {
        this.$message.error('QQ邮箱绑定失败，请稍后重试')
      } finally {
        this.emailLoading = false
      }
    },
    resetPasswordForm() {
      this.passwordForm = {
        oldPassword: '',
        newPassword: '',
        confirmPassword: ''
      }
      this.passwordLoading = false
      this.$nextTick(() => {
        if (this.$refs.passwordFormRef) {
          this.$refs.passwordFormRef.clearValidate()
        }
      })
    },
    async submitPasswordChange() {
      const valid = await this.$refs.passwordFormRef.validate().catch(() => false)
      if (!valid) return

      this.passwordLoading = true
      try {
        const res = await api.auth.changePassword({
          oldPassword: this.passwordForm.oldPassword,
          newPassword: this.passwordForm.newPassword
        })
        if (res.code === 200) {
          this.$message.success(res.message || '密码修改成功')
          this.passwordDialogVisible = false
        } else {
          this.$message.error(res.message || '密码修改失败')
        }
      } catch (error) {
        this.$message.error('密码修改失败，请稍后重试')
      } finally {
        this.passwordLoading = false
      }
    }
  }
}
</script>

<style scoped>
.main-layout {
  height: 100%;
  display: flex;
  flex-direction: column;
  background: #f0f2f5;
}

.top-header {
  height: 60px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
  position: relative;
  z-index: 100;
}

.logo-area {
  display: flex;
  align-items: center;
  gap: 12px;
}

.logo-area .el-icon-cpu {
  font-size: 28px;
  color: white;
}

.logo-text {
  font-size: 20px;
  font-weight: bold;
  color: white;
}

.course-dropdown {
  margin-left: 12px;
  padding-left: 12px;
  border-left: 1px solid rgba(255, 255, 255, 0.3);
}

.course-name {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  color: rgba(255, 255, 255, 0.8);
  cursor: pointer;
  line-height: 32px;
}

.course-name:hover {
  color: #fff;
}

.course-name i {
  font-size: 12px;
}

.ability-nav {
  display: flex;
  gap: 8px;
}

.ability-item {
  padding: 8px 16px;
  border-radius: 20px;
  color: white;
  display: flex;
  align-items: center;
  gap: 6px;
  cursor: pointer;
  transition: all 0.3s;
  font-size: 13px;
}

.ability-item:hover {
  background: rgba(255, 255, 255, 0.2);
}

.ability-item.active {
  background: rgba(255, 255, 255, 0.3);
  font-weight: bold;
  transform: scale(1.05);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.ability-item i {
  font-size: 14px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.user-info {
  color: white;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 6px;
}

.main-container {
  flex: 1;
  display: flex;
  overflow: hidden;
}

.sidebar {
  width: 220px;
  background: white;
  box-shadow: 2px 0 8px rgba(0, 0, 0, 0.05);
  display: flex;
  flex-direction: column;
  overflow-y: auto;
}

.sidebar-section {
  padding: 16px;
  border-bottom: 1px solid #f0f0f0;
}

.section-title {
  font-size: 14px;
  font-weight: bold;
  color: #303133;
  margin-bottom: 12px;
  display: flex;
  align-items: center;
  gap: 6px;
}

.section-title i {
  color: #667eea;
}

.nav-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 16px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
  color: #606266;
}

.nav-item:hover {
  background: #f0f2f5;
  color: #667eea;
}

.nav-item.active {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.nav-item i {
  font-size: 18px;
}

.nav-item span {
  flex: 1;
}

.sidebar-footer {
  padding: 16px;
  margin-top: auto;
  border-top: 1px solid #f0f0f0;
}

.content-area {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
}

.wechat-qr {
  text-align: center;
  padding: 20px;
}

.qr-placeholder {
  border: 2px dashed #dcdfe6;
  border-radius: 8px;
  padding: 40px;
}

.qr-placeholder i {
  font-size: 60px;
  color: #909399;
}

.qr-placeholder p {
  margin: 10px 0 0 0;
  color: #303133;
}

.qr-placeholder .sub-text {
  font-size: 12px;
  color: #909399;
}
</style>

<style>
.chat-dialog .el-dialog__body {
  padding: 0;
  height: 500px;
}
</style>





