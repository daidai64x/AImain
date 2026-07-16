<template>
  <section class="discussion-section">
    <!-- 主区域：左侧内容 + 右侧边栏 -->
    <div class="discussion-layout">
      <!-- 左侧主区域 -->
      <div class="discussion-main">
        <!-- 过滤工具栏 -->
        <div class="discuss-toolbar">
          <el-button class="btn-green" icon="el-icon-plus" size="small" @click="scrollToEditor">
            新建话题
          </el-button>
          <div class="toolbar-filters">
            <el-select v-model="sortType" size="small" placeholder="全部" class="sort-select">
              <el-option label="全部话题" value="all"></el-option>
              <el-option label="最新发布" value="time"></el-option>
              <el-option label="最多回复" value="reply"></el-option>
            </el-select>
            <el-input
              v-model="searchKeyword"
              placeholder="搜索话题"
              size="small"
              prefix-icon="el-icon-search"
              clearable
              class="search-input"
              @input="handleSearch"
              @clear="handleSearch"
            ></el-input>
          </div>
        </div>

        <!-- 话题列表 -->
        <div class="topic-list-area">
          <div class="topic-list-header">
            <h4>全部</h4>
            <span class="topic-count">共 {{ filteredTopics.length }} 条话题</span>
          </div>

          <div v-loading="topicLoading" class="topic-list">
            <template v-if="filteredTopics.length > 0">
              <div
                v-for="topic in displayTopics"
                :key="topic.id"
                class="topic-card"
                @click="openTopicDetail(topic)"
              >
                <div class="topic-card-header">
                  <span class="topic-title">{{ topic.title }}</span>
                  <span class="topic-meta">
                    <i class="el-icon-user"></i> {{ topic.authorName || '匿名用户' }}
                    <i class="el-icon-time"></i> {{ formatTime(topic.createTime) }}
                  </span>
                </div>
                <p class="topic-summary">{{ stripHtml(topic.content).substring(0, 120) }}...</p>
                <div class="topic-card-footer">
                  <span class="topic-stat"><i class="el-icon-view"></i> {{ topic.viewCount || 0 }}</span>
                  <span class="topic-stat"><i class="el-icon-chat-dot-round"></i> {{ topic.replyCount || 0 }}</span>
                </div>
              </div>
            </template>
            <el-empty v-else-if="!topicLoading" description="本版块还没有话题，快来发布一个吧～">
              <el-button class="btn-green" size="small" @click="scrollToEditor">立即发布</el-button>
            </el-empty>
          </div>
        </div>

        <!-- 新建话题区域 -->
        <div ref="editorArea" class="new-topic-area">
          <div class="new-topic-header">
            <h3>新建话题</h3>
            <el-link type="info" :underline="false" @click="collapseEditor" v-if="!editorCollapsed">
              <i class="el-icon-arrow-up"></i> 全部收起
            </el-link>
          </div>
          <div v-show="!editorCollapsed" class="new-topic-form">
            <div class="form-row topic-title-row">
              <span class="form-label">发布给：</span>
              <span class="form-category">{{ categoryName }}</span>
            </div>
            <el-input
              v-model="newTopic.title"
              placeholder="请输入标题"
              class="topic-title-input"
              maxlength="200"
              show-word-limit
            ></el-input>
            <div class="editor-wrapper">
              <Toolbar :editor="editorRef" :defaultConfig="toolbarConfig" mode="simple" class="editor-toolbar" />
              <Editor
                v-model="newTopic.contentHtml"
                :defaultConfig="editorConfig"
                mode="simple"
                class="editor-content"
                @onCreated="handleEditorCreated"
              />
            </div>
            <div class="form-actions">
              <span class="form-agree">
                发表话题即表示您已阅读并接受
                <el-link type="primary" :underline="false">《用户协议》</el-link>
                ，请遵守协议
              </span>
              <el-button
                class="btn-green"
                round
                :loading="submitting"
                :disabled="!canSubmit"
                @click="handleSubmitTopic"
              >发布</el-button>
            </div>
          </div>
        </div>
      </div>

      <!-- 右侧边栏 -->
      <aside class="discussion-sidebar">
        <div class="sidebar-card">
          <h4>我的（讨论）</h4>
          <ul class="sidebar-menu">
            <li :class="{ active: myTab === 'published' }" @click="switchMyTab('published')">
              <i class="el-icon-document"></i>
              <span>我发布的</span>
              <b>{{ myStats.publishedCount }}</b>
            </li>
            <li :class="{ active: myTab === 'replied' }" @click="switchMyTab('replied')">
              <i class="el-icon-chat-dot-round"></i>
              <span>我回复的</span>
              <b>{{ myStats.repliedCount }}</b>
            </li>
            <li :class="{ active: myTab === 'repliedToMe' }" @click="switchMyTab('repliedToMe')">
              <i class="el-icon-bell"></i>
              <span>回答我的</span>
              <b>{{ myStats.repliedToMeCount }}</b>
            </li>
          </ul>
        </div>

        <!-- 我的列表（侧边栏展开） -->
        <div v-if="myTab !== null" class="sidebar-card my-list-card">
          <div class="my-list-header">
            <span>{{ myTabTitle }}</span>
            <el-link type="info" :underline="false" @click="myTab = null"><i class="el-icon-close"></i></el-link>
          </div>
          <div v-loading="myListLoading" class="my-list-body">
            <template v-if="myListItems.length > 0">
              <div v-for="item in myListItems" :key="item.id" class="my-list-item" @click="openMyItem(item)">
                <p class="my-item-title">{{ item.title || stripHtml(item.content).substring(0, 50) }}</p>
                <span class="my-item-time">{{ formatTime(item.createTime) }}</span>
              </div>
            </template>
            <el-empty v-else-if="!myListLoading" description="暂无数据" :image-size="60"></el-empty>
          </div>
        </div>
      </aside>
    </div>

    <!-- 话题详情弹窗 -->
    <el-dialog
      :visible.sync="detailDialogVisible"
      :title="currentTopic ? currentTopic.title : ''"
      width="720px"
      custom-class="topic-detail-dialog"
      @close="closeDetailDialog"
    >
      <div v-if="currentTopic" class="topic-detail-body">
        <div class="detail-meta">
          <span><i class="el-icon-user"></i> {{ currentTopic.authorName || '匿名用户' }}</span>
          <span><i class="el-icon-time"></i> {{ formatTime(currentTopic.createTime) }}</span>
          <span><i class="el-icon-view"></i> {{ currentTopic.viewCount || 0 }} 次浏览</span>
        </div>
        <div class="detail-content" v-html="currentTopic.content"></div>

        <el-divider content-position="left">全部回复 ({{ replies.length }})</el-divider>

        <div class="reply-list">
          <div v-for="reply in replies" :key="reply.id" class="reply-item">
            <div class="reply-header">
              <span class="reply-author">{{ reply.authorName || '匿名用户' }}</span>
              <span class="reply-time">{{ formatTime(reply.createTime) }}</span>
              <el-link
                v-if="isLoggedIn && reply.userId !== currentUserId"
                type="primary"
                :underline="false"
                class="reply-btn"
                @click="startReplyTo(reply)"
              >回复</el-link>
            </div>
            <p class="reply-content" v-html="reply.content"></p>
          </div>
          <el-empty v-if="!replyLoading && replies.length === 0" description="暂无回复，快来抢沙发吧～" :image-size="80"></el-empty>
        </div>

        <!-- 回复输入框 -->
        <div v-if="isLoggedIn" class="reply-form">
          <div v-if="replyingTo" class="replying-hint">
            正在回复 {{ replyingTo.authorName || '该用户' }}
            <el-link type="danger" :underline="false" @click="cancelReplyTo">取消</el-link>
          </div>
          <el-input
            v-model="replyContent"
            type="textarea"
            :rows="3"
            placeholder="写下你的回复..."
            maxlength="2000"
            show-word-limit
          ></el-input>
          <div class="reply-form-actions">
            <el-button size="small" @click="replyContent = ''">清空</el-button>
            <el-button class="btn-green" size="small" :loading="replySubmitting" :disabled="!replyContent.trim()" @click="submitReply">发表回复</el-button>
          </div>
        </div>
        <div v-else class="login-hint">
          <p>登录后即可参与讨论</p>
          <el-button class="btn-green" size="small" @click="$router.push('/login')">去登录</el-button>
        </div>
      </div>
    </el-dialog>
  </section>
