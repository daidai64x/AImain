<template>
  <div class="showcase-admin-page">
    <!-- ========== 第一部分：轮播作品管理 ========== -->
    <div class="section-block">
      <div class="page-header">
        <h2>
          <i class="el-icon-medal"></i>
          轮播作品管理
        </h2>
        <el-button type="primary" @click="openCarouselDialog()" :disabled="carouselWorks.length >= 5">
          <i class="el-icon-plus"></i> 添加轮播
        </el-button>
      </div>

      <!-- 轮播状态提示 -->
      <el-alert
        :title="`当前轮播作品：${carouselWorks.length}/5（最多展示5个）`"
        :type="carouselWorks.length >= 5 ? 'warning' : 'info'"
        :closable="false"
        show-icon
        style="margin-bottom: 20px"
      />

      <!-- 轮播作品列表 -->
      <el-table :data="carouselWorks" border v-loading="loading" size="small">
        <el-table-column type="index" label="序号" width="50" align="center" />
        <el-table-column label="预览" width="100" align="center">
          <template slot-scope="scope">
            <div class="preview-cell small">
              <img :src="scope.row.coverUrl" v-if="!scope.row.isVideo" class="preview-img">
              <video :src="scope.row.coverUrl" v-else class="preview-img" preload="metadata"></video>
              <div class="video-badge" v-if="scope.row.isVideo">
                <i class="el-icon-video-play"></i>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="title" label="作品标题" min-width="150" show-overflow-tooltip />
        <el-table-column prop="author" label="作者" width="80" />
        <el-table-column prop="categoryName" label="类别" width="90">
          <template slot-scope="scope">
            <el-tag size="mini">{{ scope.row.categoryName }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="sort" label="排序" width="100" align="center">
          <template slot-scope="scope">
            <el-input-number 
              v-model="scope.row.sort" 
              :min="1" 
              :max="5"
              size="mini"
              controls-position="right"
              style="width: 80px"
              @change="handleSortChange(scope.row)"
            />
          </template>
        </el-table-column>
        <el-table-column prop="status" label="状态" width="70" align="center">
          <template slot-scope="scope">
            <el-switch
              v-model="scope.row.status"
              :active-value="1"
              :inactive-value="0"
              @change="handleStatusChange(scope.row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="操作" width="120" align="center" fixed="right">
          <template slot-scope="scope">
            <el-button type="text" size="mini" @click="openCarouselDialog(scope.row)">编辑</el-button>
            <el-button type="text" size="mini" @click="viewDetail(scope.row)">预览</el-button>
            <el-button type="text" size="mini" style="color: #f56c6c" @click="handleDelete(scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <!-- ========== 第二部分：作品审核管理 ========== -->
    <div class="section-block">
      <div class="page-header">
        <h2>
          <i class="el-icon-s-check"></i>
          作品审核管理
        </h2>
        <div class="header-stats">
          <el-tag type="warning">待审核: {{ pendingWorks.length }}</el-tag>
          <el-tag type="success" style="margin-left: 10px">已通过: {{ approvedWorks.length }}</el-tag>
          <el-tag type="danger" style="margin-left: 10px">已打回: {{ rejectedWorks.length }}</el-tag>
        </div>
      </div>

      <!-- 审核状态标签页 -->
      <el-tabs v-model="activeReviewTab" type="border-card">
        <el-tab-pane label="待审核" name="pending">
          <el-badge :value="pendingWorks.length" slot="label" v-if="pendingWorks.length > 0">
            待审核
          </el-badge>
          <span slot="label" v-else>待审核</span>
          
          <el-table :data="pendingWorks" border v-loading="reviewLoading" size="small">
            <el-table-column prop="title" label="作品标题" />
            <el-table-column prop="author" label="作者" width="90" />
            <el-table-column prop="studentNo" label="学号" width="110" />
            <el-table-column prop="className" label="班级" width="140" />
            <el-table-column prop="categoryName" label="类别" width="100" />
            <el-table-column prop="description" label="作品简介" show-overflow-tooltip />
            <el-table-column prop="createTime" label="提交时间" width="160" />
            <el-table-column label="操作" width="280" align="center">
              <template #default="{ row }">
                <el-button size="small" type="primary" @click="previewPendingWork(row)">预览</el-button>
                <el-button size="small" type="success" @click="openApproveDialog(row)">审核通过</el-button>
                <el-button size="small" type="danger" @click="openRejectDialog(row)" style="margin-left:8px">打回</el-button>
              </template>
            </el-table-column>
          </el-table>
          <el-empty v-if="!reviewLoading && pendingWorks.length === 0" description="暂无待审核作品" />
        </el-tab-pane>

        <el-tab-pane label="已通过" name="approved">
          <el-table :data="approvedWorks" border v-loading="reviewLoading" size="small" v-if="approvedWorks.length > 0">
            <el-table-column type="index" label="序号" width="50" align="center" />
            <el-table-column prop="submitTime" label="提交时间" width="150" />
            <el-table-column prop="title" label="作品标题" min-width="150" show-overflow-tooltip />
            <el-table-column prop="author" label="作者" width="80" />
            <el-table-column prop="className" label="班级" width="120" />
            <el-table-column prop="categoryName" label="类别" width="90" />
            <el-table-column prop="fileName" label="文件名" min-width="150" show-overflow-tooltip />
            <el-table-column prop="reviewTime" label="审核时间" width="150" />
            <el-table-column label="操作" width="200" align="center" fixed="right">
                <template slot-scope="scope">
                  <el-button type="text" size="mini" @click="previewSubmission(scope.row)">预览</el-button>
                  <el-button type="text" size="mini" style="color: #67C23A" @click="moveWorkToShowcase(scope.row)">移入展示目录</el-button>
                  <el-button 
                    v-if="scope.row.isCarousel !== 1" 
                    type="text" 
                    size="mini" 
                    style="color: #409EFF" 
                    @click="toggleCarouselDirect(scope.row)">
                    加入轮播
                  </el-button>
                  <el-button 
                    v-else 
                    type="text" 
                    size="mini" 
                    style="color: #f56c6c" 
                    @click="toggleCarouselDirect(scope.row)">
                    取消轮播
                  </el-button>
                </template>
              </el-table-column>
          </el-table>
          <el-empty v-else description="暂无已通过作品" />
        </el-tab-pane>

        <el-tab-pane label="已打回" name="rejected">
          <el-table :data="rejectedWorks" border v-loading="reviewLoading" size="small" v-if="rejectedWorks.length > 0">
            <el-table-column type="index" label="序号" width="50" align="center" />
            <el-table-column prop="submitTime" label="提交时间" width="150" />
            <el-table-column prop="title" label="作品标题" min-width="150" show-overflow-tooltip />
            <el-table-column prop="author" label="作者" width="80" />
            <el-table-column prop="categoryName" label="类别" width="90" />
            <el-table-column prop="rejectReason" label="打回原因" min-width="150" show-overflow-tooltip />
            <el-table-column prop="reviewTime" label="审核时间" width="150" />
            <el-table-column label="操作" width="100" align="center" fixed="right">
              <template slot-scope="scope">
                <el-button type="text" size="mini" @click="previewSubmission(scope.row)">预览</el-button>
                <el-button type="text" size="mini" style="color: #f56c6c" @click="deleteRejected(scope.row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
          <el-empty v-else description="暂无已打回作品" />
        </el-tab-pane>
      </el-tabs>
    </div>

    <!-- ========== 第三部分：类别文件管理 ========== -->
    <div class="section-block">
      <div class="page-header">
        <h2>
          <i class="el-icon-folder"></i>
          类别文件管理
        </h2>
      </div>

      <!-- 类别标签导航 -->
      <div class="category-tabs">
        <div 
          v-for="cat in categories" 
          :key="cat.key"
          class="category-tab"
          :class="{ active: activeCategory === cat.key }"
          @click="switchCategory(cat)"
        >
          <i :class="cat.icon"></i>
          <span>{{ cat.name }}</span>
          <el-tag size="mini" type="info" class="file-count">{{ cat.fileCount || 0 }}</el-tag>
        </div>
      </div>

      <!-- 文件管理区域 -->
      <div class="file-management" v-loading="fileLoading">
        <div class="file-toolbar">
          <div class="toolbar-left">
            <h3>{{ currentCategoryName }}</h3>
            <span class="path-tip">路径: /showcase/{{ currentCategoryName }}/</span>
          </div>
          <div class="toolbar-right">
            <el-button type="primary" size="small" @click="openUploadDialog">
              <i class="el-icon-upload2"></i> 上传文件
            </el-button>
            <el-button size="small" @click="refreshFiles">
              <i class="el-icon-refresh"></i> 刷新
            </el-button>
          </div>
        </div>

        <!-- 文件列表 -->
        <el-table :data="categoryFiles" border size="small" v-if="categoryFiles.length > 0">
          <el-table-column type="index" label="序号" width="50" align="center" />
          <el-table-column label="文件名" min-width="200">
            <template slot-scope="scope">
              <div class="file-name-cell">
                <i :class="getFileIcon(scope.row)" class="file-icon"></i>
                <span>{{ scope.row.name }}</span>
              </div>
            </template>
          </el-table-column>
          <el-table-column label="类型" width="100" align="center">
            <template slot-scope="scope">
              <el-tag size="mini" :type="scope.row.isVideo ? 'danger' : 'info'">
                {{ scope.row.isVideo ? '视频' : getFileType(scope.row.name) }}
              </el-tag>
            </template>
          </el-table-column>
          <el-table-column label="大小" width="100" align="center">
            <template slot-scope="scope">
              {{ formatFileSize(scope.row.size) }}
            </template>
          </el-table-column>
          <el-table-column label="修改时间" width="150" align="center">
            <template slot-scope="scope">
              {{ scope.row.modifyTime || '-' }}
            </template>
          </el-table-column>
          <el-table-column label="操作" width="250" align="center" fixed="right">
            <template slot-scope="scope">
              <el-button type="text" size="mini" @click="previewFile(scope.row)">
                <i class="el-icon-view"></i> 预览
              </el-button>
              <el-button type="text" size="mini" @click="renameFile(scope.row)">
                <i class="el-icon-edit"></i> 重命名
              </el-button>
              <el-button 
                v-if="!isInCarouselById(scope.row)"
                type="text" 
                size="mini" 
                style="color: #67C23A" 
                @click="toggleCarouselDirect(scope.row)">
                <i class="el-icon-plus"></i> 加入轮播
              </el-button>
              <el-button 
                v-else 
                type="text" 
                size="mini" 
                style="color: #f56c6c" 
                @click="toggleCarouselDirect(scope.row)">
                <i class="el-icon-minus"></i> 取消轮播
              </el-button>
              <el-button type="text" size="mini" style="color: #f56c6c" @click="deleteFile(scope.row)">
                <i class="el-icon-delete"></i> 删除
              </el-button>
            </template>
          </el-table-column>
        </el-table>

        <!-- 空状态 -->
        <el-empty v-else description="暂无文件">
          <el-button type="primary" size="small" @click="openUploadDialog">上传文件</el-button>
        </el-empty>
      </div>
    </div>

    <!-- ========== 对话框 ========== -->
    <!-- 添加/编辑轮播对话框 -->
    <el-dialog :title="carouselDialogTitle" :visible.sync="carouselDialogVisible" width="600px">
      <el-form :model="carouselForm" :rules="carouselRules" ref="carouselForm" label-width="100px">
        <el-form-item label="作品标题" prop="title">
          <el-input v-model="carouselForm.title" placeholder="请输入作品标题" />
        </el-form-item>
        <el-form-item label="作者" prop="author">
          <el-input v-model="carouselForm.author" placeholder="请输入作者姓名" />
        </el-form-item>
        <el-form-item label="班级" prop="className">
          <el-input v-model="carouselForm.className" placeholder="例如：人工智能2301班" />
        </el-form-item>
        <el-form-item label="作品类别" prop="categoryName">
          <el-select v-model="carouselForm.categoryName" placeholder="请选择类别" style="width: 100%">
            <el-option v-for="cat in categories" :key="cat.key" :label="cat.name" :value="cat.name" />
          </el-select>
        </el-form-item>
        <el-form-item label="排序" prop="sort">
          <el-input-number v-model="carouselForm.sort" :min="1" :max="5" />
          <span class="form-tip">数字越小越靠前</span>
        </el-form-item>
        <el-form-item label="选择文件" prop="filePath">
          <el-input v-model="carouselForm.filePath" readonly placeholder="点击选择文件">
            <el-button slot="append" icon="el-icon-folder-opened" @click="openFileBrowser">浏览</el-button>
          </el-input>
        </el-form-item>
        <el-form-item label="作品简介" prop="description">
          <el-input v-model="carouselForm.description" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="是否启用">
          <el-switch v-model="carouselForm.status" :active-value="1" :inactive-value="0" />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="carouselDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitCarousel" :loading="submitting">确定</el-button>
      </div>
    </el-dialog>

    <!-- 文件浏览器对话框 -->
    <el-dialog title="选择文件" :visible.sync="fileBrowserVisible" width="700px">
      <div class="file-browser-dialog">
        <div class="browser-header">
          <el-breadcrumb separator="/">
            <el-breadcrumb-item>showcase</el-breadcrumb-item>
            <el-breadcrumb-item v-if="browserCategory">{{ browserCategory }}</el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        
        <div class="browser-body">
          <!-- 类别列表 -->
          <div class="category-grid" v-if="!browserCategory">
            <div 
              v-for="cat in categories" 
              :key="cat.key"
              class="category-card"
              @click="enterBrowserCategory(cat)"
            >
              <i :class="cat.icon"></i>
              <span>{{ cat.name }}</span>
            </div>
          </div>
          
          <!-- 文件列表 -->
          <div class="file-grid" v-else>
            <div 
              v-for="file in browserFiles" 
              :key="file.name"
              class="file-card"
              :class="{ selected: selectedBrowserFile === file.path }"
              @click="selectBrowserFile(file)"
            >
              <i :class="file.isVideo ? 'el-icon-video-play' : 'el-icon-document'"></i>
              <span class="file-name">{{ file.name }}</span>
            </div>
            <el-empty v-if="browserFiles.length === 0" description="该文件夹为空" />
          </div>
        </div>
      </div>
      <div slot="footer">
        <el-button @click="browserCategory = null" v-if="browserCategory">返回上级</el-button>
        <el-button @click="fileBrowserVisible = false">取消</el-button>
        <el-button type="primary" @click="confirmFileSelect" :disabled="!selectedBrowserFile">确定</el-button>
      </div>
    </el-dialog>

    <!-- 上传文件对话框 -->
    <el-dialog title="上传文件" :visible.sync="uploadDialogVisible" width="500px">
      <el-form :model="uploadForm" label-width="100px">
        <el-form-item label="上传位置">
          <el-input :value="currentCategoryName" disabled />
        </el-form-item>
        <el-form-item label="选择文件">
          <el-upload
            ref="upload"
            action="/api/showcase/upload"
            :data="{ category: activeCategory }"
            :auto-upload="false"
            :on-change="handleFileChange"
            :file-list="uploadFileList"
            drag
            style="width: 100%"
          >
            <i class="el-icon-upload"></i>
            <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
            <div class="el-upload__tip" slot="tip">支持各类作品文件，单个文件不超过500MB</div>
          </el-upload>
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="uploadDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitUpload" :loading="uploading">开始上传</el-button>
      </div>
    </el-dialog>

    <!-- 重命名对话框 -->
    <el-dialog title="重命名文件" :visible.sync="renameDialogVisible" width="400px">
      <el-form :model="renameForm" label-width="80px">
        <el-form-item label="新文件名">
          <el-input v-model="renameForm.newName" placeholder="请输入新文件名" />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="renameDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submitRename">确定</el-button>
      </div>
    </el-dialog>

    <!-- 预览对话框 -->
    <el-dialog :title="previewFileData?.name" :visible.sync="previewVisible" width="900px">
      <div class="file-preview-container" v-if="previewFileData">
        <!-- 视频预览 -->
        <video 
          controls 
          v-if="previewFileData.isVideo" 
          style="width: 100%"
          @error="handleVideoError"
          @loadeddata="handleVideoLoaded"
          @play="handleVideoPlay"
          preload="metadata"
          playsinline
          muted
        >
          <source :src="previewFileData.path" type="video/mp4">
          您的浏览器不支持视频播放
        </video>

        
        <!-- 图片预览 -->
        <img :src="previewFileData.path" v-else-if="previewFileData.isImage || isImage(previewFileData.name)" style="max-width: 100%; display: block; margin: 0 auto;">
        
        <!-- 文档预览（PPT、Word等） -->
        <div v-else-if="previewFileData.isDocument" class="document-preview-admin">
          <div class="document-preview-bg" v-if="previewFileData.coverPath">
            <img :src="previewFileData.coverPath" :alt="previewFileData.name">
          </div>
          <div class="document-preview-info">
            <i :class="getDocumentIcon(previewFileData.categoryName)" style="font-size: 60px; color: #409EFF; margin-bottom: 15px;"></i>
            <h3>{{ previewFileData.name }}</h3>
            <p class="document-meta">
              <span><i class="el-icon-user"></i> {{ previewFileData.author }}</span>
              <span><i class="el-icon-office-building"></i> {{ previewFileData.className }}</span>
              <span><i class="el-icon-collection-tag"></i> {{ previewFileData.categoryName }}</span>
            </p>
            <p class="document-desc" v-if="previewFileData.description">{{ previewFileData.description }}</p>
            <div class="document-actions">
              <el-button type="primary" size="medium" @click="downloadFile(previewFileData)">
                <i class="el-icon-download"></i> 下载文件
              </el-button>
              <el-button size="medium" @click="openFileInNewTab(previewFileData)">
                <i class="el-icon-view"></i> 新窗口打开
              </el-button>
            </div>
          </div>
        </div>
        
        <!-- 其他文件类型 -->
        <div v-else class="file-preview-placeholder">
          <i :class="getFileIcon(previewFileData)" style="font-size: 80px; color: #909399"></i>
          <p>该文件类型暂不支持预览</p>
          <el-button type="primary" @click="downloadFile(previewFileData)">下载文件</el-button>
        </div>
      </div>
    </el-dialog>

    <!-- 加入轮播对话框 -->
    <el-dialog title="加入轮播" :visible.sync="addToCarouselVisible" width="500px">
      <el-form :model="addToCarouselForm" :rules="carouselRules" ref="addToCarouselForm" label-width="100px">
        <el-form-item label="作品标题" prop="title">
          <el-input v-model="addToCarouselForm.title" placeholder="请输入作品标题" />
        </el-form-item>
        <el-form-item label="作者" prop="author">
          <el-input v-model="addToCarouselForm.author" placeholder="请输入作者姓名" />
        </el-form-item>
        <el-form-item label="班级" prop="className">
          <el-input v-model="addToCarouselForm.className" placeholder="例如：人工智能2301班" />
        </el-form-item>
        <el-form-item label="排序" prop="sort">
          <el-input-number v-model="addToCarouselForm.sort" :min="1" :max="5" />
        </el-form-item>
        <el-form-item label="作品简介" prop="description">
          <el-input v-model="addToCarouselForm.description" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="addToCarouselVisible = false">取消</el-button>
        <el-button type="primary" @click="submitAddToCarousel">确定</el-button>
      </div>
    </el-dialog>

    <!-- 打回原因对话框 -->
    <el-dialog
      title="打回作品"
      :visible.sync="rejectDialogVisible"
      width="500px"
      :close-on-click-modal="false"
    >
      <el-form :model="rejectForm" :rules="rejectRules" ref="rejectForm" label-width="100px">
        <el-form-item label="打回原因" prop="reason">
          <el-input
            v-model="rejectForm.reason"
            type="textarea"
            :rows="4"
            placeholder="请输入打回原因，例如：内容不符合要求、格式不正确、缺乏创新点等"
          />
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="rejectDialogVisible = false">取消</el-button>
        <el-button type="danger" @click="submitReject">确定打回</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: 'ShowcaseAdmin',
  data() {
    return {
      // 轮播相关
      loading: false,
      carouselWorks: [],
      carouselDialogVisible: false,
      carouselDialogTitle: '添加轮播',
      carouselForm: {
        id: null,
        title: '',
        author: '',
        className: '',
        categoryName: '',
        description: '',
        filePath: '',
        coverUrl: '',
        sort: 1,
        status: 1
      },
      carouselRules: {
        title: [{ required: true, message: '请输入作品标题', trigger: 'blur' }],
        author: [{ required: true, message: '请输入作者姓名', trigger: 'blur' }],
        className: [{ required: true, message: '请输入班级', trigger: 'blur' }],
        categoryName: [{ required: true, message: '请选择作品类别', trigger: 'change' }],
        filePath: [{ required: true, message: '请选择文件', trigger: 'change' }]
      },
      submitting: false,

      // 类别管理
      activeCategory: '视频作品',
      categories: [
        { key: '视频作品', name: '视频作品', icon: 'el-icon-video-play', fileCount: 0 },
        { key: '图片海报', name: '图片海报', icon: 'el-icon-picture', fileCount: 0 },
        { key: 'PPT汇报', name: 'PPT汇报', icon: 'el-icon-document-copy', fileCount: 0 },
        { key: 'Word文档', name: 'Word文档', icon: 'el-icon-document', fileCount: 0 },
        { key: '程序源码', name: '程序源码', icon: 'el-icon-code', fileCount: 0 },
        { key: '仿真演示', name: '仿真演示', icon: 'el-icon-cpu', fileCount: 0 }
      ],

      // 文件管理
      fileLoading: false,
      categoryFiles: [],

      // 文件浏览器
      fileBrowserVisible: false,
      browserCategory: null,
      browserFiles: [],
      selectedBrowserFile: null,

      // 上传
      uploadDialogVisible: false,
      uploadForm: {},
      uploadFileList: [],
      uploading: false,

      // 重命名
      renameDialogVisible: false,
      renameForm: { oldName: '', newName: '' },

      // 作品审核相关
      activeReviewTab: 'pending',
      reviewLoading: false,
      pendingWorks: [],
      approvedWorks: [],
      rejectedWorks: [],
      // 打回原因对话框
      rejectDialogVisible: false,
      rejectForm: { workId: null, reason: '' },
      rejectRules: {
        reason: [{ required: true, message: '请输入打回原因', trigger: 'blur' }]
      },

      // 预览
      previewVisible: false,
      previewFileData: null,
      videoStatus: '加载中...',

      // 加入轮播
      addToCarouselVisible: false,
      addToCarouselForm: {
        title: '',
        author: '',
        className: '',
        description: '',
        sort: 1,
        filePath: '',
        categoryName: '',
        isVideo: false
      }
    }
  },
  computed: {
    currentCategoryName() {
      const cat = this.categories.find(c => c.key === this.activeCategory)
      return cat ? cat.name : ''
    }
  },
  mounted() {
    this.loadCarouselWorks()
    this.loadCategoryFiles()
    this.loadReviewWorks()
  },
  methods: {
    // ========== 作品审核管理 ==========
    formatTimeStr(timeStr) {
      if (!timeStr) return '-'
      return timeStr.replace('T', ' ').substring(0, 16)
    },
    async loadReviewWorks() {
      this.reviewLoading = true
      try {
        this.pendingWorks = []
        this.approvedWorks = []
        this.rejectedWorks = []
        
        const res = await this.$http.showcaseAdmin.getAllShowcaseWorksForAdmin()
        console.log('===== 审核作品原始数据：', res)
        if (res.code === 200 && res.data) {
          const allWorks = res.data
          allWorks.forEach(work => {
            console.log('===== 单个作品数据：', work)
            // 格式化字段，补充缺失值
            const normalized = {
              ...work,
              fileName: work.title,
              submitTime: this.formatTimeStr(work.createTime),
              reviewTime: this.formatTimeStr(work.updateTime)
            }
            if (work.status === 0) {
              this.pendingWorks.push(normalized)
            } else if (work.status === 1) {
              this.approvedWorks.push(normalized)
            } else if (work.status === 2) {
              this.rejectedWorks.push(normalized)
            }
          })
        }
      } catch (error) {
        console.error('加载审核作品失败', error)
      } finally {
        this.reviewLoading = false
      }
    },
    
    previewSubmission(work) {
      if (work.filePath) {
        window.open(work.filePath, '_blank')
      } else {
        this.$message.info(`预览作品: ${work.title}`)
      }
    },
    
    // 预览待审核作品（支持视频、图片、文档）
    previewPendingWork(work) {
      console.log('===== 预览待审核作品，原始数据：', work)
      
      // 重置视频状态
      this.videoStatus = '加载中...'
      
      // 尝试多种可能的字段名（驼峰和下划线命名）
      let filePath = work.filePath || work.file_path || work.fileUrl || work.file_url || ''
      let coverPath = work.coverUrl || work.cover_url || work.cover || ''
      
      console.log('===== 提取的路径：', { filePath, coverPath })
      
      // 判断文件类型
      const isVideo = work.categoryName === '视频作品' || work.isVideo === 1 || work.is_video === 1
      const isImage = work.categoryName === '图片海报'
      const isDocument = ['PPT汇报', 'Word文档', '程序源码', '仿真演示'].includes(work.categoryName)
      
      console.log('===== 文件类型判断：', { isVideo, isImage, isDocument, categoryName: work.categoryName })
      
      // 直接使用原始路径（文件已同步到前端 public/temp-upload/）
      console.log('===== 最终预览路径：', filePath)
      console.log('===== 封面路径：', coverPath)
      
      // 设置预览数据
      this.previewFileData = {
        name: work.title,
        path: filePath,
        coverPath: coverPath,
        isVideo: isVideo,
        isImage: isImage,
        isDocument: isDocument,
        categoryName: work.categoryName,
        author: work.author,
        className: work.className,
        description: work.description
      }
      
      this.previewVisible = true
    },
    async moveWorkToShowcase(row) {
      try {
        await this.$confirm('确定把作品移入正式展示目录吗？', '确认操作', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'success'
        })
        const res = await this.$http.showcaseAdmin.moveWorkToShowcaseFolder(row.id)
        if (res.code === 200) {
          this.$message.success('已成功移入正式展示目录！')
          await this.loadReviewWorks()
          await this.loadCategoryFiles()
        } else {
          this.$message.error(res.msg || '操作失败')
        }
      } catch(e) {}
    },
    
    async openApproveDialog(row) {
      try {
        await this.$confirm(`确定通过作品 "${row.title}" 吗？`, '审核通过', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'success'
        })
        
        const res = await this.$http.showcaseAdmin.reviewApprove(row.id)
        if (res.code === 200) {
          this.$message.success('审核通过成功！')
          this.loadReviewWorks()
          this.loadCarouselWorks()
        } else {
          this.$message.error(res.msg || '审核通过失败')
        }
      } catch (e) {
        // 用户取消
      }
    },
    
    async openRejectDialog(row) {
      this.rejectForm.workId = row.id
      this.rejectDialogVisible = true
    },
    
    async submitReject() {
      this.$refs.rejectForm.validate(async valid => {
        if (!valid) return
        
        try {
          const res = await this.$http.showcaseAdmin.reviewReject(this.rejectForm.workId)
          if (res.code === 200) {
            this.$message.success('已成功打回作品')
            this.rejectDialogVisible = false
            this.loadReviewWorks()
          } else {
            this.$message.error(res.msg || '打回失败')
          }
        } catch (e) {
          this.$message.error('打回失败')
        }
      })
    },
    
    async deleteRejected(work) {
      this.$message.warning('已打回的作品无需再次删除')
    },
    
    addApprovedToCarousel(work) {
      if (this.carouselWorks.length >= 5) {
        this.$message.warning('轮播作品已满（最多5个），请先删除其他作品')
        return
      }
      
      this.addToCarouselForm = {
        title: work.title,
        author: work.author,
        className: work.className,
        description: work.description,
        sort: this.carouselWorks.length + 1,
        filePath: work.filePath,
        categoryName: work.categoryName,
        isVideo: this.isVideoFile(work.filePath)
      }
      this.addToCarouselVisible = true
    },

    // ========== 轮播管理 ==========
    async loadCarouselWorks() {
      this.loading = true
      try {
        const res = await this.$http.showcaseAdmin.getCarouselWorksForAdmin()
        if (res.code === 200 && res.data) {
          this.carouselWorks = res.data.map(item => ({
            ...item,
            _oldSort: item.sort
          }))
        } else {
          this.carouselWorks = []
        }
      } catch (error) {
        console.error('加载轮播失败', error)
        this.carouselWorks = []
      } finally {
        this.loading = false
      }
    },
    openCarouselDialog(row) {
      if (row) {
        this.carouselDialogTitle = '编辑轮播'
        this.carouselForm = { ...row }
      } else {
        this.carouselDialogTitle = '添加轮播'
        this.carouselForm = {
          id: null,
          title: '',
          author: '',
          className: '',
          categoryName: '',
          description: '',
          filePath: '',
          coverUrl: '',
          sort: this.carouselWorks.length + 1,
          status: 1
        }
      }
      this.carouselDialogVisible = true
    },
    openFileBrowser() {
      this.fileBrowserVisible = true
      this.browserCategory = null
      this.selectedBrowserFile = this.carouselForm.filePath
    },
    enterBrowserCategory(cat) {
      this.browserCategory = cat.key
      this.loadBrowserFiles(cat.key)
    },
    async loadBrowserFiles(category) {
      try {
        // 调用后端API获取真实文件信息
        const res = await this.$http.admin.getShowcaseFilesInfo(category)
        
        // 后端返回 Result 对象，数据在 res.data 中
        if (res && res.code === 200 && res.data) {
          this.browserFiles = res.data.map(file => ({
            name: file.name,
            path: file.path,
            size: file.size,
            isVideo: file.isVideo,
            modifyTime: file.modifyTime,
            fileType: file.fileType
          }))
        } else {
          this.browserFiles = []
        }
      } catch (error) {
        console.error('加载文件列表失败', error)
        this.browserFiles = []
      }
    },
    selectBrowserFile(file) {
      this.selectedBrowserFile = file.path
    },
    confirmFileSelect() {
      const file = this.browserFiles.find(f => f.path === this.selectedBrowserFile)
      if (file) {
        this.carouselForm.filePath = file.path
        this.carouselForm.coverUrl = file.path
        this.carouselForm.categoryName = this.browserCategory === '视频作品' ? '视频作品' : 
                                         this.browserCategory === '图片海报作品' ? '图片海报' :
                                         this.browserCategory === 'PPT汇报作品' ? 'PPT汇报' :
                                         this.browserCategory === 'Word文档报告' ? 'Word文档' :
                                         this.browserCategory === '程序源码作品' ? '程序源码' : '仿真演示'
      }
      this.fileBrowserVisible = false
    },
    submitCarousel() {
      this.$refs.carouselForm.validate(valid => {
        if (!valid) return
        
        if (this.carouselWorks.length >= 5 && !this.carouselForm.id) {
          this.$message.warning('轮播作品最多只能有5个')
          return
        }
        
        this.submitting = true
        setTimeout(() => {
          if (this.carouselForm.id) {
            const index = this.carouselWorks.findIndex(w => w.id === this.carouselForm.id)
            if (index > -1) {
              this.carouselWorks.splice(index, 1, { ...this.carouselForm, isVideo: this.isVideoFile(this.carouselForm.filePath) })
            }
            this.$message.success('修改成功')
          } else {
            this.carouselWorks.push({
              ...this.carouselForm,
              id: Date.now(),
              isVideo: this.isVideoFile(this.carouselForm.filePath),
              _oldSort: this.carouselForm.sort
            })
            this.$message.success('添加成功')
          }
          this.carouselDialogVisible = false
          this.submitting = false
        }, 500)
      })
    },
    handleSortChange(row) {
      const newSort = row.sort
      const oldWork = this.carouselWorks.find(w => w.id !== row.id && w.sort === newSort)
      
      if (oldWork) {
        oldWork.sort = row._oldSort || 1
        this.$message.success(`排序已交换：${row.title} → 第${newSort}位`)
      } else {
        this.$message.success(`${row.title} 排序已更新`)
      }
      
      row._oldSort = newSort
      this.carouselWorks.sort((a, b) => a.sort - b.sort)
    },
    handleStatusChange(row) {
      const statusText = row.status === 1 ? '启用' : '禁用'
      this.$message.success(`已${statusText}该作品`)
    },
    async handleDelete(row) {
      try {
        await this.$confirm('确定删除该轮播作品吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        })
        
        const res = await this.$http.admin.deleteShowcaseWork(row.id)
        if (res.code === 200) {
          this.$message.success('删除成功')
          await this.loadCarouselWorks()
        } else {
          this.$message.error(res.msg || '删除失败')
        }
      } catch (e) {
        // 用户取消
      }
    },
    viewDetail(row) {
      this.previewFileData = { name: row.title, path: row.filePath, isVideo: row.isVideo }
      this.previewVisible = true
    },

    // ========== 类别文件管理 ==========
    switchCategory(cat) {
      this.activeCategory = cat.key
      this.loadCategoryFiles()
    },
    async loadCategoryFiles() {
      this.fileLoading = true
      try {
        console.log('===== 开始加载类别文件，当前activeCategory=', this.activeCategory)
        // 从数据库读取全部已审核通过的作品，然后分别计数和展示
        const allRes = await this.$http.showcase.getAllShowcaseWorks()
        console.log('===== 后端返回的allRes=', allRes)
        
        if (allRes && allRes.code === 200 && allRes.data) {
          console.log('===== allRes.data数组=', allRes.data)
          
          // 整体替换categories数组，强制触发Vue响应式更新！
          this.categories = this.categories.map(cat => {
            const count = allRes.data.filter(w => w.categoryName === cat.key).length
            console.log('  -> 类别key=' + cat.key + ', count=' + count)
            return { ...cat, fileCount: count }
          })
          
          // 然后展示当前激活类别的文件
          console.log('===== 调试allRes.data对象详情：', allRes.data)
          const tempFiles = allRes.data
            .filter(w => w.categoryName === this.activeCategory)
            .map(work => {
              console.log('work对象详情：', work)
              const isVideoFlag = work.isVideo === 1 || work['isVideo'] === 1
              return {
                id: work.id,
                name: work.title,
                path: work.filePath,
                isVideo: isVideoFlag,
                size: isVideoFlag ? '18.5 MB' : '2.3 MB',
                modifyTime: this.formatTimeStr(work.createTime || work['createTime']),
                fileType: isVideoFlag ? 'video' : 'image'
              }
            })
          this.categoryFiles = []
          this.$nextTick(() => {
            this.categoryFiles = tempFiles
            console.log('===== 最终categoryFiles=', this.categoryFiles)
            this.$forceUpdate()
          })
        } else {
          this.categories = this.categories.map(cat => ({ ...cat, fileCount: 0 }))
          this.categoryFiles = []
        }
      } catch (error) {
        console.error('加载文件列表失败', error)
        this.categories = this.categories.map(cat => ({ ...cat, fileCount: 0 }))
        this.categoryFiles = []
      } finally {
        this.fileLoading = false
      }
    },
    refreshFiles() {
      this.loadCategoryFiles()
      this.$message.success('已刷新')
    },

    // ========== 文件操作 ==========
    getFileIcon(file) {
      if (file.isVideo) return 'el-icon-video-play'
      const ext = file.name.split('.').pop().toLowerCase()
      const iconMap = {
        'jpg': 'el-icon-picture',
        'jpeg': 'el-icon-picture',
        'png': 'el-icon-picture',
        'gif': 'el-icon-picture',
        'ppt': 'el-icon-document-copy',
        'pptx': 'el-icon-document-copy',
        'doc': 'el-icon-document',
        'docx': 'el-icon-document',
        'pdf': 'el-icon-document',
        'zip': 'el-icon-box',
        'rar': 'el-icon-box',
        'html': 'el-icon-monitor',
        'htm': 'el-icon-monitor'
      }
      return iconMap[ext] || 'el-icon-document'
    },
    getFileType(filename) {
      const ext = filename.split('.').pop().toLowerCase()
      const typeMap = {
        'jpg': '图片', 'jpeg': '图片', 'png': '图片', 'gif': '图片',
        'ppt': 'PPT', 'pptx': 'PPT',
        'doc': 'Word', 'docx': 'Word',
        'pdf': 'PDF',
        'zip': '压缩包', 'rar': '压缩包',
        'html': '网页', 'htm': '网页'
      }
      return typeMap[ext] || '文件'
    },
    isImage(filename) {
      return /\.(jpg|jpeg|png|gif)$/i.test(filename)
    },
    isVideoFile(path) {
      return /\.(mp4|webm|ogg|mov)$/i.test(path)
    },
    isInCarousel(file) {
      // 判断文件是否已在轮播中
      return this.carouselWorks.some(work => work.filePath === file.path)
    },
    isInCarouselById(file) {
      // 通过ID判断文件是否已在轮播中
      if (!file.id) return false
      return this.carouselWorks.some(work => work.id === file.id)
    },
    async toggleCarouselDirect(work) {
      try {
        const res = await this.$http.showcaseAdmin.toggleCarousel(work.id)
        if (res.code === 200) {
          this.$message.success(res.msg || '操作成功')
          // 刷新所有数据
          await this.loadReviewWorks()
          await this.loadCarouselWorks()
          await this.loadCategoryFiles()
        } else {
          this.$message.error(res.msg || '操作失败')
        }
      } catch (e) {
        console.error('轮播切换失败', e)
        this.$message.error('操作失败')
      }
    },
    formatFileSize(size) {
      if (!size || size === '-' || isNaN(size)) return '-'
      if (size < 1024) return size + ' B'
      if (size < 1024 * 1024) return (size / 1024).toFixed(1) + ' KB'
      if (size < 1024 * 1024 * 1024) return (size / (1024 * 1024)).toFixed(1) + ' MB'
      return (size / (1024 * 1024 * 1024)).toFixed(1) + ' GB'
    },
    // 获取完整URL
    getFullUrl(path) {
      if (!path) return ''
      // 使用前端URL
      return window.location.origin + path
    },
    // 视频播放事件处理
    handleVideoError(event) {
      console.error('===== 视频加载错误:', event)
      console.error('===== 错误详情:', event.target.error)
      this.videoStatus = '加载失败: ' + (event.target.error?.message || '未知错误')
      this.$message.error('视频加载失败，请检查文件路径')
    },
    handleVideoLoaded(event) {
      console.log('===== 视频加载成功:', event)
      console.log('===== 视频时长:', event.target.duration)
      this.videoStatus = '加载成功，时长: ' + event.target.duration.toFixed(1) + '秒'
    },
    handleVideoPlay(event) {
      console.log('===== 视频开始播放:', event)
      this.videoStatus = '正在播放...'
    },
    previewFile(file) {
      this.previewFileData = file
      this.previewVisible = true
    },
    renameFile(file) {
      this.renameForm = {
        oldName: file.name,
        newName: file.name
      }
      this.renameDialogVisible = true
    },
    submitRename() {
      if (!this.renameForm.newName) {
        this.$message.warning('请输入新文件名')
        return
      }
      // 模拟重命名
      const file = this.categoryFiles.find(f => f.name === this.renameForm.oldName)
      if (file) {
        file.name = this.renameForm.newName
        file.path = file.path.replace(this.renameForm.oldName, this.renameForm.newName)
        this.$message.success('重命名成功')
      }
      this.renameDialogVisible = false
    },
    async deleteFile(file) {
      try {
        await this.$confirm(`确定删除文件 "${file.name}" 吗？此操作不可恢复！`, '警告', {
          confirmButtonText: '确定删除',
          cancelButtonText: '取消',
          type: 'warning'
        })
        
        // 使用ID删除数据库记录和磁盘文件
        if (!file.id) {
          this.$message.error('文件ID不存在，无法删除')
          return
        }
        
        const res = await this.$http.admin.deleteShowcaseWork(file.id)
        if (res.code === 200) {
          this.$message.success('删除成功！文件已从磁盘和数据库中彻底删除')
          // 从当前列表中移除
          this.categoryFiles = this.categoryFiles.filter(f => f.id !== file.id)
          // 同步刷新类别数量
          await this.loadCategoryFiles()
        } else {
          this.$message.error(res.msg || '删除失败')
        }
      } catch (e) {
        if (e !== 'cancel') {
          console.error('删除失败', e)
          this.$message.error('删除失败：' + (e.message || '未知错误'))
        }
      }
    },
    downloadFile(file) {
      const link = document.createElement('a')
      link.href = file.path
      link.download = file.name
      link.click()
      this.$message.success('开始下载')
    },
    openFileInNewTab(file) {
      if (file.path) {
        window.open(file.path, '_blank')
      } else {
        this.$message.warning('文件路径不存在')
      }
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

    // ========== 上传 ==========
    openUploadDialog() {
      this.uploadDialogVisible = true
      this.uploadFileList = []
    },
    handleFileChange(file, fileList) {
      this.uploadFileList = fileList
    },
    submitUpload() {
      if (this.uploadFileList.length === 0) {
        this.$message.warning('请选择要上传的文件')
        return
      }
      this.uploading = true
      // 模拟上传
      setTimeout(() => {
        this.uploadFileList.forEach(file => {
          this.categoryFiles.push({
            name: file.name,
            path: `/showcase/${this.activeCategory}/${file.name}`,
            size: file.size,
            isVideo: this.isVideoFile(file.name),
            modifyTime: new Date().toLocaleString()
          })
        })
        // 更新类别文件数
        const cat = this.categories.find(c => c.key === this.activeCategory)
        if (cat) cat.fileCount = this.categoryFiles.length
        
        this.$message.success('上传成功')
        this.uploadDialogVisible = false
        this.uploading = false
        this.$refs.upload.clearFiles()
      }, 1500)
    },

    // ========== 加入轮播 ==========
    addToCarousel(file) {
      if (this.carouselWorks.length >= 5) {
        this.$message.warning('轮播作品已满（最多5个），请先删除其他作品')
        return
      }
      // 检查是否已存在
      if (this.isInCarousel(file)) {
        this.$message.warning('该文件已在轮播中')
        return
      }
      this.addToCarouselForm = {
        title: file.name.replace(/\.[^/.]+$/, ''),
        author: '',
        className: '',
        description: '',
        sort: this.carouselWorks.length + 1,
        filePath: file.path,
        categoryName: this.currentCategoryName,
        isVideo: file.isVideo
      }
      this.addToCarouselVisible = true
    },
    submitAddToCarousel() {
      this.$refs.addToCarouselForm.validate(valid => {
        if (!valid) return
        
        this.carouselWorks.push({
          id: Date.now(),
          ...this.addToCarouselForm,
          coverUrl: this.addToCarouselForm.filePath,
          status: 1,
          _oldSort: this.addToCarouselForm.sort
        })
        this.$message.success('已加入轮播')
        this.addToCarouselVisible = false
      })
    }
  }
}
</script>

