<template>
  <div class="bind-page">
    <section class="bind-panel">
      <div class="panel-header">
        <i class="el-icon-message"></i>
        <h2>绑定QQ邮箱</h2>
        <p>首次登录需要先绑定邮箱，用于之后找回密码和接收验证码。</p>
      </div>

      <el-alert
        v-if="user"
        :title="`当前账号：${user.username}`"
        type="info"
        show-icon
        :closable="false"
      />

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
        class="bind-form"
        @submit.native.prevent="submit"
      >
        <el-form-item label="QQ邮箱" prop="email">
          <el-input
            v-model="form.email"
            placeholder="请输入QQ邮箱，例如 123456@qq.com"
            prefix-icon="el-icon-message"
            @keyup.enter.native="submit"
          />
        </el-form-item>

        <el-button
          type="primary"
          class="submit-btn"
          :loading="loading"
          native-type="submit"
        >
          完成绑定
        </el-button>
      </el-form>

      <el-button type="text" class="logout-btn" @click="logout">
        退出登录
      </el-button>
    </section>
  </div>
</template>

<script>
import api from '@/api'
import { needBindEmail } from '@/utils/emailBinding'

export default {
  name: 'BindEmailRequired',
  data() {
    return {
      loading: false,
      form: {
        email: ''
      },
      rules: {
        email: [
          { required: true, message: '请输入QQ邮箱', trigger: 'blur' },
          { pattern: /^[A-Za-z0-9._-]+@qq\.com$/, message: '请输入有效的QQ邮箱', trigger: 'blur' }
        ]
      }
    }
  },
  computed: {
    user() {
      const userStr = localStorage.getItem('user')
      return userStr ? JSON.parse(userStr) : null
    }
  },
  created() {
    if (!localStorage.getItem('token')) {
      this.$router.replace('/login')
      return
    }

    if (!needBindEmail(this.user)) {
      this.$router.replace('/')
    }
  },
  methods: {
    async submit() {
      const valid = await this.$refs.formRef.validate().catch(() => false)
      if (!valid) return

      this.loading = true
      try {
        const res = await api.auth.bindEmail({ email: this.form.email })
        if (res.code === 200) {
          if (res.data) {
            localStorage.setItem('user', JSON.stringify({
              ...res.data,
              needBindEmail: false
            }))
          localStorage.removeItem('needBindEmail')
          }
          this.$message.success(res.message || 'QQ邮箱绑定成功')
          const redirect = this.$route.query.redirect || '/'
          this.$router.replace(redirect)
        } else {
          this.$message.error(res.message || 'QQ邮箱绑定失败')
        }
      } catch (error) {
        this.$message.error('QQ邮箱绑定失败，请稍后重试')
      } finally {
        this.loading = false
      }
    },
    logout() {
      localStorage.removeItem('token')
      localStorage.removeItem('user')
      this.$router.replace('/login')
    }
  }
}
</script>

<style scoped>
.bind-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
  background: linear-gradient(135deg, #eef4ff 0%, #f7fbf8 50%, #fff7ed 100%);
}

.bind-panel {
  width: 420px;
  max-width: 100%;
  padding: 36px;
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 16px 48px rgba(43, 67, 108, 0.16);
}

.panel-header {
  text-align: center;
  margin-bottom: 24px;
}

.panel-header i {
  font-size: 44px;
  color: #409eff;
}

.panel-header h2 {
  margin: 14px 0 8px;
  color: #303133;
  font-size: 24px;
}

.panel-header p {
  margin: 0;
  color: #606266;
  line-height: 1.6;
  font-size: 14px;
}

.bind-form {
  margin-top: 22px;
}

.submit-btn {
  width: 100%;
  height: 42px;
}

.logout-btn {
  display: block;
  margin: 18px auto 0;
}
</style>