</template>

<script>
import '@wangeditor/editor/dist/css/style.css'
import { Editor, Toolbar } from '@wangeditor/editor-for-vue'
import api from '@/api'

export default {
  name: 'DiscussionSection',
  components: { Editor, Toolbar },
  props: {
    categoryId: {
      type: Number,
      required: true
    },
    categoryName: {
      type: String,
      default: ''
    }
  },
  data() {
    return {
      // 编辑器相关
      editorRef: null,
      toolbarConfig: {
        excludeKeys: [
          'fullScreen', 'group-video'
        ]
      },
      editorConfig: {
        placeholder: '请输入话题正文...',
        MENU_CONF: {}
      },

      // 数据
      topics: [],
      filteredTopics: [],
      displayTopics: [],
      topicLoading: false,

      // 新建话题
      newTopic: {
        title: '',
        contentHtml: ''
      },
      submitting: false,
      editorCollapsed: false,

      // 搜索和过滤
      searchKeyword: '',
      sortType: 'all',

      // 话题详情
      detailDialogVisible: false,
      currentTopic: null,
      replies: [],
      replyLoading: false,

      // 回复
      replyContent: '',
      replySubmitting: false,
      replyingTo: null,

      // 我的讨论
      myTab: null,
      myListItems: [],
      myListLoading: false,
      myStats: {
        publishedCount: 0,
        repliedCount: 0,
        repliedToMeCount: 0
      }
    }
  },
  computed: {
    isLoggedIn() {
      return !!localStorage.getItem('token')
    },
    currentUserId() {
      try {
        const user = JSON.parse(localStorage.getItem('user') || '{}')
        return user.id
      } catch {
        return null
      }
    },
    canSubmit() {
      const hasTitle = this.newTopic.title && this.newTopic.title.trim().length >= 2
      const hasContent = this.newTopic.contentHtml && this.stripHtml(this.newTopic.contentHtml).trim().length >= 2
      return hasTitle && hasContent
    },
    myTabTitle() {
      const map = { published: '我发布的', replied: '我回复的', repliedToMe: '回答我的' }
      return map[this.myTab] || ''
    }
  },
  created() {
    this.loadTopics()
    if (this.isLoggedIn) {
      this.loadMyDiscussions()
    }
  },
  beforeDestroy() {
    if (this.editorRef) {
      this.editorRef.destroy()
    }
  },
  methods: {
    handleEditorCreated(editor) {
      this.editorRef = editor
    },

    scrollToEditor() {
      this.editorCollapsed = false
      this.$nextTick(() => {
        const el = this.$refs.editorArea
        if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' })
      })
    },

    collapseEditor() {
      this.editorCollapsed = true
    },

    async loadTopics() {
      this.topicLoading = true
      try {
        const res = await api.discussion.getTopics(this.categoryId)
        this.topics = res.data || []
        this.applyFilter()
      } catch (e) {
        console.error('加载话题失败:', e)
        this.topics = []
        this.filteredTopics = []
      } finally {
        this.topicLoading = false
      }
    },

    applyFilter() {
      let list = [...this.topics]

      // 关键词过滤
      if (this.searchKeyword.trim()) {
        const kw = this.searchKeyword.toLowerCase().trim()
        list = list.filter(t =>
          t.title.toLowerCase().includes(kw) ||
          (t.content && t.content.toLowerCase().includes(kw))
        )
      }

      // 排序
      if (this.sortType === 'time') {
        list.sort((a, b) => new Date(b.createTime || b.lastReplyTime) - new Date(a.createTime || a.lastReplyTime))
      } else if (this.sortType === 'reply') {
        list.sort((a, b) => (b.replyCount || 0) - (a.replyCount || 0))
      }

      this.filteredTopics = list
      this.displayTopics = list
    },

    handleSearch() {
      this.applyFilter()
    },

    async handleSubmitTopic() {
      if (!this.isLoggedIn) {
        this.$message.warning('请先登录后再发布话题')
        this.$router.push('/login')
        return
      }
      if (!this.canSubmit) {
        this.$message.warning('请填写标题和正文内容')
        return
      }

      this.submitting = true
      try {
        await api.discussion.createTopic({
          categoryId: this.categoryId,
          title: this.newTopic.title.trim(),
          content: this.newTopic.contentHtml
        })
        this.$message.success('话题发布成功')
        this.newTopic = { title: '', contentHtml: '' }
        if (this.editorRef) {
          this.editorRef.clear()
        }
        this.loadTopics()
        if (this.isLoggedIn) {
          this.loadMyDiscussions()
        }
      } catch (e) {
        this.$message.error(e.response?.data?.message || '发布失败，请重试')
      } finally {
        this.submitting = false
      }
    },

    async openTopicDetail(topic) {
      this.currentTopic = topic
      this.detailDialogVisible = true
      this.replyLoading = true
      try {
        const res = await api.discussion.getReplies(topic.id)
        this.replies = res.data || []
      } catch (e) {
        console.error('加载回复失败:', e)
        this.replies = []
      } finally {
        this.replyLoading = false
      }
    },

    closeDetailDialog() {
      this.currentTopic = null
      this.replies = []
      this.replyContent = ''
      this.replyingTo = null
    },

    startReplyTo(reply) {
      this.replyingTo = reply
      this.replyContent = `@${reply.authorName || '用户'} `
    },

    cancelReplyTo() {
      this.replyingTo = null
      this.replyContent = ''
    },

    async submitReply() {
      if (!this.replyContent.trim()) return

      this.replySubmitting = true
      try {
        await api.discussion.createReply({
          topicId: this.currentTopic.id,
          content: this.replyContent,
          parentId: this.replyingTo ? this.replyingTo.id : undefined,
          replyToUserId: this.replyingTo ? this.replyingTo.userId : undefined
        })
        this.$message.success('回复成功')
        this.replyContent = ''
        this.replyingTo = null
        // 刷新回复列表
        const res = await api.discussion.getReplies(this.currentTopic.id)
        this.replies = res.data || []
        // 更新当前话题的回复数
        this.currentTopic.replyCount = (this.currentTopic.replyCount || 0) + 1
      } catch (e) {
        this.$message.error(e.response?.data?.message || '回复失败，请重试')
      } finally {
        this.replySubmitting = false
      }
    },

    async loadMyDiscussions() {
      try {
        const res = await api.discussion.getMyDiscussions()
        const data = res.data || {}
        this.myStats = {
          publishedCount: (data.myTopics || []).length,
          repliedCount: (data.myReplies || []).length,
          repliedToMeCount: (data.repliedToMe || []).length
        }
      } catch (e) {
        console.error('加载我的讨论失败:', e)
      }
    },

    async switchMyTab(tab) {
      if (this.myTab === tab) {
        this.myTab = null
        return
      }
      this.myTab = tab
      this.myListLoading = true
      try {
        const res = await api.discussion.getMyDiscussions()
        const data = res.data || {}
        switch (tab) {
          case 'published':
            this.myListItems = data.myTopics || []
            break
          case 'replied':
            this.myListItems = data.myReplies || []
            break
          case 'repliedToMe':
            this.myListItems = data.repliedToMe || []
            break
        }
      } catch (e) {
        this.myListItems = []
      } finally {
        this.myListLoading = false
      }
    },

    openMyItem(item) {
      if (item.topicId) {
        // 是回复，需要先找到对应的话题
        this.openTopicDetail({ id: item.topicId, title: '话题详情' })
      } else {
        // 是话题
        this.openTopicDetail(item)
      }
    },

    formatTime(timeStr) {
      if (!timeStr) return ''
      const date = new Date(timeStr)
      const now = new Date()
      const diff = now - date

      if (diff < 60000) return '刚刚'
      if (diff < 3600000) return Math.floor(diff / 60000) + ' 分钟前'
      if (diff < 86400000) return Math.floor(diff / 3600000) + ' 小时前'
      if (diff < 604800000) return Math.floor(diff / 86400000) + ' 天前'

      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      return `${y}-${m}-${d}`
    },

    stripHtml(html) {
      if (!html) return ''
      return html.replace(/<[^>]+>/g, '').replace(/&nbsp;/g, ' ').trim()
    }
  }
}
</script>