<style scoped>
.showcase-admin-page {
  padding: 20px;
}

.section-block {
  background: white;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.05);
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.page-header h2 {
  margin: 0;
  font-size: 18px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.page-header h2 i {
  color: #409EFF;
}

.header-stats {
  display: flex;
  gap: 10px;
}

/* 审核管理样式 */
:deep(.el-tabs--border-card) {
  box-shadow: none;
  border: 1px solid #EBEEF5;
}

:deep(.el-tabs--border-card > .el-tabs__header) {
  background-color: #F5F7FA;
}

:deep(.el-tabs--border-card > .el-tabs__header .el-tabs__item.is-active) {
  background-color: #fff;
  border-right-color: #DCDFE6;
  border-left-color: #DCDFE6;
}

:deep(.el-badge__content) {
  background-color: #F56C6C;
}

/* 预览 */
.preview-cell {
  position: relative;
  width: 80px;
  height: 50px;
  margin: 0 auto;
  border-radius: 4px;
  overflow: hidden;
  background: #f5f7fa;
}

.preview-cell.small {
  width: 70px;
  height: 40px;
}

.preview-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.video-badge {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 20px;
  height: 20px;
  background: rgba(0,0,0,0.6);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 10px;
}

.form-tip {
  margin-left: 10px;
  color: #909399;
  font-size: 12px;
}

/* 类别标签 */
.category-tabs {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
  padding: 10px;
  background: #f5f7fa;
  border-radius: 8px;
  flex-wrap: wrap;
}

.category-tab {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 10px 16px;
  background: white;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.3s;
  border: 2px solid transparent;
}

.category-tab:hover {
  border-color: #409EFF;
}

.category-tab.active {
  background: #409EFF;
  color: white;
  border-color: #409EFF;
}

.category-tab i {
  font-size: 16px;
}

.category-tab .file-count {
  margin-left: 4px;
}

.category-tab.active .file-count {
  background: rgba(255,255,255,0.2);
  color: white;
  border-color: transparent;
}

/* 文件管理 */
.file-management {
  background: #fafafa;
  border-radius: 8px;
  padding: 20px;
}

.file-toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.toolbar-left h3 {
  margin: 0 0 5px 0;
  font-size: 16px;
}

.path-tip {
  color: #909399;
  font-size: 12px;
}

/* 文件列表 */
.file-name-cell {
  display: flex;
  align-items: center;
  gap: 8px;
}

.file-icon {
  font-size: 18px;
  color: #409EFF;
}

/* 文件浏览器 */
.file-browser-dialog {
  min-height: 350px;
}

.browser-header {
  padding: 10px 0;
  margin-bottom: 15px;
  border-bottom: 1px solid #ebeef5;
}

.category-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 15px;
}

