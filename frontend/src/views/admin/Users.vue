<template>
  <div class="admin-users">
    <h2 class="page-title">用户管理</h2>

    <div class="toolbar">
      <el-input
        v-model="searchKeyword"
        placeholder="搜索用户名或邮箱"
        class="search-input"
        @keyup.enter.native="loadUsers"
      >
        <el-button slot="append" icon="el-icon-search" @click="loadUsers"></el-button>
      </el-input>

      <div class="toolbar-actions">
        <el-button icon="el-icon-download" @click="downloadTemplate">
          下载模板
        </el-button>
        <el-upload
          action=""
          :auto-upload="false"
          :show-file-list="false"
          accept=".xlsx"
          :on-change="handleImportFile"
        >
          <el-button type="primary" icon="el-icon-upload2" :loading="importing">
            导入 Excel
          </el-button>
        </el-upload>
      </div>
    </div>

    <el-table :data="users" v-loading="loading" stripe>
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="username" label="用户名" />
      <el-table-column prop="email" label="邮箱" />
      <el-table-column prop="role" label="角色" width="100">
        <template slot-scope="scope">
          <el-tag :type="scope.row.role === 1 ? 'danger' : 'success'">
            {{ scope.row.role === 1 ? '管理员' : '学生' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="status" label="状态" width="100">
        <template slot-scope="scope">
          <el-tag :type="scope.row.status === 1 ? 'success' : 'danger'">
            {{ scope.row.status === 1 ? '正常' : '禁用' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column prop="createTime" label="注册时间" width="180">
        <template slot-scope="scope">
          {{ formatDate(scope.row.createTime) }}
        </template>
      </el-table-column>
      <el-table-column label="操作" width="120">
        <template slot-scope="scope">
          <el-button
            v-if="scope.row.role !== 1"
            :type="scope.row.status === 1 ? 'danger' : 'success'"
            size="small"
            @click="toggleStatus(scope.row)"
          >
            {{ scope.row.status === 1 ? '禁用' : '启用' }}
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-pagination
      :current-page="currentPage"
      :page-size="pageSize"
      :total="total"
      layout="total, prev, pager, next"
      @current-change="handlePageChange"
      class="pagination"
    />

    <el-dialog
      title="导入结果"
      :visible.sync="importResultVisible"
      width="680px"
    >
      <div v-if="importResult" class="import-summary">
        <el-alert
          :title="`总行数：${importResult.totalCount}，成功：${importResult.successCount}，失败：${importResult.failedCount}`"
          :type="importResult.failedCount > 0 ? 'warning' : 'success'"
          show-icon
          :closable="false"
        />

        <el-table
          v-if="importResult.errors && importResult.errors.length"
          :data="importResult.errors"
          size="small"
          class="error-table"
          max-height="320"
        >
          <el-table-column prop="rowNumber" label="行号" width="80" />
          <el-table-column prop="username" label="用户名" width="180" />
          <el-table-column prop="message" label="失败原因" />
        </el-table>
      </div>
      <span slot="footer">
        <el-button type="primary" @click="importResultVisible = false">确定</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'

export default {
  name: 'AdminUsers',
  data() {
    return {
      loading: false,
      importing: false,
      users: [],
      currentPage: 1,
      pageSize: 10,
      total: 0,
      searchKeyword: '',
      importResult: null,
      importResultVisible: false
    }
  },
  mounted() {
    this.loadUsers()
  },
  methods: {
    async loadUsers() {
      this.loading = true
      try {
        const res = await api.admin.getUsers(this.currentPage, this.pageSize, this.searchKeyword)
        if (res.code === 200) {
          this.users = res.data.records
          this.total = res.data.total
        }
      } catch (error) {
        console.error('加载用户失败:', error)
      } finally {
        this.loading = false
      }
    },
    async downloadTemplate() {
      try {
        // 模板接口返回的是 Excel 二进制文件，不是普通 JSON，所以这里按 Blob 下载。
        const blob = await api.admin.downloadUserImportTemplate()
        const url = window.URL.createObjectURL(blob)
        const link = document.createElement('a')
        link.href = url
        link.download = '用户导入模板.xlsx'
        document.body.appendChild(link)
        link.click()
        document.body.removeChild(link)
        window.URL.revokeObjectURL(url)
      } catch (error) {
        this.$message.error('模板下载失败')
      }
    },
    async handleImportFile(file) {
      const rawFile = file.raw
      if (!rawFile) return

      // 后端只解析 .xlsx 文件，前端先拦截明显不符合要求的文件。
      if (!rawFile.name.toLowerCase().endsWith('.xlsx')) {
        this.$message.error('只支持上传 .xlsx 文件')
        return
      }
      if (rawFile.size <= 0) {
        this.$message.error('文件不能为空')
        return
      }

      const formData = new FormData()
      formData.append('file', rawFile)

      this.importing = true
      try {
        // Excel 文件上传需要使用 multipart/form-data，后端会返回逐行导入统计结果。
        const res = await api.admin.importUsers(formData)
        if (res.code === 200) {
          this.importResult = res.data
          this.importResultVisible = true
          this.$message.success('导入完成')
          this.currentPage = 1
          this.loadUsers()
        } else {
          this.$message.error(res.message || '导入失败')
        }
      } catch (error) {
        this.$message.error('导入失败')
      } finally {
        this.importing = false
      }
    },
    handlePageChange(page) {
      this.currentPage = page
      this.loadUsers()
    },
    async toggleStatus(user) {
      const newStatus = user.status === 1 ? 0 : 1
      const action = newStatus === 0 ? '禁用' : '启用'
      try {
        await this.$confirm(`确定要${action}用户 "${user.username}" 吗？`, '提示', {
          type: 'warning'
        })
        const res = await api.admin.updateUserStatus(user.id, newStatus)
        if (res.code === 200) {
          this.$message.success(`${action}成功`)
          this.loadUsers()
        }
      } catch (error) {
        if (error !== 'cancel') {
          this.$message.error('操作失败')
        }
      }
    },
    formatDate(dateStr) {
      if (!dateStr) return ''
      const date = new Date(dateStr)
      return date.toLocaleDateString('zh-CN', {
        year: 'numeric',
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit'
      })
    }
  }
}
</script>

<style scoped>
.admin-users {
  max-width: 1200px;
}

.page-title {
  margin: 0 0 20px;
  font-size: 24px;
  color: #303133;
}

.toolbar {
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.search-input {
  width: 300px;
}

.toolbar-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.pagination {
  margin-top: 20px;
  text-align: right;
}

.import-summary {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.error-table {
  width: 100%;
}
</style>