<style scoped>
/* 绿色渐变按钮 */
.btn-green {
  background: linear-gradient(135deg, #10b981, #34d399) !important;
  border-color: #10b981 !important;
  color: #fff !important;
  transition: all 0.25s !important;
}
.btn-green:hover,
.btn-green:focus {
  background: linear-gradient(135deg, #059669, #10b981) !important;
  border-color: #059669 !important;
  box-shadow: 0 4px 14px rgba(16, 185, 129, 0.35) !important;
}
.btn-green:active {
  background: linear-gradient(135deg, #047857, #059669) !important;
  border-color: #047857 !important;
}
.btn-green.is-disabled,
.btn-green.is-disabled:hover,
.btn-green.is-disabled:focus {
  background: linear-gradient(135deg, #a7f3d0, #6ee7b7) !important;
  border-color: #a7f3d0 !important;
  color: #fff !important;
  opacity: 0.7 !important;
  box-shadow: none !important;
}
.btn-green.is-loading {
  background: linear-gradient(135deg, #10b981, #34d399) !important;
  border-color: #10b981 !important;
  opacity: 0.8 !important;
}

.discussion-section {
  margin-top: 24px;
}

.discussion-layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 280px;
  gap: 22px;
}

/* ===== 左侧主区域 ===== */
.discussion-main {
  min-width: 0;
}

/* 工具栏 */
.discuss-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  padding: 12px 16px;
  background: #fff;
  border-radius: 12px;
  border: 1px solid #e4edf8;
}

.toolbar-filters {
  display: flex;
  align-items: center;
  gap: 10px;
}

.sort-select {
  width: 120px;
}

.search-input {
  width: 220px;
}

/* 话题列表区 */
.topic-list-area {
  background: #fff;
  border-radius: 12px;
  border: 1px solid #e4edf8;
  padding: 20px;
  margin-bottom: 20px;
}

.topic-list-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  padding-bottom: 12px;
  border-bottom: 1px solid #f0f2f5;
}

.topic-list-header h4 {
  margin: 0;
  font-size: 17px;
  color: #17233d;
}

.topic-count {
  font-size: 13px;
  color: #909399;
}

/* 话题卡片 */
.topic-card {
  padding: 16px;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  margin-bottom: 12px;
  cursor: pointer;
  transition: all 0.2s;
  background: #fafbfc;
}

.topic-card:hover {
  border-color: #409EFF;
  box-shadow: 0 4px 16px rgba(64, 158, 255, 0.1);
  transform: translateY(-1px);
}

.topic-card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
}

.topic-title {
  font-size: 15px;
  font-weight: 600;
  color: #17233d;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 400px;
}

.topic-meta {
  font-size: 12px;
  color: #b0b5c2;
  white-space: nowrap;
  display: flex;
  gap: 10px;
}

.topic-meta i {
  margin-right: 2px;
}

.topic-summary {
  font-size: 13px;
  color: #6b7890;
  line-height: 1.6;
  margin: 0 0 10px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.topic-card-footer {
  display: flex;
  gap: 16px;
}

.topic-stat {
  font-size: 12px;
  color: #909399;
}

.topic-stat i {
  margin-right: 3px;
}

/* ===== 新建话题区域 ===== */
.new-topic-area {
  background: #fff;
  border-radius: 12px;
  border: 1px solid #e4edf8;
  padding: 24px;
}

.new-topic-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 18px;
}

.new-topic-header h3 {
  margin: 0;
  font-size: 18px;
  color: #17233d;
}

.form-row {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 14px;
}

.form-label {
  font-size: 13px;
  color: #607086;
  white-space: nowrap;
}

.form-category {
  font-size: 13px;
  color: #409EFF;
  font-weight: 500;
}

.topic-title-input {
  margin-bottom: 14px;
}

.topic-title-input >>> .el-input__inner {
  border-radius: 8px;
  font-size: 14px;
}

/* wangeditor 样式适配 */
.editor-wrapper {
  border: 1px solid #dcdfe6;
  border-radius: 8px;
  overflow: hidden;
  margin-bottom: 14px;
}

.editor-toolbar {
  border-bottom: 1px solid #dcdfe6;
}

.editor-content {
  height: 240px;
  overflow-y: auto;
}

.editor-content >>> .w-e-text-container {
  height: 240px !important;
}

.editor-content >>> .w-e-text-placeholder {
  font-style: normal;
  color: #c0c4cc;
}

.form-actions {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.form-agree {
  font-size: 12px;
  color: #b0b5c2;
}

/* ===== 右侧边栏 ===== */
.discussion-sidebar {
  min-width: 0;
}

.sidebar-card {
  background: #fff;
  border-radius: 12px;
  border: 1px solid #e4edf8;
  padding: 18px;
  margin-bottom: 16px;
}

.sidebar-card h4 {
  margin: 0 0 14px;
  font-size: 16px;
  color: #17233d;
}

.sidebar-menu {
  list-style: none;
  margin: 0;
  padding: 0;
}

.sidebar-menu li {
  display: flex;
  align-items: center;
  padding: 10px 12px;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.18s;
  font-size: 14px;
  color: #53657d;
  margin-bottom: 4px;
}

.sidebar-menu li:hover {
  background: #f1f6ff;
  color: #409EFF;
}

.sidebar-menu li.active {
  background: #ecf5ff;
  color: #409EFF;
  font-weight: 500;
}

.sidebar-menu li i {
  margin-right: 8px;
  font-size: 16px;
}

.sidebar-menu li span {
  flex: 1;
}

.sidebar-menu li b {
  font-size: 12px;
  color: #909399;
  font-weight: normal;
}

.sidebar-menu li.active b {
  color: #409EFF;
}

/* 我的列表卡片 */
.my-list-card {
  max-height: 380px;
  display: flex;
  flex-direction: column;
}

.my-list-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
  font-size: 14px;
  font-weight: 500;
  color: #17233d;
}

.my-list-body {
  flex: 1;
  overflow-y: auto;
}

.my-list-item {
  padding: 10px 0;
  border-bottom: 1px solid #f5f6fa;
  cursor: pointer;
}

.my-list-item:last-child {
  border-bottom: none;
}

.my-item-title {
  margin: 0 0 4px;
  font-size: 13px;
  color: #3d485d;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.my-item-time {
  font-size: 11px;
  color: #b0b5c2;
}

/* ===== 话题详情弹窗 ===== */
.topic-detail-dialog >>> .el-dialog {
  border-radius: 14px;
}

.topic-detail-dialog >>> .el-dialog__header {
  padding: 18px 24px 12px;
  border-bottom: 1px solid #f0f2f5;
}

.topic-detail-dialog >>> .el-dialog__body {
  padding: 20px 24px;
}

.detail-meta {
  display: flex;
  gap: 20px;
  font-size: 13px;
  color: #909399;
  margin-bottom: 16px;
}

.detail-meta i {
  margin-right: 4px;
}

.detail-content {
  font-size: 14px;
  line-height: 1.8;
  color: #333;
  padding: 16px;
  background: #fafbfc;
  border-radius: 8px;
  margin-bottom: 20px;
  word-break: break-word;
}

.detail-content img {
  max-width: 100%;
  border-radius: 6px;
}

/* 回复列表 */
.reply-item {
  padding: 14px 16px;
  border: 1px solid #f0f2f5;
  border-radius: 8px;
  margin-bottom: 10px;
  background: #fff;
}

.reply-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 8px;
}