.category-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 30px 20px;
  border: 2px solid #ebeef5;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
}

.category-card:hover {
  border-color: #409EFF;
  background: #f5f7fa;
}

.category-card i {
  font-size: 40px;
  color: #409EFF;
  margin-bottom: 10px;
}

.file-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 15px;
}

.file-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px 15px;
  border: 2px solid #ebeef5;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
}

.file-card:hover {
  border-color: #409EFF;
  background: #f5f7fa;
}

.file-card.selected {
  border-color: #409EFF;
  background: #ecf5ff;
}

.file-card i {
  font-size: 36px;
  color: #409EFF;
  margin-bottom: 10px;
}

.file-card .file-name {
  font-size: 13px;
  color: #606266;
  text-align: center;
  word-break: break-all;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* 文件预览 */
.file-preview-container {
  text-align: center;
  min-height: 300px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.file-preview-placeholder {
  text-align: center;
  padding: 40px;
}

.file-preview-placeholder p {
  margin: 20px 0;
  color: #909399;
}

/* 文档预览（管理员审核用） */
.document-preview-admin {
  display: flex;
  flex-direction: column;
  align-items: center;
  min-height: 400px;
}

.document-preview-bg {
  width: 100%;
  max-height: 300px;
  overflow: hidden;
  border-radius: 8px;
  margin-bottom: 20px;
}

.document-preview-bg img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.document-preview-info {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20px;
}

.document-preview-info h3 {
  margin: 0 0 15px 0;
  font-size: 20px;
  color: #303133;
}

.document-meta {
  display: flex;
  gap: 20px;
  margin-bottom: 15px;
  color: #606266;
  font-size: 14px;
}

.document-meta span {
  display: flex;
  align-items: center;
  gap: 5px;
}

.document-desc {
  color: #909399;
  font-size: 14px;
  margin-bottom: 20px;
  max-width: 500px;
  text-align: center;
}

.document-actions {
  display: flex;
  gap: 15px;
}

/* 响应式 */
@media (max-width: 1200px) {
  .category-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .file-grid {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 768px) {
  .category-tabs {
    overflow-x: auto;
    flex-wrap: nowrap;
  }
  
  .category-grid,
  .file-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  
  .file-toolbar {
    flex-direction: column;
    gap: 10px;
    align-items: flex-start;
  }
}
</style>