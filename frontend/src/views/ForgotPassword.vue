<template>
  <div class="forgot-page">
    <div class="forgot-card">
      <div class="forgot-header">
        <i class="el-icon-message"></i>
        <h2>找回密码</h2>
        <p>通过已绑定的QQ邮箱接收验证码</p>
      </div>

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
      >
        <el-form-item label="学号" prop="username">
          <el-input
            v-model="form.username"
            placeholder="请输入学号"
            prefix-icon="el-icon-user"
          />
        </el-form-item>

        <el-form-item label="验证码" prop="code">
          <div class="code-row">
            <el-input
              v-model="form.code"
              placeholder="请输入邮箱验证码"
              prefix-icon="el-icon-key"
            />
            <el-button
              type="primary"
              plain
              :loading="codeLoading"
              :disabled="countdown > 0"
              @click="sendCode"
            >
              {{ countdown > 0 ? countdown + 's' : '获取验证码' }}
            </el-button>
          </div>
        </el-form-item>

        <el-form-item label="新密码" prop="newPassword">
          <el-input
            v-model="form.newPassword"
            type="password"
            placeholder="请输入新密码"
            prefix-icon="el-icon-lock"
            show-password
          />
        </el-form-item>

        <el-form-item label="确认新密码" prop="confirmPassword">
          <el-input
            v-model="form.confirmPassword"
            type="password"
            placeholder="请再次输入新密码"
            prefix-icon="el-icon-lock"
            show-password
            @keyup.enter.native="resetPassword"
          />
        </el-form-item>

        <el-button
          type="primary"
          class="reset-btn"
          :loading="resetLoading"
          @click="resetPassword"
        >
          重置密码
        </el-button>
      </el-form>

      <div class="forgot-footer">
        <el-button type="text" @click="$router.push('/login')">返回登录</el-button>
      </div>
    </div>
  </div>
</template>

<script>
import api from '@/api'

export default {
  name: 'ForgotPassword',
  data() {
    const validateConfirmPassword = (rule, value, callback) => {
      if (value !== this.form.newPassword) {
        callback(new Error('两次输入的新密码不一致'))
        return
      }
      callback()
    }

    return {
      codeLoading: false,
      resetLoading: false,
      countdown: 0,
      timer: null,
      form: {
        username: '',
        code: '',
        newPassword: '',
        confirmPassword: ''
      },
      rules: {
        username: [
          { required: true, message: '请输入学号', trigger: 'blur' }
        ],
        code: [
          { required: true, message: '请输入验证码', trigger: 'blur' },
          { len: 6, message: '验证码为6位数字', trigger: 'blur' }
        ],
        newPassword: [
          { required: true, message: '请输入新密码', trigger: 'blur' },
          { min: 6, max: 20, message: '密码长度在 6 到 20 个字符之间', trigger: 'blur' }
        ],
        confirmPassword: [
          { required: true, message: '请再次输入新密码', trigger: 'blur' },
          { validator: validateConfirmPassword, trigger: 'blur' }
        ]
      }
    }
  },
  beforeDestroy() {
    if (this.timer) {
      clearInterval(this.timer)
    }
  },
  methods: {
    async sendCode() {
      const valid = await new Promise(resolve => {
        this.$refs.formRef.validateField('username', error => {
          resolve(!error)
        })
      })
      if (!valid) return

      this.codeLoading = true
      try {
        const res = await api.auth.sendPasswordCode({ username: this.form.username })
        if (res.code === 200) {
          this.$message.success(res.message || '验证码已发送')
          this.startCountdown()
        } else {
          this.$message.error(res.message || '验证码发送失败')
        }
      } catch (error) {
        this.$message.error('验证码发送失败，请稍后重试')
      } finally {
        this.codeLoading = false
      }
    },
    async resetPassword() {
      const valid = await this.$refs.formRef.validate().catch(() => false)
      if (!valid) return

      this.resetLoading = true
      try {
        const res = await api.auth.resetPassword({
          username: this.form.username,
          code: this.form.code,
          newPassword: this.form.newPassword
        })
        if (res.code === 200) {
          this.$message.success(res.message || '密码重置成功')
          this.$router.push('/login')
        } else {
          this.$message.error(res.message || '密码重置失败')
        }
      } catch (error) {
        this.$message.error('密码重置失败，请稍后重试')
      } finally {
        this.resetLoading = false
      }
    },
    startCountdown() {
      this.countdown = 60
      if (this.timer) {
        clearInterval(this.timer)
      }
      this.timer = setInterval(() => {
        this.countdown -= 1
        if (this.countdown <= 0) {
          clearInterval(this.timer)
          this.timer = null
        }
      }, 1000)
    }
  }
}
</script>

<style scoped>
.forgot-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.forgot-card {
  width: 420px;
  padding: 40px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
}

.forgot-header {
  text-align: center;
  margin-bottom: 30px;
}

.forgot-header i {
  font-size: 48px;
  color: #667eea;
}

.forgot-header h2 {
  margin: 15px 0 10px;
  color: #303133;
}

.forgot-header p {
  color: #909399;
  font-size: 14px;
}

.code-row {
  display: grid;
  grid-template-columns: 1fr 120px;
  gap: 10px;
}

.reset-btn {
  width: 100%;
  height: 42px;
  font-size: 16px;
}

.forgot-footer {
  margin-top: 16px;
  text-align: center;
}
</style>