.reply-author {
  font-size: 13px;
  font-weight: 600;
  color: #409EFF;
}

.reply-time {
  font-size: 12px;
  color: #b0b5c2;
}

.reply-btn {
  margin-left: auto;
  font-size: 12px;
}

.reply-content {
  margin: 0;
  font-size: 14px;
  color: #444;
  line-height: 1.7;
  word-break: break-word;
}

/* 回复表单 */
.reply-form {
  margin-top: 20px;
  padding-top: 16px;
  border-top: 1px dashed #e4edf8;
}

.replying-hint {
  font-size: 12px;
  color: #E6A23C;
  margin-bottom: 8px;
}

.reply-form-actions {
  display: flex;
  justify-content: flex-end;
  gap: 8px;
  margin-top: 8px;
}

.login-hint {
  text-align: center;
  padding: 20px;
  color: #909399;
}

.login-hint p {
  margin: 0 0 10px;
}

/* 响应式 */
@media (max-width: 1024px) {
  .discussion-layout {
    grid-template-columns: 1fr;
  }

  .discussion-sidebar {
    order: -1;
  }

  .sidebar-menu {
    display: flex;
    flex-wrap: wrap;
    gap: 4px;
  }

  .sidebar-menu li {
    margin-bottom: 0;
    padding: 8px 12px;
  }

  .sidebar-card.my-list-card {
    display: none;
  }
}
</style>
