<template>
  <div class="login-page">
    <div class="login-card">
      <div class="login-header">
        <i class="el-icon-cpu"></i>
        <h2>面向能力画像的个性化课程学习系统</h2>
        <p>欢迎回来，请登录您的账号</p>
      </div>

      <el-form
        ref="loginForm"
        :model="form"
        :rules="rules"
        label-position="top"
        @submit.native.prevent="handleLogin"
      >
        <el-form-item label="用户名" prop="username">
          <el-input
            v-model="form.username"
            placeholder="请输入用户名"
            prefix-icon="el-icon-user"
          />
        </el-form-item>

        <el-form-item label="密码" prop="password">
          <el-input
            v-model="form.password"
            type="password"
            placeholder="请输入密码"
            prefix-icon="el-icon-lock"
            show-password
          />
        </el-form-item>

        <el-form-item>
          <el-button
            type="primary"
            :loading="loading"
            class="login-btn"
            native-type="submit"
          >
            登录
          </el-button>
        </el-form-item>

        <div class="login-footer">
          <span>还没有账号？</span>
          <el-button type="text" @click="$router.push('/forgot-password')">忘记密码</el-button>
          <span class="footer-divider">|</span>
          <el-button type="text" @click="$router.push('/register')">立即注册</el-button>
        </div>
      </el-form>
    </div>
  </div>
</template>

<script>
import { mapActions } from 'vuex'

export default {
  name: 'Login',
  data() {
    return {
      form: {
        username: '',
        password: ''
      },
      rules: {
        username: [
          { required: true, message: '请输入用户名', trigger: 'blur' }
        ],
        password: [
          { required: true, message: '请输入密码', trigger: 'blur' }
        ]
      },
      loading: false
    }
  },
  methods: {
    ...mapActions(['login']),
    async handleLogin() {
      const valid = await this.$refs.loginForm.validate().catch(() => false)
      if (!valid) return

      this.loading = true
      try {
        const res = await this.login(this.form)
        if (res.code === 200) {
          this.$message.success('登录成功')
          if (res.data.needBindEmail) {
            localStorage.setItem('needBindEmail', '1')
          } else {
            localStorage.removeItem('needBindEmail')
          }
          const redirect = res.data.needBindEmail
            ? '/bind-email-required?redirect=' + encodeURIComponent(this.$route.query.redirect || '/')
            : (this.$route.query.redirect || '/')
          this.$router.push(redirect)
        } else {
          this.$message.error(res.message || '登录失败')
        }
      } catch (error) {
        this.$message.error('登录失败，请稍后重试')
      } finally {
        this.loading = false
      }
    }
  }
}
</script>

<style scoped>
.login-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-card {
  width: min(460px, calc(100vw - 40px));
  padding: 30px 32px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  box-sizing: border-box;
}

.login-header {
  text-align: center;
  margin-bottom: 22px;
}

.login-header i {
  font-size: 38px;
  color: #667eea;
}

.login-header h2 {
  margin: 10px 0 8px;
  color: #303133;
  font-size: 21px;
  line-height: 1.35;
  white-space: normal;
  word-break: keep-all;
  overflow-wrap: normal;
}

.login-header p {
  color: #909399;
  font-size: 13px;
}

.login-btn {
  width: 100%;
  height: 38px;
  font-size: 15px;
}

.login-footer {
  text-align: center;
  color: #909399;
  font-size: 14px;
}

.footer-divider {
  margin: 0 8px;
  color: #dcdfe6;
}
</style>





