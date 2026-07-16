<template>
  <div class="ability-page">
    <div class="page-header">
      <div>
        <h2>{{ abilityName }}</h2>
        <p class="subtitle">{{ categoryId === 2 ? '连接雨课堂实操作业，完成学习、提交、审核与成绩反馈闭环' : '先学习知识内容，再进行能力测试' }}</p>
      </div>
      <div class="header-actions">
        <el-button v-if="isAdmin" icon="el-icon-plus" @click="openAddDialog">添加枝叶</el-button>
        <el-button icon="el-icon-refresh" @click="resetTree">收起全部</el-button>
        <el-button type="primary" icon="el-icon-edit-outline" @click="goToAbilityTest">开始能力测试</el-button>
      </div>
    </div>

    <template v-if="categoryId === 2">
      <div class="overview-banner">
        <div class="overview-text">
          <div class="overview-label">PRACTICAL APPLICATION ABILITY</div>
          <h3 class="overview-title">实践流程总览</h3>
          <p class="overview-desc">连接雨课堂实操作业，完成学习、提交、审核与成绩反馈闭环。</p>
          <div class="overview-steps">
            <div class="overview-step">
              <span class="step-index">01</span>
              <div class="step-copy">
                <strong>理论学习</strong>
                <span>先理解关键概念与实验目标</span>
              </div>
            </div>
            <div class="overview-step">
              <span class="step-index">02</span>
              <div class="step-copy">
                <strong>提交作业</strong>
                <span>按实验要求上传过程材料</span>
              </div>
            </div>
            <div class="overview-step">
              <span class="step-index">03</span>
              <div class="step-copy">
                <strong>教师审核</strong>
                <span>根据内容质量完成评阅反馈</span>
              </div>
            </div>
            <div class="overview-step">
              <span class="step-index">04</span>
              <div class="step-copy">
                <strong>成绩反馈</strong>
                <span>查看结果并继续完善实践成果</span>
              </div>
            </div>
          </div>
        </div>
        <div class="overview-icons">
          <div class="icon-item">
            <i class="el-icon-reading"></i>
            <span>理论学习</span>
          </div>
          <div class="icon-item">
            <i class="el-icon-upload2"></i>
            <span>提交作业</span>
          </div>
          <div class="icon-item">
            <i class="el-icon-check"></i>
            <span>教师审核</span>
          </div>
          <div class="icon-item">
            <i class="el-icon-data-analysis"></i>
            <span>成绩反馈</span>
          </div>
        </div>
      </div>

      <div class="ability-tabs compact">
        <button :class="{ active: activeTab === 'theory' }" @click="activeTab = 'theory'">
          <i class="el-icon-reading"></i>
          <span>理论学习</span>
        </button>
        <button :class="{ active: activeTab === 'practice' }" @click="activeTab = 'practice'">
          <i class="el-icon-upload2"></i>
          <span>实操模块</span>
        </button>
        <button :class="{ active: activeTab === 'check' }" @click="activeTab = 'check'">
          <i class="el-icon-data-analysis"></i>
          <span>能力检测</span>
        </button>
      </div>

      <div v-if="experimentLoading" class="loading-card">
        <i class="el-icon-loading"></i>
        <span>正在加载实验作业...</span>
      </div>

      <section v-show="activeTab === 'theory'" class="module-section">
        <div class="experiment-section">
          <div class="experiment-section-title">
            <h4>理论学习模块</h4>
            <p>每个实验先理解关键概念，再进入实操模块。</p>
          </div>
          <div class="experiment-grid">
            <div
              v-for="item in experimentAssignments"
              :key="item.id"
              class="experiment-item"
              @click="openExperimentDetail(item)"
            >
              <div class="experiment-icon" :class="'icon-color-' + (item.experimentNo % 5 || 5)">
                <i :class="getExperimentIcon(item.experimentNo)"></i>
              </div>
              <div class="experiment-info">
                <div class="experiment-name">
                  <span class="exp-name-badge" :class="'badge-color-' + (item.experimentNo % 5 || 5)">实验{{ item.experimentNo }}</span>
                  {{ item.title }}
                </div>
                <div class="experiment-desc">{{ item.description }}</div>
              </div>
              <div class="experiment-cta">
                <span>点击查看实验详情</span>
                <i class="el-icon-arrow-right"></i>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section v-show="activeTab === 'practice'" class="module-section">
        <div class="section-title row-title">
          <div>
            <h3>实操模块</h3>
            <p>上传要提交给老师批改的作业文档，提交后进入管理员审核评分。</p>
          </div>
          <el-button size="small" icon="el-icon-refresh" @click="loadExperimentAssignments">刷新状态</el-button>
        </div>

        <div class="assignment-list">
          <article v-for="item in experimentAssignments" :key="item.id" class="assignment-card">
            <div class="assignment-main">
              <div class="assignment-head">
                <div class="head-left">
                  <span class="experiment-badge">实验{{ item.experimentNo }}</span>
                  <h4>{{ item.title }}</h4>
                  <el-tag size="small" :type="getSubmissionTag(item.submission)">
                    {{ getSubmissionText(item.submission) }}
                  </el-tag>
                </div>
              </div>

              <p class="card-desc">{{ item.description }}</p>
              <div class="expand-content">
                <div class="requirement-box">
                  <div class="box-label">作业要求</div>
                  <p>{{ item.requirementContent }}</p>
                </div>
              </div>
            </div>

            <div class="submission-panel">
              <template v-if="item.submission">
                <div class="score-line" v-if="item.submission.status === 'graded'">
                  <span class="score-num">{{ item.submission.score }}</span>
                  <span class="score-total">/100 分</span>
                </div>
                <div class="meta-line">
                  <span>文件：{{ item.submission.fileName }}</span>
                  <el-link v-if="item.submission.filePath" type="primary" :href="fileUrl(item.submission.filePath)" target="_blank">查看文件</el-link>
                </div>
                <div class="meta-line">提交时间：{{ formatTime(item.submission.updateTime || item.submission.createTime) }}</div>
                <div class="comment-line" v-if="item.submission.reviewComment">
                  审核意见：{{ item.submission.reviewComment }}
                </div>
              </template>
              <div class="action-btns">
                <el-button
                  type="primary"
                  size="small"
                  :disabled="item.submission && item.submission.status === 'graded'"
                  @click="openUploadDialog(item)"
                >
                  {{ item.submission ? '重新提交' : '上传作业' }}
                </el-button>
                <div class="tpl-btns">
                  <el-button
                    v-for="(tpl, idx) in templateMap[item.experimentNo]"
                    :key="idx"
                    size="small"
                    icon="el-icon-download"
                    @click="downloadTemplate(tpl)"
                  >
                    {{ tpl.name }}
                  </el-button>
                </div>
              </div>
            </div>
          </article>
        </div>
      </section>

      <section v-show="activeTab === 'check'" class="module-section">
        <div class="section-title">
          <h3>能力检测模块</h3>
          <p>实践应用能力按固定公式计算：实验成绩 60% + 能力测评成绩 40%，未提交实验按 0 分计入。</p>
        </div>

        <div class="summary-row">
          <div class="summary-item item-graded">
            <div class="item-icon"><i class="el-icon-circle-check"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ gradedCount }}</span>
              <span class="summary-label">已评分实验</span>
            </div>
          </div>
          <div class="summary-item item-pending">
            <div class="item-icon"><i class="el-icon-time"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ pendingCount }}</span>
              <span class="summary-label">待审核实验</span>
            </div>
          </div>
          <div class="summary-item item-rejected">
            <div class="item-icon"><i class="el-icon-circle-close"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ rejectedCount }}</span>
              <span class="summary-label">已打回实验</span>
            </div>
          </div>
          <div class="summary-item item-score">
            <div class="item-icon"><i class="el-icon-medal"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ averageScoreText }}</span>
              <span class="summary-label">实验均分</span>
            </div>
          </div>
          <div class="summary-item item-score">
            <div class="item-icon"><i class="el-icon-data-analysis"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ testScoreText }}</span>
              <span class="summary-label">
                最高测评分
                <el-tooltip content="取历次测试中的最高分" placement="top">
                  <i class="el-icon-info" style="color:#909399;cursor:pointer;margin-left:4px;"></i>
                </el-tooltip>
              </span>
            </div>
          </div>
          <div class="summary-item item-total">
            <div class="item-icon"><i class="el-icon-trophy"></i></div>
            <div class="item-body">
              <span class="summary-value">{{ finalPracticalScoreText }}</span>
              <span class="summary-label">实践综合分</span>
            </div>
          </div>
        </div>

        <div class="requirement-box" style="margin-bottom: 20px;">
          <div class="box-label">计分说明</div>
          <p>共 {{ practicalSummary?.totalAssignments || 0 }} 个实验，未提交 {{ unsubmittedCount }} 个。实验成绩按全部实验作业为分母计算，<b>能力测评分取历次测试中的最高分</b>，再与实验成绩按 60% / 40% 合成最终分数。</p>
        </div>

        <div class="score-table">
          <el-table :data="experimentAssignments" border>
            <el-table-column prop="experimentNo" label="实验" width="80">
              <template slot-scope="{ row }">实验{{ row.experimentNo }}</template>
            </el-table-column>
            <el-table-column prop="title" label="实验名称" min-width="180" />
            <el-table-column label="状态" width="100">
              <template slot-scope="{ row }">
                <el-tag size="small" :type="getSubmissionTag(row.submission)">{{ getSubmissionText(row.submission) }}</el-tag>
              </template>
            </el-table-column>
            <el-table-column label="成绩" width="100">
              <template slot-scope="{ row }">
                <span v-if="row.submission && row.submission.status === 'graded'">{{ row.submission.score }} 分</span>
                <span v-else class="muted">-</span>
              </template>
            </el-table-column>
            <el-table-column label="审核意见" min-width="220">
              <template slot-scope="{ row }">
                {{ row.submission && row.submission.reviewComment ? row.submission.reviewComment : '暂无' }}
              </template>
            </el-table-column>
          </el-table>
        </div>

        <div class="test-entry-card">
          <div>
            <h3>完成模块学习后进行能力测试</h3>
            <p>测试结果会更新“{{ abilityName }}”维度分数，反馈学生在该方向的学习表现。</p>
          </div>
          <el-button type="primary" @click="goToAbilityTest">开始测试<i class="el-icon-arrow-right"></i></el-button>
        </div>
      </section>

      <el-dialog
        title="上传实验作业"
        :visible.sync="uploadDialogVisible"
        width="520px"
        @close="resetUploadDialog"
      >
        <div v-if="currentAssignment" class="upload-dialog">
          <h4>实验{{ currentAssignment.experimentNo }}：{{ currentAssignment.title }}</h4>
          <el-input v-model="uploadForm.className" placeholder="请输入班级（可选）" />
          <el-upload
            ref="assignmentUpload"
            action="#"
            :auto-upload="false"
            :limit="1"
            :on-change="handleFileChange"
            :on-remove="handleFileRemove"
            :on-exceed="handleFileExceed"
            accept=".doc,.docx,.pdf,.ppt,.pptx,.zip,.rar,.7z"
          >
            <el-button icon="el-icon-document-add">选择作业文件</el-button>
            <div slot="tip" class="el-upload__tip">支持 doc、docx、pdf、ppt、pptx、zip、rar、7z，提交后进入管理员审核。</div>
          </el-upload>
        </div>
        <span slot="footer">
          <el-button @click="uploadDialogVisible = false">取消</el-button>
          <el-button type="primary" :loading="uploading" @click="submitAssignment">提交作业</el-button>
        </span>
      </el-dialog>

      <div v-if="activeTab !== 'check'" class="test-entry-card">
        <div>
          <h3>完成模块学习后进行能力测试</h3>
          <p>测试结果会更新“{{ abilityName }}”维度分数，反馈学生在该方向的学习表现。</p>
        </div>
        <el-button type="primary" @click="goToAbilityTest">开始测试<i class="el-icon-arrow-right"></i></el-button>
      </div>
    </template>

  <div v-else-if="categoryId !== 1 && activeTab === 'knowledge'" class="ability-overview" :class="currentAbility.theme">
      <section v-if="currentAbility.theme === 'innovation'" class="paper-showcase-hero">
        <div class="paper-hero-copy">
          <span class="hero-kicker">{{ currentAbility.kicker }}</span>
          <h3>学生论文成果展示</h3>
          <p>集中展示学生围绕《人工智能导论》课程完成的论文选题、研究方向、创新观点和阶段成果。</p>
          <div class="paper-hero-tags">
            <span>课程论文</span>
            <span>创新选题</span>
            <span>小组研究</span>
          </div>
          <el-button class="paper-upload-ghost" icon="el-icon-upload2" @click="openPaperUploadDialog">
            上传高质量论文
          </el-button>
        </div>
        <div class="paper-display-board">
          <button v-for="paper in featuredPapers" :key="paper.id" class="paper-card" @click="openPaper(paper)">
            <div class="paper-card-cover" :class="{ empty: !paper.cover }">
              <img v-if="paper.cover" :src="paper.cover" :alt="paper.title">
              <i v-else class="el-icon-document-checked"></i>
            </div>
            <span :class="paper.statusType">{{ paper.status }}</span>
            <strong>{{ paper.title }}</strong>
            <p>{{ paper.abstract }}</p>
            <div>
              <em>{{ paper.author }}</em>
              <b>{{ paper.field }}</b>
            </div>
          </button>
        </div>
        <div class="paper-stats">
          <strong>{{ publishedPapers.length }}</strong>
          <span>已发布论文</span>
          <em>点击论文卡片查看展示页</em>
        </div>
      </section>

      <section v-else-if="currentAbility.theme !== 'literacy'" class="overview-hero" :class="currentAbility.theme">
        <template v-if="currentAbility.theme === 'safety'">
          <section class="safety-news-hero">
            <div class="safety-hero-copy">
              <span class="hero-kicker">AI SAFETY &amp; ETHICS</span>
              <h3>AI&#x5B89;&#x5168;&#x4E0E;&#x4F26;&#x7406;</h3>
              <p>&#x56F4;&#x7ED5;&#x4EBA;&#x5DE5;&#x667A;&#x80FD;&#x5E94;&#x7528;&#x4E2D;&#x7684;&#x6570;&#x636E;&#x5408;&#x89C4;&#x3001;&#x9690;&#x79C1;&#x4FDD;&#x62A4;&#x3001;&#x7B97;&#x6CD5;&#x8D23;&#x4EFB;&#x548C;&#x521B;&#x4F5C;&#x7248;&#x6743;&#xFF0C;&#x5EFA;&#x7ACB;&#x53EF;&#x5224;&#x65AD;&#x3001;&#x53EF;&#x5B9E;&#x8DF5;&#x3001;&#x53EF;&#x8FFD;&#x8E2A;&#x7684;&#x5B89;&#x5168;&#x4F26;&#x7406;&#x80FD;&#x529B;&#x3002;</p>
              <div class="safety-hero-tags">
                <span>&#x6570;&#x636E;&#x5408;&#x89C4;</span>
                <span>&#x9690;&#x79C1;&#x4FDD;&#x62A4;</span>
                <span>&#x7B97;&#x6CD5;&#x8D23;&#x4EFB;</span>
              </div>
              <div class="safety-hero-actions">
                <el-button icon="el-icon-lock" @click="openEthicsWorkspace('case')">&#x8FDB;&#x5165;&#x4F26;&#x7406;&#x6848;&#x4F8B;</el-button>
                <el-button icon="el-icon-document-checked" @click="openEthicsWorkspace('law')">&#x67E5;&#x770B;&#x6CD5;&#x89C4;&#x8BAD;&#x7EC3;</el-button>
              </div>
            </div>
            <div class="safety-hero-carousel-wrap">
              <BannerCarousel class="hero-banner-carousel" :height="320" :interval="4000" media-only />
            </div>
          </section>
        </template>
        <template v-else>
          <div>
            <span class="hero-kicker">{{ currentAbility.kicker }}</span>
            <h3>{{ currentAbility.title }}</h3>
            <p>{{ currentAbility.description }}</p>
          </div>
          <div class="hero-visual" :class="currentAbility.theme">
            <template v-if="currentAbility.theme === 'practice'">
              <span v-for="item in ['选题', '实验', '复盘']" :key="item">{{ item }}</span>
            </template>
            <template v-else-if="currentAbility.theme === 'innovation'">
              <i class="el-icon-magic-stick"></i>
              <span>问题</span>
              <span>方案</span>
              <span>路演</span>
            </template>
            <template v-else-if="currentAbility.theme === 'literacy'">
              <span v-for="rubric in currentAbility.rubrics" :key="rubric.name" :style="{ '--score': rubric.value + '%' }">
                {{ rubric.name }}
              </span>
            </template>
            <template v-else-if="currentAbility.theme === 'application'">
              <i v-for="item in currentAbility.modules" :key="item.key" :class="item.icon"></i>
            </template>
            <template v-else>
              <i class="el-icon-lock"></i>
              <span>隐私</span>
              <span>偏见</span>
              <span>诚信</span>
            </template>
          </div>
          <div class="hero-score">
          <strong>60</strong>
          <span>基础分</span>
        </div>
        </template>
      </section>

      <template v-if="currentAbility.theme === 'practice'">
        <section class="ability-panel practice-lab">
          <div class="section-head">
            <div>
              <h3>{{ currentAbility.moduleTitle }}</h3>
              <p>{{ currentAbility.moduleDesc }}</p>
            </div>
          </div>
          <div class="practice-flow">
            <button v-for="item in currentAbility.modules" :key="item.key" class="practice-step-card" @click="openAbilityNode(item)">
              <span>{{ item.tag }}</span>
              <i :class="item.icon"></i>
              <strong>{{ item.title }}</strong>
              <p>{{ item.desc }}</p>
            </button>
          </div>
        </section>
        <section class="practice-board">
          <div class="ability-panel deliverable-panel">
            <div class="section-head">
              <div>
                <h3>{{ currentAbility.sceneTitle }}</h3>
                <p>{{ currentAbility.sceneDesc }}</p>
              </div>
            </div>
            <div class="kanban-list">
              <div v-for="task in currentAbility.tasks" :key="task.title" class="kanban-card">
                <span>{{ task.step }}</span>
                <strong>{{ task.title }}</strong>
                <p>{{ task.desc }}</p>
              </div>
            </div>
          </div>
          <div class="ability-panel lab-score-panel">
            <h3>{{ currentAbility.rubricTitle }}</h3>
            <div v-for="rubric in currentAbility.rubrics" :key="rubric.name" class="lab-meter">
              <span>{{ rubric.name }}</span>
              <b>{{ rubric.value }}%</b>
              <i :style="{ width: rubric.value + '%' }"></i>
            </div>
          </div>
        </section>
      </template>

      <template v-else-if="currentAbility.theme === 'innovation'">
        <section class="ability-panel paper-browser">
          <div class="section-head paper-browser-head">
            <div>
              <h3><i class="el-icon-menu"></i> 按研究方向浏览</h3>
              <p>只展示管理员审核通过的优秀论文，学生提交后会先进入后台审核队列。</p>
            </div>
            <el-button type="primary" icon="el-icon-upload2" @click="openPaperUploadDialog">上传论文</el-button>
          </div>
          <div class="paper-category-tabs">
            <button
              v-for="tab in paperCategoryTabs"
              :key="tab.key"
              :class="{ active: activePaperCategory === tab.key }"
              @click="activePaperCategory = tab.key"
            >
              <span>{{ tab.label }}</span>
              <b>{{ tab.count }}</b>
            </button>
          </div>
          <div v-loading="paperLoading" class="paper-gallery-grid">
            <button v-for="paper in filteredPapers" :key="paper.id" class="paper-gallery-card" @click="openPaper(paper)">
              <div class="paper-gallery-cover" :class="{ empty: !paper.cover }">
                <img v-if="paper.cover" :src="paper.cover" :alt="paper.title">
                <i v-else class="el-icon-document-checked"></i>
              </div>
              <span :class="paper.statusType">{{ paper.status }}</span>
              <strong>{{ paper.title }}</strong>
              <p>{{ paper.abstract }}</p>
              <div>
                <em>{{ paper.author }}</em>
                <b>{{ paper.field }}</b>
              </div>
            </button>
            <el-empty v-if="!paperLoading && filteredPapers.length === 0" description="暂无该方向的已发布论文" />
          </div>
        </section>
        <section class="ability-two-col paper-review-layout">
          <div class="ability-panel paper-standard-panel">
            <div class="section-head">
              <div>
                <h3>优秀论文展示标准</h3>
                <p>鼓励大三学生把课程概念、实验观察和真实问题整理成可公开展示的高质量论文。</p>
              </div>
            </div>
            <div class="paper-standard-grid">
              <div v-for="item in paperStandards" :key="item.title">
                <i :class="item.icon"></i>
                <strong>{{ item.title }}</strong>
                <p>{{ item.desc }}</p>
              </div>
            </div>
          </div>
          <div class="ability-panel paper-review-panel">
            <div class="section-head">
              <div>
                <h3>上传与审核流程</h3>
                <p>上传不会立即公开，管理员确认质量后才会进入成果展示。</p>
              </div>
            </div>
            <div class="paper-review-steps">
              <div v-for="step in paperReviewSteps" :key="step.title">
                <span>{{ step.index }}</span>
                <div>
                  <i :class="step.icon"></i>
                  <strong>{{ step.title }}</strong>
                  <p>{{ step.desc }}</p>
                </div>
              </div>
            </div>
          </div>
        </section>
        <section class="ability-panel innovation-learning-panel">
          <div class="section-head">
            <div>
              <h3>我的学习</h3>
              <p>围绕论文阅读、投稿审核和能力测试，记录学生在高阶创新能力中的学习进展。</p>
            </div>
          </div>
          <div class="innovation-learning-grid">
            <button v-for="item in innovationLearningCards" :key="item.title" @click="handleInnovationLearning(item.action)">
              <i :class="item.icon"></i>
              <div>
                <span>{{ item.label }}</span>
                <strong>{{ item.title }}</strong>
                <p>{{ item.desc }}</p>
              </div>
              <em>{{ item.value }}</em>
            </button>
          </div>
        </section>
      </template>

      <template v-else-if="currentAbility.theme === 'literacy'">
        <!-- 顶部能力概览板：左侧核心概括 + 右侧 AI 核心算法体系知识图谱 -->
        <section class="ability-panel modeling-overview-panel">
          <div class="modeling-overview-grid">
            <!-- 左侧：核心概括 -->
            <div class="modeling-overview-left">
              <div class="overview-kicker">INTRODUCTION TO AI</div>
              <h3 class="overview-main-title">人工智能导论算法</h3>
              <p class="overview-main-desc">
                围绕人工智能导论核心算法体系，从智能搜索、知识推理、机器学习、
                群智能进化到神经网络，帮助学生建立完整的算法建模思维框架。
              </p>
              <div class="overview-hint">
                <i class="el-icon-info"></i>
                <span>点击右侧图谱节点可查看对应知识点详情</span>
              </div>
            </div>
            <!-- 右侧：AI 核心算法体系知识图谱 -->
            <div class="modeling-overview-right">
              <ability-knowledge-graph
                :nodes="algorithmGraphNodes"
                :links="algorithmGraphLinks"
                :categories="algorithmGraphCategories"
                layout="force"
                :center-size="90"
                :primary-size="54"
                :leaf-size="26"
                @node-click="handleGraphnodeClick"
              />
            </div>
          </div>
        </section>

        <!-- 学习层：算法知识地图（横向标签 + 知识点卡片网格） -->
        <section ref="algorithmKnowledgeMap" class="ability-panel modeling-learning-center">
          <div class="section-head modeling-head">
            <div>
              <h3>算法知识地图</h3>
              <p>按模块浏览课程整理的核心算法，建立完整建模思维，开始你的学习之旅。</p>
            </div>
            <div class="modeling-resource-actions">
              <button @click="$router.push('/resources')"><i class="el-icon-data-board"></i>PPT 课件</button>
              <button @click="$router.push('/resources')"><i class="el-icon-document"></i>Word 讲义</button>
            </div>
          </div>
          <!-- 横向模块标签栏 -->
          <div class="learning-tabs">
            <button
              v-for="tab in learningTabs"
              :key="tab.key"
              class="learning-tab"
              :class="{ active: activeLearningTab === tab.key }"
              :style="activeLearningTab === tab.key ? tabActiveStyle(tab) : null"
              @click="activeLearningTab = tab.key"
            >
              <i :class="tab.icon"></i>
              <span>{{ tab.name }}</span>
            </button>
          </div>
          <!-- 当前模块标题区 -->
          <div class="learning-current-module">
            <div class="module-title-row">
              <span class="module-prefix" :style="{ color: currentLearningTab.color }">算法体系</span>
              <span class="module-arrow">→</span>
              <h4>{{ currentLearningTab.name }}</h4>
            </div>
            <p class="module-intro">{{ currentLearningTab.intro }}</p>
          </div>
          <!-- 知识点卡片网格 -->
          <div class="learning-card-grid">
            <button
              v-for="card in currentLearningCards"
              :key="card.id"
              class="learning-card"
              @click="openLearningCard(card)"
            >
              <div class="learning-card-cover" :class="{ empty: !card.cover }" :style="!card.cover ? coverPlaceholderStyle(card) : null">
                <img v-if="card.cover" :src="card.cover" :alt="card.name">
                <i v-else :class="currentLearningTab.icon"></i>
              </div>
              <div class="learning-card-body">
                <h5>{{ card.name }}</h5>
                <p>{{ card.description }}</p>
                <div class="learning-card-meta">
                  <span class="meta-difficulty" :class="card.difficulty">{{ card.difficulty }}</span>
                  <span class="meta-duration"><i class="el-icon-time"></i>{{ card.duration }}</span>
                </div>
                <div class="learning-card-tags">
                  <span v-for="tag in card.tags" :key="tag">#{{ tag }}</span>
                </div>
              </div>
              <!-- 学习状态条 -->
              <div
                class="learning-status-bar"
                :class="getLearningStatus(card.id)"
                @click="toggleLearningStatus(card, $event)"
                :title="`点击切换状态（当前：${statusLabel(getLearningStatus(card.id))}）`"
              >
                <span class="status-icon">
                  <i v-if="getLearningStatus(card.id) === 'completed'" class="el-icon-check"></i>
                  <i v-else-if="getLearningStatus(card.id) === 'learning'" class="el-icon-loading"></i>
                  <i v-else class="el-icon-more"></i>
                </span>
                <span class="status-text">
                  <template v-if="getLearningStatus(card.id) === 'completed'">
                    已学完 · {{ learningStatusMap[card.id] && learningStatusMap[card.id].completedAt }}
                  </template>
                  <template v-else-if="getLearningStatus(card.id) === 'learning'">
                    学习中 · {{ learningStatusMap[card.id] && learningStatusMap[card.id].startedAt }}
                  </template>
                  <template v-else>
                    未开始 · 点击标记
                  </template>
                </span>
                <span class="status-action-hint">切换</span>
              </div>
            </button>
          </div>
        </section>

        <section class="ability-panel modeling-practice-panel">
          <div class="section-head">
            <div>
              <span class="panel-kicker">02 / Practice</span>
              <h3>算法建模实践工坊</h3>
              <p>选择对应模块的实践任务，查看任务资料、上传作业、获取审核反馈。每个知识点都有对应的实践任务，与学习模块一一对应。</p>
            </div>
          </div>
          <div class="learning-tabs">
            <button
              v-for="tab in learningTabs"
              :key="tab.key"
              class="learning-tab"
              :class="{ active: algoPracticeTab === tab.key }"
              :style="algoPracticeTab === tab.key ? tabActiveStyle(tab) : null"
              @click="algoPracticeTab = tab.key"
            >
              <i :class="tab.icon"></i>
              <span>{{ tab.name }}</span>
            </button>
          </div>
          <div class="practice-card-grid" v-loading="algoPracticeLoading">
            <article
              v-for="item in currentAlgoPracticeCards"
              :key="item.id"
              class="practice-card"
              @click="openAlgoPracticeDialog(item)"
            >
              <div class="practice-card-header">
                <span class="practice-no">实践{{ item.experimentNo }}</span>
                <el-tag :type="getSubmissionTag(item.submission)" size="mini">{{ getSubmissionText(item.submission) }}</el-tag>
              </div>
              <h5>{{ item.title }}</h5>
              <p class="practice-card-desc">{{ item.description }}</p>
              <div class="practice-card-footer">
                <span class="practice-duration"><i class="el-icon-time"></i> 约 60 分钟</span>
                <span class="practice-enter">查看详情 <i class="el-icon-arrow-right"></i></span>
              </div>
            </article>
            <div v-if="!algoPracticeLoading && currentAlgoPracticeCards.length === 0" class="practice-empty">
              该模块暂无实践任务
            </div>
          </div>
        </section>

        <!-- 算法建模实践详情弹窗 -->
        <el-dialog
          title="实践任务详情"
          :visible.sync="algoPracticeDialogVisible"
          width="640px"
          custom-class="algo-practice-dialog-wrapper"
          @close="resetAlgoPracticeDialog"
        >
          <div v-if="currentAlgoPractice" class="algo-practice-dialog">
            <div class="practice-dialog-header">
              <div>
                <span class="practice-no">实践{{ currentAlgoPractice.experimentNo }}</span>
                <h4>{{ currentAlgoPractice.title }}</h4>
              </div>
              <el-tag :type="getSubmissionTag(currentAlgoPractice.submission)" size="small">{{ getSubmissionText(currentAlgoPractice.submission) }}</el-tag>
            </div>

            <div class="practice-dialog-section">
              <h5><i class="el-icon-document"></i> 任务说明</h5>
              <p>{{ currentAlgoPractice.description }}</p>
            </div>

            <div class="practice-dialog-section">
              <h5><i class="el-icon-reading"></i> 理论引导</h5>
              <p>{{ currentAlgoPractice.theoryContent }}</p>
            </div>

            <div class="practice-dialog-section">
              <h5><i class="el-icon-tickets"></i> 作业要求</h5>
              <p>{{ currentAlgoPractice.requirementContent }}</p>
            </div>

            <div class="practice-dialog-section">
              <h5><i class="el-icon-folder-opened"></i> 实践资料</h5>
              <div class="practice-materials-placeholder">
                <i class="el-icon-files"></i>
                <span>资料准备中，敬请期待</span>
              </div>
            </div>

            <div class="practice-dialog-section">
              <h5><i class="el-icon-upload2"></i> 上传作业</h5>
              <el-input v-model="algoUploadForm.className" placeholder="请输入班级（可选）" size="small" style="margin-bottom: 12px" />
              <el-upload
                ref="algoPracticeUpload"
                action="#"
                :auto-upload="false"
                :limit="1"
                :on-change="handleAlgoFileChange"
                :on-remove="handleAlgoFileRemove"
                :on-exceed="handleAlgoFileExceed"
                accept=".doc,.docx,.pdf,.ppt,.pptx,.zip,.rar,.7z"
              >
                <el-button icon="el-icon-document-add" size="small">选择作业文件</el-button>
                <div slot="tip" class="el-upload__tip">支持 doc、docx、pdf、ppt、pptx、zip、rar、7z，提交后进入管理员审核。</div>
              </el-upload>
              <el-button
                type="primary"
                size="small"
                :loading="algoUploading"
                :disabled="currentAlgoPractice.submission && currentAlgoPractice.submission.status === 'graded'"
                @click="submitAlgoAssignment"
                style="margin-top: 12px"
              >
                {{ currentAlgoPractice.submission && currentAlgoPractice.submission.status === 'graded' ? '已评分（如需重交请联系老师打回）' : (currentAlgoPractice.submission ? '重新提交' : '提交作业') }}
              </el-button>
            </div>

            <div class="practice-dialog-section" v-if="currentAlgoPractice.submission">
              <h5><i class="el-icon-tickets"></i> 我的提交记录</h5>
              <div class="submission-record">
                <div class="score-line" v-if="currentAlgoPractice.submission.status === 'graded'">
                  <span class="score-num">{{ currentAlgoPractice.submission.score }}</span>/100 分
                </div>
                <div class="meta-line">文件：{{ currentAlgoPractice.submission.fileName }}
                  <el-link :href="fileUrl(currentAlgoPractice.submission.filePath)" target="_blank" :underline="false" type="primary">查看文件</el-link>
                </div>
                <div class="meta-line">提交时间：{{ formatTime(currentAlgoPractice.submission.updateTime) }}</div>
                <div class="comment-line" v-if="currentAlgoPractice.submission.reviewComment">
                  审核意见：{{ currentAlgoPractice.submission.reviewComment }}
                </div>
              </div>
            </div>
          </div>
        </el-dialog>

      </template>
      <template v-else-if="currentAbility.theme === 'application'">
        <section class="ability-panel app-workbench">
          <div class="section-head">
            <div>
              <h3>{{ currentAbility.moduleTitle }}</h3>
              <p>{{ currentAbility.moduleDesc }}</p>
            </div>
          </div>
          <div class="workflow-line">
            <button v-for="item in currentAbility.modules" :key="item.key" @click="openAbilityNode(item)">
              <i :class="item.icon"></i>
              <span>{{ item.tag }}</span>
              <strong>{{ item.title }}</strong>
            </button>
          </div>
        </section>
        <section class="application-grid">
          <div class="ability-panel tool-scenario">
            <div class="section-head">
              <div>
                <h3>{{ currentAbility.sceneTitle }}</h3>
                <p>{{ currentAbility.sceneDesc }}</p>
              </div>
            </div>
            <div v-for="task in currentAbility.tasks" :key="task.title" class="tool-task">
              <i class="el-icon-right"></i>
              <div>
                <strong>{{ task.title }}</strong>
                <p>{{ task.desc }}</p>
              </div>
            </div>
          </div>
          <div class="ability-panel tool-checklist">
            <h3>{{ currentAbility.rubricTitle }}</h3>
            <p>{{ currentAbility.rubricDesc }}</p>
            <label v-for="rubric in currentAbility.rubrics" :key="rubric.name">
              <i class="el-icon-check"></i>
              <span>{{ rubric.name }}</span>
              <b>{{ rubric.value }}%</b>
            </label>
          </div>
        </section>
      </template>

      <template v-else>
        <LegalTrainingToolkit class="legal-training-section" mode="launcher" @navigate="openLegalWebsite" />

        <section class="safety-console">
          <div class="ability-panel risk-matrix">
            <div class="section-head">
              <div>
                <h3>{{ currentAbility.moduleTitle }}</h3>
                <p>{{ currentAbility.moduleDesc }}</p>
              </div>
              <div class="section-actions">
                <el-button type="success" icon="el-icon-upload2" size="small" @click="openSubmitDialog">贡献资源</el-button>
                <el-button type="primary" icon="el-icon-folder-opened" size="small" @click="openViewResourcesDialog">查看资源</el-button>
              </div>
            </div>
            <div class="risk-grid">
              <button v-for="item in currentAbility.modules" :key="item.key" @click="openAbilityNode(item)">
                <i :class="item.icon"></i>
                <span>{{ item.tag }}</span>
                <strong>{{ item.title }}</strong>
                <p>{{ item.desc }}</p>
              </button>
            </div>
          </div>
          <div class="ability-panel ethics-panel">
            <EthicsWorkshop
              mode="launcher"
              @navigate="openEthicsWorkspace"
              @refresh="refreshEthicsLauncher"
              @upload-real-case="openRealCaseDialog"
              @view-real-case="openRealCaseViewer"
            />
          </div>
        </section>
      </template>

      <div class="test-entry-card">
        <div>
          <h3>完成模块学习后进行能力测试</h3>
          <p>测试结果会更新“{{ abilityName }}”维度分数，反映学生在该方向的学习表现。</p>
        </div>
        <el-button type="primary" @click="goToAbilityTest">开始测试 <i class="el-icon-arrow-right"></i></el-button>
      </div>
    </div>

    <div class="ability-content" v-else>
      <div v-show="activeTab === 'knowledge'" class="knowledge-section">
        <section class="tree-card" v-loading="loading">
          <div class="knowledge-map tree-image-map">
            <div class="tree-toolbar">
              <div>
                <strong>AI 知识树</strong>
                <span>点击枝端叶子按钮，打开对应知识点内容。</span>
              </div>
              <div class="root-core">
                <strong>AI</strong>
                <span class="root-formula">
                  <em class="data">数据</em>
                  <b>+</b>
                  <em class="model">模型</em>
                  <b>+</b>
                  <em class="compute">算力</em>
                </span>
              </div>
            </div>

            <div class="tree-canvas">
              <img class="tree-bg" src="/images/knowledge-tree.png" alt="人工智能知识树" />
              <button
                v-for="node in leafHotspots"
                :key="node.key"
                class="leaf-hotspot"
                :class="[node.module, { active: selectedNode && selectedNode.key === node.key }]"
                :style="hotspotStyle(node)"
                @click="selectHotspot(node)"
              >
                <span class="leaf-icon">
                  <i :class="node.icon"></i>
                </span>
                <span class="leaf-label">{{ node.title }}</span>
              </button>
            </div>
          </div>
        </section>

        <section class="detail-card">
          <div class="detail-main">
            <div class="detail-title">
              <i :class="selectedNode.icon || 'el-icon-reading'"></i>
              <div>
                <span>{{ selectedNode.path || '知识点' }}</span>
                <h3>{{ selectedNode.title }}</h3>
              </div>
            </div>
            <p>{{ selectedNode.desc }}</p>
            <div class="point-list">
              <span v-for="point in selectedNode.points" :key="point">{{ point }}</span>
            </div>
          </div>

          <div class="resource-panel">
            <div class="panel-header">
              <h3>配套资料</h3>
              <span>PPT / DOCX / 视频</span>
            </div>
            <div class="resource-grid">
              <button class="resource-item ppt" @click="openCourseResource('ppt')">
                <i class="el-icon-data-board"></i>
                <strong>PPT</strong>
                <span>{{ getResourceTitle('ppt') }}</span>
              </button>
              <button class="resource-item docx" @click="openCourseResource('docx')">
                <i class="el-icon-document"></i>
                <strong>DOCX</strong>
                <span>{{ getResourceTitle('docx') }}</span>
              </button>
              <button class="resource-item video" @click="openVideo">
                <i class="el-icon-video-play"></i>
                <strong>视频</strong>
                <span>{{ selectedNode.videoTitle }}</span>
              </button>
            </div>
          </div>
        </section>

        <div class="test-entry-card">
          <div>
            <h3>学完知识点后可以直接测试</h3>
            <p>测试结果会更新“专业知识能力”的六维分数。</p>
          </div>
          <el-button type="primary" @click="goToAbilityTest">开始测试 <i class="el-icon-arrow-right"></i></el-button>
        </div>
      </div>

      <div v-show="activeTab === 'test'" class="test-section">
        <TestContent
          v-if="testLoaded"
          :category-id="categoryId"
          :category-name="abilityName"
          @back="activeTab = 'knowledge'"
        />
      </div>
    </div>

    <el-dialog title="添加知识枝叶" :visible.sync="addDialogVisible" width="520px">
      <el-form :model="newLeaf" label-width="90px">
        <el-form-item label="所属主题">
          <el-select v-model="newLeaf.parentKey" placeholder="选择要添加到哪个标题下" style="width: 100%">
            <el-option v-for="topic in topics" :key="topic.key" :label="topic.title" :value="topic.key" />
          </el-select>
        </el-form-item>
        <el-form-item label="知识名称">
          <el-input v-model="newLeaf.title" placeholder="例如：半结构化数据" />
        </el-form-item>
        <el-form-item label="说明">
          <el-input v-model="newLeaf.desc" type="textarea" rows="3" placeholder="写一句这个知识点的学习说明" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="addDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="addLeaf">添加</el-button>
      </span>
    </el-dialog>

    <el-dialog
      title="上传我的论文"
      :visible.sync="paperUploadVisible"
      width="760px"
      class="paper-upload-dialog"
      :close-on-click-modal="false"
    >
      <el-form ref="paperUploadFormRef" :model="paperUploadForm" :rules="paperUploadRules" label-width="96px">
        <el-form-item label="论文标题" prop="title">
          <el-input v-model="paperUploadForm.title" placeholder="请输入论文标题" />
        </el-form-item>
        <el-form-item label="作者姓名" prop="author">
          <el-input v-model="paperUploadForm.author" maxlength="8" show-word-limit placeholder="请输入你的姓名（不超过8字）" />
        </el-form-item>
        <el-form-item label="班级" prop="className">
          <el-input v-model="paperUploadForm.className" placeholder="例如：人工智能23级1班" />
        </el-form-item>
        <el-form-item label="论文方向" prop="researchCategory">
          <el-select v-model="paperUploadForm.researchCategory" placeholder="请选择论文方向" style="width: 100%">
            <el-option v-for="item in paperResearchCategories" :key="item.key" :label="item.label" :value="item.key" />
          </el-select>
        </el-form-item>
        <el-form-item label="论文简介" prop="description">
          <el-input
            v-model="paperUploadForm.description"
            type="textarea"
            :rows="4"
            placeholder="请简要描述论文内容、创新点和实现方法"
          />
        </el-form-item>
        <el-form-item label="上传文件" prop="file">
          <el-upload
            drag
            action="#"
            accept=".pdf,.doc,.docx"
            :auto-upload="false"
            :limit="1"
            :file-list="paperUploadFiles"
            :on-change="handlePaperFileChange"
            :on-remove="handlePaperFileRemove"
            :on-exceed="handlePaperFileExceed"
          >
            <i class="el-icon-upload"></i>
            <div class="el-upload__text">将论文文件拖到此处，或<em>点击上传</em></div>
            <div class="el-upload__tip" slot="tip">支持 PDF、DOC、DOCX。提交后进入管理员审核，通过后才会公开展示。</div>
          </el-upload>
        </el-form-item>
      </el-form>
      <div class="paper-upload-tip">
        <i class="el-icon-info"></i>
        <div>
          <strong>提示</strong>
          <p>论文提交后将进入审核流程，审核通过后将在高阶创新能力页面和优秀作品展示页同步展示。</p>
        </div>
      </div>
      <span slot="footer">
        <el-button @click="paperUploadVisible = false">取消</el-button>
        <el-button type="primary" :loading="paperUploading" @click="submitPaperUpload">提交审核</el-button>
      </span>
    </el-dialog>

    <el-dialog
      title="上传真实案例"
      :visible.sync="realCaseDialogVisible"
      width="620px"
      :close-on-click-modal="false"
    >
      <el-form :model="realCaseForm" label-width="92px">
        <el-form-item label="案例标题">
          <el-input v-model="realCaseForm.title" placeholder="例如：某平台算法歧视用户案" />
        </el-form-item>
        <el-form-item label="案例链接">
          <el-input v-model="realCaseForm.url" placeholder="可选，填写网页链接或新闻链接" />
        </el-form-item>
        <el-form-item label="案例说明">
          <el-input
            v-model="realCaseForm.description"
            type="textarea"
            :rows="4"
            placeholder="说明该真实案例涉及的法律风险、争议点和启示"
          />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="realCaseDialogVisible = false">取消</el-button>
        <el-button type="primary" :loading="realCaseSubmitting" @click="submitRealCase">提交审核</el-button>
      </span>
    </el-dialog>

    <el-dialog
      title="真实案例"
      :visible.sync="realCaseViewerVisible"
      width="760px"
    >
      <div v-loading="realCasesLoading" class="real-case-viewer">
        <div v-if="approvedRealCases.length" class="real-case-list">
          <div v-for="item in approvedRealCases" :key="item.id" class="real-case-card">
            <div class="real-case-meta">
              <el-tag size="small" type="warning">{{ formatLawCaseLabel(item.lawKey) }}</el-tag>
              <span>{{ item.submitterName || '同学投稿' }}</span>
            </div>
            <strong>{{ item.title }}</strong>
            <p>{{ item.description || '暂无案例说明' }}</p>
            <el-link
              v-if="item.url"
              type="primary"
              :underline="false"
              :href="item.url"
              target="_blank"
            >
              查看原文
            </el-link>
          </div>
        </div>
        <el-empty v-else description="暂无审核通过的真实案例" />
      </div>
    </el-dialog>

    <el-dialog title="贡献学习资源" :visible.sync="submitDialogVisible" width="620px">
      <el-form :model="submissionForm" label-width="86px">
        <el-form-item label="资源标题">
          <el-input v-model="submissionForm.title" placeholder="例如：AI伦理案例讲义" />
        </el-form-item>
        <el-form-item label="资源链接">
          <el-input v-model="submissionForm.url" placeholder="粘贴 PPT、文档、视频或网页链接" />
        </el-form-item>
        <el-form-item label="资源说明">
          <el-input v-model="submissionForm.desc" type="textarea" :rows="4" placeholder="说明这个资源适合用来学习什么内容" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="submitDialogVisible = false">取消</el-button>
        <el-button type="success" @click="submitResource">提交</el-button>
      </span>
    </el-dialog>

    <el-dialog title="用户贡献资源" :visible.sync="viewResourcesDialogVisible" width="700px">
      <div v-if="loadingResources" class="loading-container">
        <el-spinner></el-spinner>
        <span>加载中...</span>
      </div>
      <div v-else-if="approvedResources.length === 0" class="empty-container">
        <i class="el-icon-document-checked"></i>
        <p>暂无已审核通过的资源</p>
      </div>
      <div v-else class="approved-resources-list">
        <div v-for="resource in approvedResources" :key="resource.id" class="approved-resource-card">
          <div class="approved-resource-header">
            <h4>{{ resource.title }}</h4>
            <span class="approved-resource-meta">{{ formatDate(resource.createTime) }}</span>
          </div>
          <p v-if="resource.description" class="approved-resource-desc">{{ resource.description }}</p>
          <a v-if="resource.url" :href="resource.url" target="_blank" class="approved-resource-link">{{ resource.url }}</a>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'
import BannerCarousel from '@/components/BannerCarousel.vue'
import EthicsWorkshop from '@/components/EthicsWorkshop.vue'
import LegalTrainingToolkit from '@/components/LegalTrainingToolkit.vue'
import TestContent from '@/components/TestContent.vue'
import AbilityKnowledgeGraph from '@/components/AbilityKnowledgeGraph.vue'
import researchPapers from '@/data/researchPapers'
import { addPaperSubmission, getPaperReviewStats, getPublishedResearchPapers } from '@/utils/researchPaperStore'

const STORAGE_KEY = 'ai_knowledge_tree_custom_leaves'

const abilityProfiles = {
  2: {
    title: '实践应用能力',
    kicker: 'Practice Ability',
    theme: 'practice',
    description: '面向大三学生的课程实验、案例复现和小项目训练，评价学生把人工智能概念转化为可运行方案的能力。',
    moduleTitle: '项目式实践路径',
    moduleDesc: '按“案例拆解、实验复现、项目开发、工程改进”的顺序训练落地能力。',
    sceneTitle: '实践交付流程',
    sceneDesc: '用课程案例和小项目证明学生能把 AI 概念做成可运行成果。',
    rubricTitle: '实践评分看板',
    rubricDesc: '重点观察问题建模、实验执行、结果分析和工程表达。',
    modules: [
      { key: 'practice-case-analysis', tag: '案例分析', title: 'AI案例拆解', icon: 'el-icon-s-order', desc: '拆解一个智能应用的需求、数据、模型和部署流程。' },
      { key: 'practice-experiment', tag: '实验实现', title: '课程实验复现', icon: 'el-icon-cpu', desc: '复现实验步骤，理解参数、指标和结果变化。' },
      { key: 'practice-project', tag: '项目落地', title: '小项目开发', icon: 'el-icon-folder-opened', desc: '完成从问题定义到演示汇报的实践闭环。' },
      { key: 'practice-debug', tag: '工程调试', title: '问题定位与改进', icon: 'el-icon-tools', desc: '分析运行失败、数据异常和效果不佳的原因。' }
    ],
    tasks: [
      { step: '01', title: '选择课程案例', desc: '从图像识别、文本分类、推荐系统等案例中选择一个主题。' },
      { step: '02', title: '完成实验记录', desc: '记录数据来源、模型流程、参数变化和结果截图。' },
      { step: '03', title: '提交实践反思', desc: '说明实践中遇到的问题、解决方式和可改进方向。' }
    ],
    rubrics: [
      { name: '问题建模', value: 70 },
      { name: '实验执行', value: 76 },
      { name: '结果分析', value: 68 },
      { name: '工程表达', value: 64 }
    ]
  },
  3: {
    title: '高阶创新能力',
    kicker: 'Innovation Ability',
    theme: 'innovation',
    description: '关注学生能否在掌握基础知识后提出新问题、新方案和跨学科应用设想。',
    moduleTitle: '创新孵化画布',
    moduleDesc: '从问题洞察出发，逐步形成智能方案、前沿依据和路演表达。',
    sceneTitle: '创意推进任务',
    sceneDesc: '强调从“想到”到“讲清楚”的创新完整链路。',
    rubricTitle: '创新成熟度',
    rubricDesc: '评价问题洞察、原创性、技术可行性和表达说服力。',
    modules: [
      { key: 'innovation-question', tag: '问题发现', title: '创新问题识别', icon: 'el-icon-search', desc: '从生活、专业和行业场景中发现可由 AI 改进的问题。' },
      { key: 'innovation-design', tag: '方案设计', title: '智能方案构思', icon: 'el-icon-magic-stick', desc: '设计数据、模型、交互和评估组成的创新方案。' },
      { key: 'innovation-research', tag: '前沿追踪', title: '技术趋势研读', icon: 'el-icon-news', desc: '阅读前沿技术文章，判断其课程知识关联。' },
      { key: 'innovation-pitch', tag: '表达呈现', title: '创新方案路演', icon: 'el-icon-s-promotion', desc: '用清晰结构展示创意价值、可行性与风险。' }
    ],
    papers: [
      {
        key: 'innovation-question',
        title: '生成式 AI 辅助大学生课程学习的应用研究',
        abstract: '围绕学生预习、答疑、复盘和资料整理场景，分析生成式 AI 对学习效率和学习质量的影响。',
        author: '课题组 A / 2023 级',
        field: 'AI 教育应用',
        status: '已发布论文',
        statusType: 'published'
      },
      {
        key: 'innovation-design',
        title: '面向人工智能导论课程的能力评价模型设计',
        abstract: '结合六维能力画像，探索课程测试、学习行为和项目成果之间的综合评价方式。',
        author: '课题组 B / 2023 级',
        field: '学习分析',
        status: '已发布论文',
        statusType: 'published'
      },
      {
        key: 'innovation-research',
        title: '大语言模型在专业课程学习中的风险与边界',
        abstract: '从事实准确性、学术诚信和工具依赖三个角度讨论 AI 辅助学习的合理使用边界。',
        author: '课题组 C / 2023 级',
        field: 'AI 伦理',
        status: '已发布论文',
        statusType: 'published'
      }
    ],
    tasks: [
      { step: '01', title: '提出一个 AI 改进点', desc: '围绕本专业或校园场景提出一个可验证的智能化需求。' },
      { step: '02', title: '绘制方案草图', desc: '说明输入数据、模型能力、用户交互和预期输出。' },
      { step: '03', title: '完成创新汇报', desc: '从价值、可行性、伦理风险三方面汇报方案。' }
    ],
    rubrics: [
      { name: '问题洞察', value: 72 },
      { name: '方案原创性', value: 69 },
      { name: '技术可行性', value: 66 },
      { name: '表达说服力', value: 74 }
    ]
  },
  4: {
    title: '算法建模能力',
    kicker: 'Algorithm Modeling',
    theme: 'literacy',
    description: '衡量学生把实际问题抽象为算法任务，并完成特征处理、模型选择、效果评估和优化迭代的能力。',
    moduleTitle: '算法建模工坊',
    moduleDesc: '把问题定义、数据特征、算法选择、训练结果和优化过程沉淀为可展示的建模证据。',
    sceneTitle: '建模训练任务',
    sceneDesc: '适合训练分类、回归、聚类和推荐等课程相关建模任务。',
    rubricTitle: '建模画像',
    rubricDesc: '用多维指标展示学生从问题到模型的算法建模表现。',
    modules: [
      { key: 'modeling-abstraction', tag: '问题抽象', title: '建模问题定义', icon: 'el-icon-data-analysis', desc: '把真实场景转化为清晰的算法任务。' },
      { key: 'modeling-feature', tag: '特征工程', title: '数据与特征处理', icon: 'el-icon-s-operation', desc: '完成数据清洗、特征选择和样本组织。' },
      { key: 'modeling-algorithm', tag: '算法选择', title: '模型选择与训练', icon: 'el-icon-cpu', desc: '根据任务目标选择并训练合适算法模型。' },
      { key: 'modeling-evaluation', tag: '模型评价', title: '效果评估与优化', icon: 'el-icon-s-marketing', desc: '用指标解释模型效果并提出优化方案。' }
    ],
    tasks: [
      { step: '01', title: '定义建模目标', desc: '明确预测对象、输入变量、输出结果和评价指标。' },
      { step: '02', title: '选择算法模型', desc: '比较分类、回归、聚类或推荐算法的适用条件。' },
      { step: '03', title: '评估优化结果', desc: '根据准确率、误差或召回率解释模型表现并迭代优化。' }
    ],
    rubrics: [
      { name: '问题抽象', value: 73 },
      { name: '特征处理', value: 78 },
      { name: '算法选择', value: 70 },
      { name: '模型评价', value: 75 }
    ]
  },
  5: {
    title: 'AI应用能力',
    kicker: 'AI Application Ability',
    theme: 'application',
    description: '面向生成式 AI、智能工具和课程任务，评价学生合理选择、使用和评估 AI 工具的能力。',
    moduleTitle: 'AI 工具工作流',
    moduleDesc: '围绕提示词、工具选择、输出校验和学习流程整合来训练应用能力。',
    sceneTitle: '工具使用流程',
    sceneDesc: '体现学生能否把 AI 工具合理嵌入课程学习和项目制作。',
    rubricTitle: '应用效率指标',
    rubricDesc: '关注工具选择、提示设计、结果校验和流程整合。',
    modules: [
      { key: 'application-prompt', tag: '提示词', title: '提示词设计', icon: 'el-icon-edit-outline', desc: '用清晰上下文、约束和示例提高 AI 输出质量。' },
      { key: 'application-tool', tag: '工具选择', title: 'AI工具匹配', icon: 'el-icon-menu', desc: '根据写作、编程、绘图、翻译等任务选择合适工具。' },
      { key: 'application-evaluation', tag: '结果评估', title: 'AI输出校验', icon: 'el-icon-finished', desc: '检查事实准确性、逻辑一致性和引用可靠性。' },
      { key: 'application-workflow', tag: '学习流程', title: 'AI辅助学习流程', icon: 'el-icon-guide', desc: '把 AI 工具融入预习、练习、复盘和项目制作。' }
    ],
    tasks: [
      { step: '01', title: '设计一组提示词', desc: '围绕课程知识点生成解释、例题、案例和反思问题。' },
      { step: '02', title: '完成工具对比', desc: '比较不同 AI 工具在同一学习任务中的输出差异。' },
      { step: '03', title: '形成应用规范', desc: '说明何时使用 AI、如何标注 AI 辅助和如何人工校验。' }
    ],
    rubrics: [
      { name: '工具选择', value: 76 },
      { name: '提示设计', value: 72 },
      { name: '结果校验', value: 68 },
      { name: '流程整合', value: 74 }
    ]
  },
  6: {
    title: 'AI安全与伦理',
    kicker: 'AI Safety & Ethics',
    theme: 'safety',
    description: '围绕隐私、偏见、版权、学术诚信和责任边界，评价学生安全合规地使用 AI 的意识。',
    moduleTitle: '风险判断矩阵',
    moduleDesc: '把 AI 使用中的隐私、偏见、版权和诚信问题转化为案例判断任务。',
    sceneTitle: '伦理情境讨论',
    sceneDesc: '让学生在具体场景中判断什么能做、什么不能做、如何负责地做。',
    rubricTitle: '安全合规雷达',
    rubricDesc: '评价风险识别、合规意识、伦理判断和责任表达。',
    modules: [
      { key: 'safety-privacy', tag: '隐私保护', title: '数据隐私与授权', icon: 'el-icon-lock', desc: '理解个人信息、敏感数据和数据使用边界。' },
      { key: 'safety-bias', tag: '公平性', title: '算法偏见识别', icon: 'el-icon-warning-outline', desc: '分析训练数据和模型输出中的偏见风险。' },
      { key: 'safety-copyright', tag: '版权合规', title: '生成内容版权', icon: 'el-icon-document-checked', desc: '理解 AI 生成内容的引用、署名和版权风险。' },
      { key: 'safety-integrity', tag: '学术诚信', title: 'AI辅助边界', icon: 'el-icon-medal', desc: '明确课程作业中 AI 辅助与个人原创的边界。' }
    ],
    tasks: [
      { step: '01', title: '识别风险案例', desc: '分析一个 AI 应用中可能涉及的隐私、偏见或版权问题。' },
      { step: '02', title: '制定使用规范', desc: '为课程小组制定 AI 工具使用和标注规范。' },
      { step: '03', title: '完成伦理讨论', desc: '讨论 AI 对专业学习、就业和社会责任的影响。' }
    ],
    rubrics: [
      { name: '风险识别', value: 77 },
      { name: '合规意识', value: 73 },
      { name: '伦理判断', value: 71 },
      { name: '责任表达', value: 69 }
    ]
  }
}

const baseTopics = [
  {
    key: 'data-type',
    module: 'data',
    title: '数据类型',
    chapter: 1,
    position: { x: 155, y: 278, w: 150 },
    children: [
      { key: 'structured-data', title: '结构化数据', desc: '以表格、字段和关系组织的数据，是很多机器学习任务的基础输入。', points: ['表格数据', '字段约束', '关系数据库'] },
      { key: 'unstructured-data', title: '非结构化数据', desc: '文本、图像、音频、视频等没有固定表结构的数据，需要借助模型抽取特征。', points: ['文本', '图像', '音频视频'] },
      { key: 'semi-structured-data', title: '半结构化数据', desc: '介于结构化和非结构化之间，常见于 JSON、XML、日志等数据。', points: ['JSON', 'XML', '日志数据'] }
    ]
  },
  {
    key: 'data-annotation',
    module: 'data',
    title: '数据采集与标注',
    chapter: 2,
    position: { x: 300, y: 372, w: 170 },
    children: [
      { key: 'data-source', title: '数据获取', desc: '从业务系统、公开数据集、传感器和用户交互中获得训练数据。', points: ['数据来源', '采集规范', '样本覆盖'] },
      { key: 'data-labeling', title: '数据标注', desc: '为样本添加标签、边界框、分类或语义信息，决定监督学习质量。', points: ['分类标注', '目标框标注', '一致性检查'] }
    ]
  },
  {
    key: 'data-processing',
    module: 'data',
    title: '数据处理',
    chapter: 3,
    position: { x: 155, y: 508, w: 150 },
    children: [
      { key: 'data-cleaning', title: '数据清洗', desc: '处理缺失、异常、重复和错误数据，提高训练数据质量。', points: ['缺失值处理', '异常检测', '重复数据'] },
      { key: 'feature-engineering', title: '特征工程', desc: '把原始数据转换为模型更容易学习的表达。', points: ['特征选择', '归一化', '编码转换'] }
    ]
  },
  {
    key: 'model-learning',
    module: 'model',
    title: '模型学习',
    chapter: 4,
    position: { x: 352, y: 512, w: 150 },
    children: [
      { key: 'machine-learning', title: '机器学习', desc: '让模型从数据中学习规律，完成预测、分类、聚类等任务。', points: ['监督学习', '无监督学习', '模型评估'] },
      { key: 'deep-learning', title: '深度学习', desc: '用多层神经网络学习复杂特征表达。', points: ['神经网络', 'CNN / RNN', 'Transformer'] },
      { key: 'generative-ai', title: '生成式 AI', desc: '利用大模型生成文本、图像、代码或多模态内容。', points: ['大语言模型', '提示词工程', 'RAG'] }
    ]
  },
  {
    key: 'model-evaluation',
    module: 'model',
    title: '模型评估',
    chapter: 5,
    position: { x: 378, y: 612, w: 150 },
    children: [
      { key: 'overfitting', title: '过拟合与泛化', desc: '判断模型是否只记住训练数据，还是能处理新样本。', points: ['训练集', '验证集', '泛化能力'] },
      { key: 'metrics', title: '评价指标', desc: '使用准确率、召回率、F1、AUC 等指标衡量模型效果。', points: ['准确率', '召回率', 'F1'] }
    ]
  },
  {
    key: 'compute-hardware',
    module: 'compute',
    title: '硬件设备',
    chapter: 6,
    position: { x: 1098, y: 278, w: 150 },
    children: [
      { key: 'gpu', title: 'GPU', desc: '适合大规模并行计算，是深度学习训练和推理的重要硬件。', points: ['并行计算', '显存', 'CUDA'] },
      { key: 'tpu', title: 'TPU', desc: '面向张量计算优化的专用 AI 芯片。', points: ['矩阵运算', '专用芯片', '高吞吐'] }
    ]
  },
  {
    key: 'cloud-edge',
    module: 'compute',
    title: '云端与边缘计算',
    chapter: 7,
    position: { x: 910, y: 512, w: 170 },
    children: [
      { key: 'cloud-computing', title: '云端计算', desc: '利用云平台提供的弹性算力训练、部署和管理 AI 服务。', points: ['云 GPU', '弹性资源', '模型服务'] },
      { key: 'edge-computing', title: '边缘计算', desc: '把模型部署到靠近数据产生的位置，降低延迟和带宽压力。', points: ['IoT', '边缘节点', '本地推理'] }
    ]
  },
  {
    key: 'deployment',
    module: 'compute',
    title: '部署优化',
    chapter: 8,
    position: { x: 948, y: 612, w: 150 },
    children: [
      { key: 'compression', title: '模型压缩', desc: '通过剪枝、量化、蒸馏等方法降低模型体积和推理成本。', points: ['剪枝', '量化', '知识蒸馏'] },
      { key: 'parallel', title: '并行推理', desc: '利用并行策略提升大模型推理吞吐和响应速度。', points: ['并行计算', '批处理', '推理加速'] }
    ]
  }
]

export default {
  name: 'ProfessionalAbility',
  components: { BannerCarousel, EthicsWorkshop, LegalTrainingToolkit, TestContent, AbilityKnowledgeGraph },
  data() {
    return {
      activeTab: 'knowledge',
      categoryId: 1,
      abilityName: '专业知识能力',
      testLoaded: false,
      loading: false,
      resources: [],
      activeModuleKey: 'data',
      openedTopicKey: 'data-type',
      selectedNode: null,
      topics: [],
      addDialogVisible: false,
      newLeaf: {
        parentKey: '',
        title: '',
        desc: ''
      },
      paperLoading: false,
      paperUploading: false,
      paperWorks: getPublishedResearchPapers(),
      activePaperCategory: 'all',
      paperUploadVisible: false,
      paperUploadFiles: [],
      modelingKnowledgeIndex: 0,
      modelingKnowledgeSets: [
        [
          { key: 'modeling-abstraction', tag: '问题抽象', title: '建模问题定义', icon: 'el-icon-data-analysis', desc: '把真实场景转化为清晰的算法任务。' },
          { key: 'modeling-feature', tag: '特征工程', title: '数据与特征处理', icon: 'el-icon-s-operation', desc: '完成数据清洗、特征选择和样本组织。' },
          { key: 'modeling-algorithm', tag: '算法选择', title: '模型选择与训练', icon: 'el-icon-cpu', desc: '根据任务目标选择并训练合适算法模型。' },
          { key: 'modeling-evaluation', tag: '模型评价', title: '效果评估与优化', icon: 'el-icon-s-marketing', desc: '用指标解释模型效果并提出优化方案。' }
        ],
        [
          { key: 'modeling-classification', tag: '分类任务', title: '分类模型入门', icon: 'el-icon-collection-tag', desc: '理解二分类、多分类任务，以及准确率、召回率等指标。' },
          { key: 'modeling-regression', tag: '回归预测', title: '连续值预测', icon: 'el-icon-data-line', desc: '用线性回归、树模型等方法预测分数、销量或风险值。' },
          { key: 'modeling-clustering', tag: '聚类分析', title: '无监督分组', icon: 'el-icon-share', desc: '根据样本相似度自动发现群体结构和学习行为类型。' },
          { key: 'modeling-recommendation', tag: '推荐算法', title: '个性化推荐', icon: 'el-icon-guide', desc: '结合能力画像和学习记录生成课程资源推荐。' }
        ],
        [
          { key: 'modeling-train-test', tag: '数据划分', title: '训练集与测试集', icon: 'el-icon-files', desc: '避免用测试数据训练模型，保证评估结果可信。' },
          { key: 'modeling-overfit', tag: '泛化能力', title: '过拟合识别', icon: 'el-icon-warning-outline', desc: '判断模型是否只记住样本，而不能处理新学习数据。' },
          { key: 'modeling-metric', tag: '评价指标', title: '指标选择方法', icon: 'el-icon-finished', desc: '根据任务选择准确率、F1、MAE、RMSE 或轮廓系数。' },
          { key: 'modeling-iteration', tag: '模型迭代', title: '调参与优化', icon: 'el-icon-refresh-right', desc: '根据评估结果调整特征、参数和模型结构。' }
        ]
      ],
      paperUploadForm: {
        title: '',
        author: '',
        className: '',
        researchCategory: '',
        description: '',
        file: null
      },
      paperUploadRules: {
        title: [{ required: true, message: '请输入论文标题', trigger: 'blur' }],
        author: [{ required: true, message: '请输入作者姓名', trigger: 'blur' }],
        className: [{ required: true, message: '请输入班级', trigger: 'blur' }],
        researchCategory: [{ required: true, message: '请选择论文方向', trigger: 'change' }],
        description: [{ required: true, message: '请填写论文简介', trigger: 'blur' }],
        file: [{ required: true, message: '请上传论文文件', trigger: 'change' }]
      },
      paperResearchCategories: [
        { key: 'all', label: '全部论文' },
        { key: 'ai-education', label: 'AI 教育应用' },
        { key: 'learning-analytics', label: '学习分析' },
        { key: 'large-model', label: '大模型应用' },
        { key: 'ai-ethics', label: 'AI 伦理' },
        { key: 'course-practice', label: '课程实践' }
      ],
      experimentLoading: false,
      experimentAssignments: [],
      practicalSummary: null,
      uploadDialogVisible: false,
      uploading: false,
      currentAssignment: null,
      uploadForm: { className: '', file: null },
      templateMap: {
        1: [
          { path: '/templates/1-AI创作应用实践.doc', name: '1-AI创作应用实践.doc' }
        ],
        2: [
          { path: '/templates/2-本地部署大模型操作手册.docx', name: '2-本地部署大模型操作手册.docx' },
          { path: '/templates/2-大模型本地部署 .doc', name: '2-大模型本地部署 .doc' }
        ],
        3: [
          { path: '/templates/3-智能客服智能体搭建流程操作手册.docx', name: '3-智能客服智能体搭建流程操作手册.docx' },
          { path: '/templates/3-实验三 AI Agent搭建.docx', name: '3-实验三 AI Agent搭建.docx' },
          { path: '/templates/3-实验中相关提示词.doc', name: '3-实验中相关提示词.doc' },
          { path: '/templates/3-智能仓储系统操作知识库.pdf', name: '3-智能仓储系统操作知识库.pdf' }
        ],
        4: [
          { path: '/templates/4-QCLAWQCLAW实践应用操作手册.docx', name: '4-QCLAWQCLAW实践应用操作手册.docx' },
          { path: '/templates/4-QCLAW实践应用实验报告.docx', name: '4-QCLAW实践应用实验报告.docx' }
        ],
        5: [
          { path: '/templates/5-参考代码BP神经网络识别手写字体.txt', name: '5-参考代码BP神经网络识别手写字体.txt' },
          { path: '/templates/5-实验五  基于BP神经网络的手写字体识别.doc', name: '5-实验五  基于BP神经网络的手写字体识别.doc' }
        ]
      },
      submissionForm: { title: '', url: '', desc: '' },
      submitDialogVisible: false,
      viewResourcesDialogVisible: false,
      loadingResources: false,
      approvedResources: [],
      realCaseForm: { lawKey: 'real-case', title: '', url: '', description: '' },
      realCaseDialogVisible: false,
      realCaseViewerVisible: false,
      realCaseSubmitting: false,
      realCasesLoading: false,
      approvedRealCases: [],
      paperStandards: [
        { icon: 'el-icon-reading', title: '课程关联', desc: '能清晰说明论文选题与《人工智能导论》章节知识的对应关系。' },
        { icon: 'el-icon-magic-stick', title: '创新价值', desc: '围绕真实学习、应用或伦理问题提出有辨识度的观点。' },
        { icon: 'el-icon-data-analysis', title: '论证完整', desc: '有研究问题、分析过程、案例材料和结论反思。' },
        { icon: 'el-icon-document-checked', title: '表达规范', desc: '结构完整、语言清晰、引用规范，适合公开展示。' }
      ],
      paperReviewSteps: [
        { index: '01', icon: 'el-icon-upload2', title: '学生提交', desc: '填写论文信息并上传 PDF、DOC 或 DOCX 文件。' },
        { index: '02', icon: 'el-icon-document-checked', title: '管理员审核', desc: '管理员检查内容质量、课程相关性和展示规范。' },
        { index: '03', icon: 'el-icon-view', title: '公开展示', desc: '审核通过后进入论文成果展示区，可点击查看详情。' }
      ],
      modules: [
        { key: 'data', index: '01', title: '数据', subtitle: '样本、标注、清洗与特征', icon: 'el-icon-coin', progress: 78, ribbon: { x: 112, y: 188, w: 210 } },
        { key: 'model', index: '02', title: '模型', subtitle: '学习、生成、评估与泛化', icon: 'el-icon-cpu', progress: 64, ribbon: { x: 616, y: 372, w: 168 } },
        { key: 'compute', index: '03', title: '算力', subtitle: '硬件、云端、边缘与部署', icon: 'el-icon-monitor', progress: 71, ribbon: { x: 1080, y: 188, w: 210 } }
      ],
      topIcons: [
        { key: 'search', icon: 'el-icon-search', position: { x: 340, y: 126, w: 54 } },
        { key: 'database', icon: 'el-icon-coin', position: { x: 450, y: 82, w: 64 } },
        { key: 'graph', icon: 'el-icon-share', position: { x: 640, y: 72, w: 70 } },
        { key: 'robot', icon: 'el-icon-cpu', position: { x: 815, y: 76, w: 64 } },
        { key: 'server', icon: 'el-icon-monitor', position: { x: 960, y: 95, w: 60 } },
        { key: 'cloud', icon: 'el-icon-cloudy', position: { x: 1070, y: 130, w: 64 } }
      ],
      leaves: [
        { id: 1, x: 540, y: 148, color: '#6abf40', rotate: -30 },
        { id: 2, x: 650, y: 166, color: '#4a90e2', rotate: -28 },
        { id: 3, x: 760, y: 148, color: '#6abf40', rotate: -30 },
        { id: 4, x: 870, y: 178, color: '#6abf40', rotate: -30 },
        { id: 5, x: 470, y: 236, color: '#4a90e2', rotate: -28 },
        { id: 6, x: 610, y: 250, color: '#6abf40', rotate: -30 },
        { id: 7, x: 790, y: 250, color: '#6abf40', rotate: -30 },
        { id: 8, x: 930, y: 236, color: '#4a90e2', rotate: -28 }
      ],
      leafHotspots: [
        { key: 'structured-data', title: '结构化数据', module: 'data', icon: 'el-icon-s-grid', x: 23.5, y: 27.2 },
        { key: 'unstructured-data', title: '非结构化数据', module: 'data', icon: 'el-icon-document', x: 27.8, y: 40.0 },
        { key: 'semi-structured-data', title: '半结构化数据', module: 'data', icon: 'el-icon-files', x: 31.4, y: 23.8 },
        { key: 'data-source', title: '数据获取', module: 'data', icon: 'el-icon-download', x: 40.0, y: 18.6 },
        { key: 'data-labeling', title: '数据标注', module: 'data', icon: 'el-icon-edit-outline', x: 44.8, y: 32.0 },
        { key: 'data-cleaning', title: '数据清洗', module: 'data', icon: 'el-icon-brush', x: 22.5, y: 51.2 },
        { key: 'feature-engineering', title: '特征工程', module: 'data', icon: 'el-icon-magic-stick', x: 30.8, y: 56.8 },
        { key: 'machine-learning', title: '机器学习', module: 'model', icon: 'el-icon-cpu', x: 51.6, y: 15.8 },
        { key: 'deep-learning', title: '深度学习', module: 'model', icon: 'el-icon-connection', x: 60.0, y: 29.6 },
        { key: 'generative-ai', title: '生成式 AI', module: 'model', icon: 'el-icon-star-on', x: 67.2, y: 22.2 },
        { key: 'overfitting', title: '过拟合泛化', module: 'model', icon: 'el-icon-warning-outline', x: 68.6, y: 41.2 },
        { key: 'metrics', title: '评价指标', module: 'model', icon: 'el-icon-data-analysis', x: 72.4, y: 52.8 },
        { key: 'gpu', title: 'GPU 算力', module: 'compute', icon: 'el-icon-monitor', x: 78.4, y: 26.2 },
        { key: 'tpu', title: 'TPU 芯片', module: 'compute', icon: 'el-icon-set-up', x: 82.6, y: 35.4 },
        { key: 'cloud-computing', title: '云端计算', module: 'compute', icon: 'el-icon-cloudy', x: 84.0, y: 46.0 },
        { key: 'edge-computing', title: '边缘计算', module: 'compute', icon: 'el-icon-position', x: 78.2, y: 58.2 },
        { key: 'compression', title: '模型压缩', module: 'compute', icon: 'el-icon-box', x: 80.8, y: 64.8 },
        { key: 'parallel', title: '并行推理', module: 'compute', icon: 'el-icon-s-operation', x: 70.0, y: 64.0 }
      ],
      // ===== 顶部能力概览板：AI 核心算法体系知识图谱数据 =====
      algorithmGraphCategories: [
        { name: '中心', color: '#3d5a80' },
        { name: '智能搜索策略', color: '#7aa7d1' },
        { name: '知识与不确定性推理', color: '#a99bd4' },
        { name: '传统机器学习基础', color: '#7fcbb3' },
        { name: '群智能与进化算法', color: '#e0b57a' },
        { name: '神经网络与深度学习', color: '#df9ab8' }
      ],
      algorithmGraphNodes: [
        // 中心节点（最左侧）
        { id: 'center', name: '人工智能导论\n核心算法体系', category: 0, x: 80, y: 195, description: '人工智能导论课程核心算法体系总览，涵盖五大算法板块。' },
        // 一级：智能搜索策略
        { id: 'search', name: '智能搜索策略', category: 1, x: 220, y: 55, description: '符号主义核心，研究如何在状态空间中高效找到目标解。' },
        // 一级：知识与不确定性推理
        { id: 'reasoning', name: '知识与不确定性推理', category: 2, x: 220, y: 125, description: '研究知识表示方法与在不确定信息下的推理机制。' },
        // 一级：传统机器学习基础
        { id: 'ml', name: '传统机器学习基础', category: 3, x: 220, y: 195, description: '从数据中学习规律的核心方法，含监督、无监督与强化学习。' },
        // 一级：群智能与进化算法
        { id: 'swarm', name: '群智能与进化算法', category: 4, x: 220, y: 265, description: '受生物进化与群体智能启发的优化算法体系。' },
        // 一级：神经网络与深度学习
        { id: 'dl', name: '神经网络与深度学习', category: 5, x: 220, y: 335, description: '课程压轴板块，从基础 ANN 到 CNN、RNN 与注意力机制。' },

        // 二级：智能搜索策略（向右展开）
        { id: 'uninformed', name: '无信息搜索', category: 1, x: 430, y: 28, description: '盲目搜索：广度优先、深度优先、一致代价搜索。' },
        { id: 'heuristic', name: '启发式搜索', category: 1, x: 430, y: 55, description: 'A* 算法、贪婪最佳优先搜索等智能搜索策略。' },
        { id: 'game', name: '博弈对抗搜索', category: 1, x: 430, y: 82, description: 'Minimax、Alpha-Beta 剪枝等博弈树搜索。' },

        // 二级：知识与不确定性推理
        { id: 'logic', name: '逻辑推理', category: 2, x: 430, y: 105, description: '命题逻辑、一阶逻辑、归结原理等确定性推理。' },
        { id: 'probabilistic', name: '概率与时序推理', category: 2, x: 430, y: 145, description: '贝叶斯网络、隐马尔可夫、动态贝叶斯网络。' },

        // 二级：传统机器学习基础
        { id: 'supervised', name: '监督学习', category: 3, x: 430, y: 165, description: '分类与回归：KNN、决策树、SVM、朴素贝叶斯。' },
        { id: 'unsupervised', name: '无监督学习', category: 3, x: 430, y: 195, description: '聚类与降维：K-Means、层次聚类、PCA。' },
        { id: 'rl-basic', name: '基础强化学习', category: 3, x: 430, y: 225, description: 'MDP、Q-Learning、策略迭代与值迭代。' },

        // 二级：群智能与进化算法
        { id: 'evolutionary', name: '进化优化算法', category: 4, x: 430, y: 245, description: '遗传算法、进化策略、差分进化。' },
        { id: 'swarm-opt', name: '群智能优化算法', category: 4, x: 430, y: 285, description: '粒子群优化、蚁群算法、人工蜂群。' },

        // 二级：神经网络与深度学习
        { id: 'ann', name: '基础人工神经网络', category: 5, x: 430, y: 305, description: '感知机、多层前馈网络、反向传播算法。' },
        { id: 'cnn', name: '卷积神经网络', category: 5, x: 430, y: 335, description: 'CNN 在视觉任务中的应用：LeNet、AlexNet、ResNet。' },
        { id: 'rnn-attention', name: '循环与注意力网络', category: 5, x: 430, y: 365, description: 'RNN、LSTM、Transformer 与注意力机制。' }
      ],
      algorithmGraphLinks: [
        // 中心 → 一级
        { source: 'center', target: 'search' },
        { source: 'center', target: 'reasoning' },
        { source: 'center', target: 'ml' },
        { source: 'center', target: 'swarm' },
        { source: 'center', target: 'dl' },

        // 智能搜索 → 二级
        { source: 'search', target: 'uninformed' },
        { source: 'search', target: 'heuristic' },
        { source: 'search', target: 'game' },

        // 知识推理 → 二级
        { source: 'reasoning', target: 'logic' },
        { source: 'reasoning', target: 'probabilistic' },

        // 机器学习 → 二级
        { source: 'ml', target: 'supervised' },
        { source: 'ml', target: 'unsupervised' },
        { source: 'ml', target: 'rl-basic' },

        // 群智能 → 二级
        { source: 'swarm', target: 'evolutionary' },
        { source: 'swarm', target: 'swarm-opt' },

        // 深度学习 → 二级
        { source: 'dl', target: 'ann' },
        { source: 'dl', target: 'cnn' },
        { source: 'dl', target: 'rnn-attention' }
      ],
      // ===== 学习层：5 大模块横向标签 =====
      activeLearningTab: 'search',
      // 学习状态映射表：{ [nodeKey]: { status, startedAt, completedAt, source } }
      // status: 'not_started' | 'learning' | 'completed'
      learningStatusMap: {},
      learningTabs: [
        { key: 'search', name: '智能搜索策略', icon: 'el-icon-search', color: '#3b82f6', intro: '符号主义核心，研究如何在状态空间中高效找到目标解。' },
        { key: 'reasoning', name: '知识与不确定性推理', icon: 'el-icon-cpu', color: '#8b5cf6', intro: '研究知识表示方法与在不确定信息下的推理机制。' },
        { key: 'ml', name: '传统机器学习基础', icon: 'el-icon-data-analysis', color: '#10b981', intro: '从数据中学习规律的核心方法，含监督、无监督与强化学习。' },
        { key: 'swarm', name: '群智能与进化算法', icon: 'el-icon-share', color: '#f59e0b', intro: '受生物进化与群体智能启发的优化算法体系。' },
        { key: 'dl', name: '神经网络与深度学习', icon: 'el-icon-connection', color: '#ec4899', intro: '课程压轴板块，从基础 ANN 到 CNN、RNN 与注意力机制。' }
      ],
      // 各模块下的知识点卡片（cover 字段留空，用模块色占位）
      learningCards: [
        // 智能搜索策略
        { id: 'uninformed', category: 'search', name: '无信息搜索', cover: '', description: '盲目搜索：广度优先、深度优先、一致代价搜索。', difficulty: '入门', duration: '25 分钟', tags: ['BFS', 'DFS', '一致代价'] },
        { id: 'heuristic', category: 'search', name: '启发式搜索', cover: '', description: 'A* 算法、贪婪最佳优先搜索等智能搜索策略。', difficulty: '进阶', duration: '35 分钟', tags: ['A*', '启发函数'] },
        { id: 'game', category: 'search', name: '博弈对抗搜索', cover: '', description: 'Minimax、Alpha-Beta 剪枝等博弈树搜索。', difficulty: '进阶', duration: '40 分钟', tags: ['Minimax', 'Alpha-Beta'] },
        // 知识与不确定性推理
        { id: 'logic', category: 'reasoning', name: '逻辑推理', cover: '', description: '命题逻辑、一阶逻辑、归结原理等确定性推理。', difficulty: '进阶', duration: '35 分钟', tags: ['命题逻辑', '一阶逻辑'] },
        { id: 'probabilistic', category: 'reasoning', name: '概率与时序推理', cover: '', description: '贝叶斯网络、隐马尔可夫、动态贝叶斯网络。', difficulty: '高级', duration: '45 分钟', tags: ['贝叶斯', 'HMM'] },
        // 传统机器学习基础
        { id: 'supervised', category: 'ml', name: '监督学习', cover: '', description: '分类与回归：KNN、决策树、SVM、朴素贝叶斯。', difficulty: '入门', duration: '40 分钟', tags: ['KNN', '决策树', 'SVM'] },
        { id: 'unsupervised', category: 'ml', name: '无监督学习', cover: '', description: '聚类与降维：K-Means、层次聚类、PCA。', difficulty: '进阶', duration: '35 分钟', tags: ['K-Means', 'PCA'] },
        { id: 'rl-basic', category: 'ml', name: '基础强化学习', cover: '', description: 'MDP、Q-Learning、策略迭代与值迭代。', difficulty: '高级', duration: '50 分钟', tags: ['MDP', 'Q-Learning'] },
        // 群智能与进化算法
        { id: 'evolutionary', category: 'swarm', name: '进化优化算法', cover: '', description: '遗传算法、进化策略、差分进化。', difficulty: '进阶', duration: '40 分钟', tags: ['遗传算法', '差分进化'] },
        { id: 'swarm-opt', category: 'swarm', name: '群智能优化算法', cover: '', description: '粒子群优化、蚁群算法、人工蜂群。', difficulty: '进阶', duration: '40 分钟', tags: ['PSO', '蚁群'] },
        // 神经网络与深度学习
        { id: 'ann', category: 'dl', name: '基础人工神经网络', cover: '', description: '感知机、多层前馈网络、反向传播算法。', difficulty: '进阶', duration: '45 分钟', tags: ['感知机', 'BP'] },
        { id: 'cnn', category: 'dl', name: '卷积神经网络', cover: '', description: 'CNN 在视觉任务中的应用：LeNet、AlexNet、ResNet。', difficulty: '高级', duration: '50 分钟', tags: ['LeNet', 'ResNet'] },
        { id: 'rnn-attention', category: 'dl', name: '循环与注意力网络', cover: '', description: 'RNN、LSTM、Transformer 与注意力机制。', difficulty: '高级', duration: '55 分钟', tags: ['LSTM', 'Transformer'] }
      ],
      // ===== 算法建模实践工坊 =====
      algoPracticeTab: 'search',
      algoPracticeAssignments: [],
      algoPracticeLoading: false,
      algoPracticeDialogVisible: false,
      currentAlgoPractice: null,
      algoUploadForm: { className: '', file: null },
      algoUploading: false
    }
  },
  computed: {
    // 学习层：当前选中的模块标签
    currentLearningTab() {
      return this.learningTabs.find(t => t.key === this.activeLearningTab) || this.learningTabs[0]
    },
    // 学习层：当前模块下的知识点卡片
    currentLearningCards() {
      return this.learningCards.filter(c => c.category === this.activeLearningTab)
    },
    // 实践层：当前模块下的实践任务（按 sortOrder 映射到学习模块）
    currentAlgoPracticeCards() {
      const moduleMap = {
        1: 'search', 2: 'search', 3: 'search',
        4: 'reasoning', 5: 'reasoning',
        6: 'ml', 7: 'ml', 8: 'ml',
        9: 'swarm', 10: 'swarm',
        11: 'dl', 12: 'dl', 13: 'dl'
      }
      return this.algoPracticeAssignments.filter(a => moduleMap[a.sortOrder] === this.algoPracticeTab)
    },
    currentAbility() {
      const defaults = {
        moduleTitle: '能力培养模块',
        moduleDesc: '围绕《人工智能导论》课程，把能力拆成可学习、可实践、可评价的任务单元。',
        sceneTitle: '课程实践场景',
        sceneDesc: '让学生在真实任务里体现理解、分析、实现与反思能力。',
        rubricTitle: '评价维度',
        rubricDesc: '用于解释为什么测试后会影响该能力分数。'
      }
      return { ...defaults, ...(abilityProfiles[this.categoryId] || abilityProfiles[2]) }
    },
    isAdmin() {
      const user = JSON.parse(localStorage.getItem('user') || '{}')
      return user.role === 'admin' || user.role === 'ADMIN' || user.userType === 'admin'
    },
    selectedChapterResources() {
      return this.resources.filter(item => this.getChapterNumber(item.title) === (this.selectedNode.chapter || 1))
    },
    fallbackPapers() {
      return researchPapers.length ? getPublishedResearchPapers() : (this.currentAbility.papers || []).map((paper, index) => ({
        ...paper,
        id: `fallback-${index}`,
        sourceId: null,
        status: '已发布论文',
        statusType: 'published'
      }))
    },
    publishedPapers() {
      return this.paperWorks.length ? this.paperWorks : this.fallbackPapers
    },
    featuredPapers() {
      return this.publishedPapers.slice(0, 3)
    },
    paperCategoryTabs() {
      return this.paperResearchCategories.map(category => {
        const count = category.key === 'all'
          ? this.publishedPapers.length
          : this.publishedPapers.filter(paper => paper.categoryKey === category.key).length
        return { ...category, count }
      })
    },
    filteredPapers() {
      if (this.activePaperCategory === 'all') return this.publishedPapers
      return this.publishedPapers.filter(paper => paper.categoryKey === this.activePaperCategory)
    },
    ethicsWorkspaceTask() {
      if (this.categoryId !== 6) return ''
      const task = this.$route.query.ethicsTask
      return ['case', 'policy', 'discussion'].includes(task) ? task : ''
    },
    displayedModelingModules() {
      const sets = this.modelingKnowledgeSets || []
      return sets[this.modelingKnowledgeIndex % sets.length] || this.currentAbility.modules || []
    },
    innovationLearningCards() {
      const stats = getPaperReviewStats()
      return [
        {
          icon: 'el-icon-reading',
          label: '阅读成果',
          title: '论文成果学习',
          desc: '浏览已发布论文，学习优秀选题、论证方式和成果表达。',
          value: `${this.publishedPapers.length} 篇`,
          action: 'papers'
        },
        {
          icon: 'el-icon-upload2',
          label: '我的投稿',
          title: '论文审核状态',
          desc: '提交课程论文后，可由管理员审核并进入成果展示。',
          value: stats.pending ? `${stats.pending} 待审` : '可投稿',
          action: 'upload'
        },
        {
          icon: 'el-icon-edit-outline',
          label: '能力提升',
          title: '高阶创新测试',
          desc: '完成论文学习后进行测试，更新高阶创新能力维度分数。',
          value: '去测试',
          action: 'test'
        }
      ]
    },
    gradedCount() { return this.practicalSummary?.gradedCount || 0 },
    pendingCount() { return this.practicalSummary?.pendingCount || 0 },
    rejectedCount() { return this.practicalSummary?.rejectedCount || 0 },
    averageScoreText() {
      const score = this.practicalSummary?.experimentScore
      return score === null || score === undefined ? '0.00' : Number(score).toFixed(2)
    },
    testScoreText() {
      const score = this.practicalSummary?.testScore
      return score === null || score === undefined ? '0.00' : Number(score).toFixed(2)
    },
    finalPracticalScoreText() {
      const score = this.practicalSummary?.totalScore
      return score === null || score === undefined ? '0.00' : Number(score).toFixed(2)
    },
    unsubmittedCount() { return this.practicalSummary?.unsubmittedCount || 0 }
  },
  watch: {
    '$route.params.id': {
      immediate: true,
      handler() {
        this.setAbilityFromRoute()
      }
    },
    activeTab(val) {
      if (val === 'test' && !this.testLoaded) this.testLoaded = true
    }
  },
  created() {
    this.initTopics()
  },
  mounted() {
    this.loadResources()
    this.loadLearningStatus()
  },
  methods: {
    // 学习层：当前选中标签的激活样式（背景色 + 文字色）
    tabActiveStyle(tab) {
      return {
        background: tab.color,
        color: '#fff',
        borderColor: tab.color
      }
    },
    // 学习层：卡片占位封面样式（模块色渐变背景）
    coverPlaceholderStyle(card) {
      const tab = this.learningTabs.find(t => t.key === card.category) || this.currentLearningTab
      const color = tab.color
      return {
        background: `linear-gradient(135deg, ${color} 0%, ${this.lightenColor(color, 30)} 100%)`
      }
    },
    // 简单颜色变亮（用于占位渐变）
    lightenColor(hex, percent) {
      const num = parseInt(hex.replace('#', ''), 16)
      const r = Math.min(255, (num >> 16) + Math.round(255 * percent / 100))
      const g = Math.min(255, ((num >> 8) & 0xff) + Math.round(255 * percent / 100))
      const b = Math.min(255, (num & 0xff) + Math.round(255 * percent / 100))
      return `#${((r << 16) | (g << 8) | b).toString(16).padStart(6, '0')}`
    },
    // 学习层：点击知识点卡片
    openLearningCard(card) {
      // 第一次点击卡片自动标记为"学习中"
      const current = this.learningStatusMap[card.id]
      if (!current || current.status === 'not_started') {
        this.setLearningStatus(card.id, 'learning')
      }
      this.$router.push({
        path: `/ability/${this.categoryId}/knowledge/${card.id}`,
        query: { name: card.name }
      }).catch(() => {})
    },
    // 学习层：从 localStorage 加载学习状态
    loadLearningStatus() {
      try {
        const raw = localStorage.getItem('ability_learning_status_map')
        this.learningStatusMap = raw ? JSON.parse(raw) : {}
      } catch (e) {
        this.learningStatusMap = {}
      }
    },
    // 学习层：保存学习状态到 localStorage
    saveLearningStatus() {
      try {
        localStorage.setItem('ability_learning_status_map', JSON.stringify(this.learningStatusMap))
      } catch (e) {
        // 忽略存储失败
      }
    },
    // 学习层：设置某个知识点的学习状态
    setLearningStatus(nodeKey, status) {
      const now = new Date()
      const dateStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`
      const prev = this.learningStatusMap[nodeKey] || {}
      this.$set(this.learningStatusMap, nodeKey, {
        status,
        startedAt: prev.startedAt || (status !== 'not_started' ? dateStr : ''),
        completedAt: status === 'completed' ? dateStr : '',
        source: 'manual'
      })
      this.saveLearningStatus()
    },
    // 学习层：获取某个知识点的学习状态（默认未开始）
    getLearningStatus(nodeKey) {
      const item = this.learningStatusMap[nodeKey]
      return (item && item.status) || 'not_started'
    },
    // 学习层：状态码 → 中文标签
    statusLabel(status) {
      const map = {
        not_started: '未开始',
        learning: '学习中',
        completed: '已学完'
      }
      return map[status] || '未开始'
    },
    // 学习层：点击状态条循环切换状态（未开始 → 学习中 → 已学完 → 未开始）
    toggleLearningStatus(card, event) {
      if (event) {
        event.stopPropagation()
      }
      const current = this.getLearningStatus(card.id)
      const next = current === 'not_started' ? 'learning' : current === 'learning' ? 'completed' : 'not_started'
      this.setLearningStatus(card.id, next)
      const statusText = next === 'learning' ? '已标记为学习中' : next === 'completed' ? '已标记为已学完' : '已重置为未开始'
      this.$message.success(statusText)
    },
    // 顶部能力概览板：知识图谱节点点击事件
    handleGraphnodeClick(node) {
      // 中心节点不跳转
      if (node.id === 'center') return

      // 5 大模块节点：切换到对应标签并滚动到「算法知识地图」顶部
      const moduleKeys = ['search', 'reasoning', 'ml', 'swarm', 'dl']
      if (moduleKeys.includes(node.id)) {
        this.activeLearningTab = node.id
        // 等待 Vue 渲染更新后再滚动
        setTimeout(() => {
          const el = this.$refs.algorithmKnowledgeMap
          if (el) {
            el.scrollIntoView({ behavior: 'smooth', block: 'start' })
          }
        }, 100)
        return
      }

      // 二级知识点节点：跳转到能力知识详情页
      this.$router.push({
        path: `/ability/${this.categoryId}/knowledge/${node.id}`,
        query: { name: node.name }
      }).catch(() => {})
    },
    setAbilityFromRoute() {
      const id = Number(this.$route.params.id || 1)
      this.categoryId = id
      this.abilityName = id === 1 ? '专业知识能力' : (abilityProfiles[id]?.title || '能力学习')
      this.activeTab = id === 2 ? 'theory' : 'knowledge'
      this.testLoaded = false
      if (id === 2) {
        this.loadExperimentAssignments()
      }
      if (id === 4) this.loadAlgoPracticeAssignments()
      if (id === 3) this.loadPublishedPapers()
    },
    async loadExperimentAssignments() {
      this.experimentLoading = true
      try {
        const res = await api.experiment.getAssignments()
        if (res.code === 200) {
          this.experimentAssignments = (res.data || []).map(item => {
            if (item.submission && item.submission.filePath) {
              item.submission.filePath = item.submission.filePath.replace(/\\/g, '/')
            }
            return item
          })
          await this.loadPracticalSummary()
        }
      } catch (error) {
        console.error('加载实验作业失败:', error)
      } finally {
        this.experimentLoading = false
      }
    },
    async loadPracticalSummary() {
      try {
        const res = await api.experiment.getSummary()
        if (res.code === 200) {
          this.practicalSummary = res.data
        }
      } catch (error) {
        console.error('加载实践摘要失败:', error)
      }
    },
    // ===== 算法建模实践工坊 =====
    async loadAlgoPracticeAssignments() {
      this.algoPracticeLoading = true
      try {
        const res = await api.experiment.getAssignments('algorithm_modeling')
        if (res.code === 200) {
          this.algoPracticeAssignments = (res.data || []).map(item => {
            if (item.submission && item.submission.filePath) {
              item.submission.filePath = item.submission.filePath.replace(/\\/g, '/')
            }
            return item
          })
        }
      } catch (error) {
        console.error('加载算法建模实践任务失败:', error)
      } finally {
        this.algoPracticeLoading = false
      }
    },
    openAlgoPracticeDialog(item) {
      this.currentAlgoPractice = item
      this.algoUploadForm = { className: '', file: null }
      this.algoPracticeDialogVisible = true
      this.$nextTick(() => {
        if (this.$refs.algoPracticeUpload) {
          this.$refs.algoPracticeUpload.clearFiles()
        }
      })
    },
    handleAlgoFileChange(file) {
      this.algoUploadForm.file = file.raw
    },
    handleAlgoFileRemove() {
      this.algoUploadForm.file = null
    },
    handleAlgoFileExceed() {
      this.$message.warning('每次只能选择一个作业文件')
    },
    async submitAlgoAssignment() {
      if (!this.algoUploadForm.file) {
        this.$message.warning('请先选择作业文件')
        return
      }
      this.algoUploading = true
      try {
        const formData = new FormData()
        formData.append('file', this.algoUploadForm.file)
        if (this.algoUploadForm.className) {
          formData.append('className', this.algoUploadForm.className)
        }
        const res = await api.experiment.submit(this.currentAlgoPractice.id, formData)
        if (res.code === 200) {
          this.$message.success('提交成功，等待管理员审核')
          this.algoPracticeDialogVisible = false
          await this.loadAlgoPracticeAssignments()
        } else {
          this.$message.error(res.message || '提交失败')
        }
      } catch (error) {
        this.$message.error('提交失败：' + (error.message || '未知错误'))
      } finally {
        this.algoUploading = false
      }
    },
    resetAlgoPracticeDialog() {
      this.currentAlgoPractice = null
      this.algoUploadForm = { className: '', file: null }
    },
    openExperimentDetail(item) {
      this.$router.push(`/experiment/${item.id}`)
    },
    openUploadDialog(item) {
      this.currentAssignment = item
      this.uploadForm = { className: '', file: null }
      this.uploadDialogVisible = true
      this.$nextTick(() => {
        if (this.$refs.assignmentUpload) {
          this.$refs.assignmentUpload.clearFiles()
        }
      })
    },
    handleFileChange(file) {
      this.uploadForm.file = file.raw
    },
    handleFileRemove() {
      this.uploadForm.file = null
    },
    handleFileExceed() {
      this.$message.warning('每次只能选择一个作业文件')
    },
    async submitAssignment() {
      if (!this.uploadForm.file) {
        this.$message.warning('请先选择要上传的作业文件')
        return
      }
      const formData = new FormData()
      formData.append('file', this.uploadForm.file)
      if (this.uploadForm.className) {
        formData.append('className', this.uploadForm.className)
      }
      this.uploading = true
      try {
        const res = await api.experiment.submit(this.currentAssignment.id, formData)
        if (res.code === 200) {
          this.$message.success(res.message || '提交成功')
          this.uploadDialogVisible = false
          await this.loadExperimentAssignments()
          await this.loadPracticalSummary()
          this.activeTab = 'practice'
        } else {
          this.$message.error(res.message || '提交失败')
        }
      } catch (error) {
        this.$message.error('提交失败，请稍后重试')
      } finally {
        this.uploading = false
      }
    },
    resetUploadDialog() {
      this.currentAssignment = null
      this.uploadForm = { className: '', file: null }
      if (this.$refs.assignmentUpload) {
        this.$refs.assignmentUpload.clearFiles()
      }
    },
    getSubmissionText(submission) {
      if (!submission) return '未提交'
      const map = {
        pending: '待审核',
        graded: '已评分',
        rejected: '已打回'
      }
      return map[submission.status] || '未知'
    },
    getSubmissionTag(submission) {
      if (!submission) return 'info'
      const map = {
        pending: 'warning',
        graded: 'success',
        rejected: 'danger'
      }
      return map[submission.status] || 'info'
    },
    formatTime(value) {
      if (!value) return '暂无'
      return String(value).replace('T', ' ').slice(0, 19)
    },
    fileUrl(path) {
      if (!path) return ''
      if (/^https?:\/\//.test(path)) return path
      return `/api${path}`
    },
    downloadTemplate(tpl) {
      if (!tpl || !tpl.path) return
      const link = document.createElement('a')
      link.href = tpl.path
      link.download = tpl.name
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    },
    goToAbilityTest() {
      this.$router.push({
        path: '/test',
        query: {
          categoryId: this.categoryId,
          categoryName: this.abilityName
        }
      })
    },
    getExperimentIcon(experimentNo) {
      const icons = ['el-icon-brush', 'el-icon-download', 'el-icon-chat-line-round', 'el-icon-s-tools', 'el-icon-edit']
      return icons[(experimentNo - 1) % icons.length] || 'el-icon-s-opportunity'
    },
    openAbilityNode(item) {
      this.$router.push(`/ability/${this.categoryId}/knowledge/${item.key}`)
    },
    refreshModelingKnowledge() {
      const total = this.modelingKnowledgeSets.length || 1
      this.modelingKnowledgeIndex = (this.modelingKnowledgeIndex + 1) % total
      const group = this.modelingKnowledgeIndex + 1
      this.$message.success(`已刷新第 ${group} 组建模知识点`)
    },
    initTopics() {
      const custom = JSON.parse(localStorage.getItem(STORAGE_KEY) || '[]')
      this.topics = JSON.parse(JSON.stringify(baseTopics))
      custom.forEach(leaf => {
        const parent = this.topics.find(topic => topic.key === leaf.parentKey)
        if (parent) parent.children.push(leaf)
      })
      this.selectedNode = this.topics[0].children[0]
      this.selectedNode.path = '数据 / 数据类型'
      this.selectedNode.chapter = this.topics[0].chapter
      this.selectedNode.icon = 'el-icon-coin'
      this.selectedNode.videoTitle = '数据类型与人工智能基础'
      this.selectedNode.videoUrl = 'https://www.elementsofai.com/'
    },
    async loadResources() {
      this.loading = true
      try {
        const res = await api.resource.getList(1, 80)
        if (res.code === 200) this.resources = res.data.records || []
      } catch (error) {
        console.error('加载课程资源失败:', error)
      } finally {
        this.loading = false
      }
    },
    place(pos) {
      return {
        left: `${(pos.x / 1400) * 100}%`,
        top: `${(pos.y / 720) * 100}%`,
        width: `${(pos.w / 1400) * 100}%`
      }
    },
    hotspotStyle(node) {
      return {
        left: `${node.x}%`,
        top: `${node.y}%`
      }
    },
    selectHotspot(node) {
      this.$router.push(`/ability/${this.categoryId}/knowledge/${node.key}`)
      return

      const leaf = this.topics
        .flatMap(topic => topic.children)
        .find(item => item.key === node.key)

      if (leaf) {
        this.selectNode(leaf)
        return
      }

      this.selectedNode = {
        key: node.key,
        title: node.title,
        desc: '这个叶子节点已经预留交互入口，后续可以继续补充知识内容、PPT、DOCX 和视频资料。',
        points: ['知识入口', '课程资料', '后续补充'],
        chapter: 1,
        path: `${this.getModuleName(node.module)} / 叶子节点`,
        icon: this.getModuleIcon(node.module),
        videoTitle: `${node.title} 学习视频`,
        videoUrl: 'https://www.elementsofai.com/'
      }
      this.activeModuleKey = node.module
    },
    getModuleTopics(moduleKey) {
      return this.topics.filter(topic => topic.module === moduleKey)
    },
    getModuleLeafCount(moduleKey) {
      return this.getModuleTopics(moduleKey).reduce((sum, topic) => sum + topic.children.length, 0)
    },
    toggleModule(key) {
      this.activeModuleKey = key
      const firstTopic = this.topics.find(topic => topic.module === key)
      if (firstTopic) this.toggleTopic(firstTopic)
    },
    toggleTopic(topic) {
      this.activeModuleKey = topic.module
      this.openedTopicKey = this.openedTopicKey === topic.key ? '' : topic.key
      this.selectNode({
        key: topic.key,
        title: topic.title,
        desc: `${topic.title} 是 ${this.getModuleName(topic.module)} 分支下的核心标题，点击下拉项可以继续查看具体知识点。`,
        points: topic.children.map(item => item.title),
        chapter: topic.chapter,
        path: this.getModuleName(topic.module),
        icon: this.getModuleIcon(topic.module),
        videoTitle: `${topic.title} 学习视频`,
        videoUrl: 'https://www.elementsofai.com/'
      })
    },
    selectNode(node) {
      const parent = this.topics.find(topic => topic.children.some(child => child.key === node.key))
      this.selectedNode = {
        ...node,
        chapter: node.chapter || parent?.chapter || 1,
        path: node.path || `${this.getModuleName(parent?.module)} / ${parent?.title || '知识点'}`,
        icon: node.icon || this.getModuleIcon(parent?.module),
        points: node.points || ['概念理解', '案例分析', '课程应用'],
        videoTitle: node.videoTitle || `${node.title} 学习视频`,
        videoUrl: node.videoUrl || 'https://www.elementsofai.com/'
      }
      if (parent) {
        this.activeModuleKey = parent.module
        this.openedTopicKey = parent.key
      }
    },
    resetTree() {
      this.openedTopicKey = ''
      this.activeModuleKey = ''
    },
    getModuleName(module) {
      const map = { data: '数据', model: '模型', compute: '算力' }
      return map[module] || '知识体系'
    },
    getModuleIcon(module) {
      const map = { data: 'el-icon-coin', model: 'el-icon-cpu', compute: 'el-icon-monitor' }
      return map[module] || 'el-icon-reading'
    },
    openAddDialog() {
      this.newLeaf = { parentKey: this.openedTopicKey || this.topics[0].key, title: '', desc: '' }
      this.addDialogVisible = true
    },
    addLeaf() {
      if (!this.newLeaf.parentKey || !this.newLeaf.title.trim()) {
        this.$message.warning('请选择所属主题并填写知识名称')
        return
      }
      const leaf = {
        key: `custom-${Date.now()}`,
        parentKey: this.newLeaf.parentKey,
        title: this.newLeaf.title.trim(),
        desc: this.newLeaf.desc || '管理员新增的课程知识点。',
        points: ['新增知识', '课程拓展', '自主学习']
      }
      const custom = JSON.parse(localStorage.getItem(STORAGE_KEY) || '[]')
      custom.push(leaf)
      localStorage.setItem(STORAGE_KEY, JSON.stringify(custom))
      this.initTopics()
      this.selectNode(leaf)
      this.addDialogVisible = false
      this.$message.success('枝叶已添加')
    },
    getChapterNumber(title = '') {
      const match = String(title).match(/第\s*(\d+)\s*章/)
      return match ? Number(match[1]) : 0
    },
    getResourceByType(type) {
      return this.selectedChapterResources.find(item => {
        const fileType = String(item.fileType || '').toLowerCase()
        return type === 'ppt' ? fileType.includes('ppt') : fileType.includes('doc')
      })
    },
    getResourceTitle(type) {
      const resource = this.getResourceByType(type)
      if (resource) return resource.title
      return type === 'ppt' ? '暂无 PPT，前往资源中心查看' : '暂无 DOCX，前往资源中心查看'
    },
    openCourseResource(type) {
      const resource = this.getResourceByType(type)
      if (resource) window.open(api.resource.download(resource.id), '_blank')
      else this.$router.push('/resources')
    },
    openVideo() {
      window.open(this.selectedNode.videoUrl, '_blank', 'noopener,noreferrer')
    },
    async loadPublishedPapers() {
      this.paperLoading = true
      try {
        this.paperWorks = getPublishedResearchPapers()
      } catch (error) {
        console.error('加载论文成果失败:', error)
        this.paperWorks = getPublishedResearchPapers()
      } finally {
        this.paperLoading = false
      }
    },
    looksLikePaper(item = {}) {
      const text = `${item.title || ''} ${item.description || ''} ${item.categoryName || ''}`
      return /论文|研究|报告|课程|导论|学习分析|伦理|大模型|教育应用/.test(text)
    },
    normalizePaper(item) {
      const field = this.inferPaperField(item)
      return {
        id: `work-${item.id}`,
        sourceId: item.id,
        title: item.title,
        abstract: item.description || '该论文已通过管理员审核，点击卡片查看完整成果展示。',
        author: item.author || item.className || '课程小组',
        field,
        categoryKey: this.getPaperCategoryKey(field),
        status: '已发布论文',
        statusType: 'published'
      }
    },
    inferPaperField(item = {}) {
      const text = `${item.title || ''} ${item.description || ''}`
      if (/伦理|诚信|风险|边界|隐私/.test(text)) return 'AI 伦理'
      if (/大模型|DeepSeek|ChatGPT|生成式|AIGC/.test(text)) return '大模型应用'
      if (/评价|测试|画像|学习行为|学习分析/.test(text)) return '学习分析'
      if (/教育|课程|教学|预习|答疑/.test(text)) return 'AI 教育应用'
      if (/实验|项目|实践|应用/.test(text)) return '课程实践'
      return '课程论文'
    },
    getPaperCategoryKey(field) {
      const map = {
        'AI 教育应用': 'ai-education',
        '学习分析': 'learning-analytics',
        '大模型应用': 'large-model',
        'AI 伦理': 'ai-ethics',
        '课程实践': 'course-practice',
        '课程论文': 'course-practice'
      }
      return map[field] || 'course-practice'
    },
    openPaper(paper) {
      this.$router.push(`/research-paper/${paper.id}`)
    },
    handleInnovationLearning(action) {
      if (action === 'upload') {
        this.openPaperUploadDialog()
        return
      }
      if (action === 'test') {
        this.goToAbilityTest()
        return
      }
      const target = document.querySelector('.paper-browser')
      if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' })
    },
    openPaperUploadDialog() {
      const user = JSON.parse(localStorage.getItem('user') || '{}')
      this.paperUploadForm = {
        title: '',
        author: user.realName || user.name || '',
        className: user.className || '',
        researchCategory: '',
        description: '',
        file: null
      }
      this.paperUploadFiles = []
      this.paperUploadVisible = true
      this.$nextTick(() => this.$refs.paperUploadFormRef?.clearValidate())
    },
    handlePaperFileChange(file, fileList) {
      this.paperUploadFiles = fileList.slice(-1)
      this.paperUploadForm.file = this.paperUploadFiles[0]?.raw || null
      this.$refs.paperUploadFormRef?.validateField('file')
    },
    handlePaperFileRemove() {
      this.paperUploadFiles = []
      this.paperUploadForm.file = null
      this.$refs.paperUploadFormRef?.validateField('file')
    },
    handlePaperFileExceed(files) {
      this.paperUploadFiles = []
      const file = files[0]
      this.handlePaperFileChange({ name: file.name, raw: file }, [{ name: file.name, raw: file }])
    },
    submitPaperUpload() {
      this.$refs.paperUploadFormRef.validate(async valid => {
        if (!valid) return
        if (!this.paperUploadForm.file) {
          this.$message.warning('请上传论文文件')
          return
        }
        this.paperUploading = true
        try {
          addPaperSubmission(this.paperUploadForm)
          this.$message.success('论文已提交到管理后台审核，通过后将在展示区公开')
          this.paperUploadVisible = false
          this.paperUploadFiles = []
          this.loadPublishedPapers()
        } catch (error) {
          console.error('上传论文失败:', error)
          this.$message.error(error.response?.data?.message || '上传失败，请稍后重试')
        } finally {
          this.paperUploading = false
        }
      })
    },
    openSubmitDialog() {
      this.submissionForm = { title: '', url: '', desc: '' }
      this.submitDialogVisible = true
    },
    async openViewResourcesDialog() {
      this.viewResourcesDialogVisible = true
      this.loadingResources = true
      try {
        const res = await api.knowledgeGraph.getApprovedResources(this.categoryId)
        if (res.code === 200) {
          this.approvedResources = res.data || []
        }
      } catch (error) {
        console.error('加载资源失败:', error)
      } finally {
        this.loadingResources = false
      }
    },
    openEthicsWorkspace(task) {
      this.$router.push({
        path: `/ability/${this.categoryId}`,
        query: { ...this.$route.query, ethicsTask: task }
      })
    },
    closeEthicsWorkspace() {
      const query = { ...this.$route.query }
      delete query.ethicsTask
      this.$router.push({
        path: `/ability/${this.categoryId}`,
        query
      })
    },
    getEthicsTaskMeta(task) {
      const map = {
        case: { title: '识别风险案例', desc: '筛选案例、查看详情并完成结构化分析作答。' },
        policy: { title: '制定使用规范', desc: '根据场景与目标生成可执行的 AI 使用规范。' },
        discussion: { title: '完成伦理讨论', desc: '围绕议题发帖、回复、点赞并上传论证附件。' }
      }
      return map[task] || map.case
    },
    openLegalWebsite(url) {
      if (!url) {
        this.$message.warning('暂未配置网站链接')
        return
      }
      window.location.href = url
    },
    openRealCaseDialog() {
      this.realCaseForm = { lawKey: 'real-case', title: '', url: '', description: '' }
      this.realCaseDialogVisible = true
    },
    async submitRealCase() {
      if (this.realCaseSubmitting) return
      if (!this.realCaseForm.title.trim()) {
        this.$message.warning('请先填写案例标题')
        return
      }
      this.realCaseSubmitting = true
      try {
        const res = await api.lawCase.submitCase({
          lawKey: this.realCaseForm.lawKey,
          title: this.realCaseForm.title.trim(),
          url: this.realCaseForm.url.trim(),
          description: this.realCaseForm.description.trim()
        })
        const success = res && (res.code === 200 || res.code === 0)
        if (success) {
          this.$message.success('真实案例已提交，等待管理员审核')
          this.realCaseDialogVisible = false
        } else {
          this.$message.error(res.message || '提交失败，请稍后重试')
        }
      } catch (error) {
        this.$message.error(error.response?.data?.message || error.message || '提交失败，请稍后重试')
      } finally {
        this.realCaseSubmitting = false
      }
    },
    async loadApprovedRealCases() {
      try {
        const res = await api.lawCase.getApprovedCases()
        if (res && res.code === 200) {
          this.approvedRealCases = res.data || []
        }
      } catch (error) {
        console.error('加载真实案例失败:', error)
      } finally {
        this.realCasesLoading = false
      }
    },
    openRealCaseViewer() {
      this.realCaseViewerVisible = true
      this.realCasesLoading = true
      this.loadApprovedRealCases()
    },
    refreshEthicsLauncher() {
      this.loadApprovedRealCases()
    },
    formatLawCaseLabel(lawKey) {
      const map = {
        'real-case': '真实案例',
        'cyber-security': '网络安全法',
        'data-security': '数据安全法',
        'privacy': '个人信息保护法',
        'copyright': '著作权法'
      }
      return map[lawKey] || lawKey
    },
    async submitResource() {
      if (!this.submissionForm.title.trim()) {
        this.$message.warning('请填写资源标题')
        return
      }
      if (!this.submissionForm.url.trim()) {
        this.$message.warning('请填写资源链接')
        return
      }
      try {
        await api.knowledgeGraph.submitResource({
          title: this.submissionForm.title,
          url: this.submissionForm.url,
          description: this.submissionForm.desc,
          knowledgePointId: this.categoryId
        })
        this.submitDialogVisible = false
        this.$message.success('资源已提交，等待管理员审核')
      } catch (error) {
        this.$message.error('提交失败，请稍后重试')
      }
    },
    formatDate(dateStr) {
      if (!dateStr) return ''
      const date = new Date(dateStr)
      return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
    }
  }
}
</script>

<style scoped>
.ability-page {
  min-height: calc(100vh - 60px);
  padding: 20px;
  background: #f3f6fa;
}

.page-header,
.tree-card,
.detail-card,
.test-entry-card,
.test-section {
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.06);
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 14px;
  padding: 22px 24px;
}

.page-header h2 {
  margin: 0 0 8px;
  color: #1f2d3d;
  font-size: 26px;
}

.subtitle,
.tree-head p,
.test-entry-card p {
  margin: 0;
  color: #7b8794;
}

.header-actions {
  display: flex;
  gap: 10px;
}

.knowledge-section {
  display: grid;
  gap: 18px;
}

.ability-overview {
  display: grid;
  gap: 18px;
}

.ability-overview.practice {
  --ability-main: #2563eb;
  --ability-accent: #16a34a;
  --ability-soft: #eff6ff;
}

.ability-overview.innovation {
  --ability-main: #7c3aed;
  --ability-accent: #f97316;
  --ability-soft: #faf5ff;
}

.ability-overview.literacy {
  --ability-main: #b45309;
  --ability-accent: #f59e0b;
  --ability-soft: #f8fafc;
}

.ability-overview.application {
  --ability-main: #0f766e;
  --ability-accent: #22c55e;
  --ability-soft: #ecfdf5;
}

.ability-overview.safety {
  --ability-main: #b91c1c;
  --ability-accent: #f59e0b;
  --ability-soft: #fff7ed;
}

.overview-hero,
.ability-panel {
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.06);
}

.overview-hero {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  padding: 28px 32px;
  color: #fff;
  overflow: hidden;
}

.overview-hero.practice {
  background:
    linear-gradient(135deg, rgba(37, 99, 235, 0.94) 0%, rgba(22, 163, 74, 0.94) 100%),
    repeating-linear-gradient(90deg, transparent 0 34px, rgba(255, 255, 255, 0.12) 34px 36px);
}

.overview-hero.innovation {
  background:
    radial-gradient(circle at 82% 20%, rgba(255, 255, 255, 0.22), transparent 26%),
    linear-gradient(135deg, #7c3aed 0%, #f97316 100%);
}

.overview-hero.literacy {
  background:
    linear-gradient(135deg, #fffaf0 0%, #fef3c7 48%, #fde2d2 100%),
    linear-gradient(90deg, rgba(180, 83, 9, 0.08) 1px, transparent 1px);
  background-size: auto, 32px 32px;
  color: #273142;
  box-shadow: 0 14px 30px rgba(180, 83, 9, 0.08);
}

.overview-hero.literacy .hero-kicker,
.overview-hero.literacy p {
  color: #6b7280;
}

.overview-hero.application {
  background:
    linear-gradient(135deg, #0f766e 0%, #22c55e 100%),
    radial-gradient(circle, rgba(255, 255, 255, 0.22) 1px, transparent 1px);
  background-size: auto, 18px 18px;
}

.overview-hero.safety {
  display: block;
  width: 100%;
  padding: 0;
  background: none;
}

.safety-news-hero {
  position: relative;
  display: grid;
  grid-template-columns: minmax(340px, 0.82fr) minmax(0, 1.42fr);
  align-items: center;
  gap: 34px;
  width: 100%;
  box-sizing: border-box;
  min-height: 380px;
  padding: 34px 38px;
  border-radius: 8px;
  background:
    linear-gradient(135deg, rgba(15, 23, 42, 0.96) 0%, rgba(37, 99, 235, 0.88) 58%, rgba(20, 184, 166, 0.82) 100%),
    radial-gradient(circle at 76% 18%, rgba(255, 255, 255, 0.22), transparent 26%);
  color: #fff;
  overflow: hidden;
  box-shadow: 0 14px 34px rgba(15, 23, 42, 0.18);
}

.safety-news-hero::before {
  content: "";
  position: absolute;
  inset: 18px;
  border: 1px solid rgba(255, 255, 255, 0.14);
  border-radius: 8px;
  pointer-events: none;
}

.safety-hero-copy,
.safety-hero-carousel-wrap {
  position: relative;
  z-index: 1;
}

.safety-hero-copy h3 {
  margin: 0 0 14px;
  font-size: 38px;
  line-height: 1.18;
}

.safety-hero-copy p {
  max-width: 520px;
  margin: 0;
  color: rgba(255, 255, 255, 0.9);
  line-height: 1.85;
  font-size: 15px;
}

.safety-hero-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 18px;
}

.safety-hero-tags span {
  padding: 7px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-size: 12px;
  font-weight: 800;
}

.safety-hero-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-top: 24px;
}

.safety-hero-actions .el-button {
  border: 1px solid rgba(255, 255, 255, 0.32);
  background: rgba(255, 255, 255, 0.18);
  color: #fff;
  font-weight: 800;
}

.safety-hero-actions .el-button:hover,
.safety-hero-actions .el-button:focus {
  border-color: rgba(255, 255, 255, 0.72);
  background: rgba(255, 255, 255, 0.26);
  color: #fff;
}

.safety-hero-carousel-wrap {
  min-width: 0;
}

.safety-news-hero .hero-banner-carousel {
  width: 100%;
  border-radius: 8px;
  box-shadow: 0 20px 36px rgba(3, 7, 18, 0.22);
}

.paper-showcase-hero {
  position: relative;
  display: grid;
  grid-template-columns: minmax(360px, 0.85fr) minmax(0, 1.45fr) 150px;
  align-items: center;
  gap: 24px;
  min-height: 310px;
  padding: 34px 38px;
  border-radius: 8px;
  background:
    linear-gradient(135deg, rgba(124, 58, 237, 0.94) 0%, rgba(249, 115, 22, 0.92) 100%),
    radial-gradient(circle at 74% 18%, rgba(255, 255, 255, 0.28), transparent 24%);
  color: #fff;
  overflow: hidden;
  box-shadow: 0 14px 34px rgba(124, 58, 237, 0.18);
}

.paper-showcase-hero::before {
  content: "";
  position: absolute;
  inset: 18px;
  border: 1px solid rgba(255, 255, 255, 0.16);
  border-radius: 8px;
  pointer-events: none;
}

.paper-hero-copy {
  position: relative;
  z-index: 1;
}

.paper-hero-copy h3 {
  margin: 0 0 12px;
  font-size: 38px;
}

.paper-hero-copy p {
  max-width: 520px;
  margin: 0;
  color: rgba(255, 255, 255, 0.9);
  line-height: 1.8;
}

.paper-hero-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 18px;
}

.paper-hero-tags span {
  padding: 7px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-size: 12px;
  font-weight: 800;
}

.paper-upload-ghost {
  margin-top: 20px;
  border: 1px solid rgba(255, 255, 255, 0.32);
  background: rgba(255, 255, 255, 0.18);
  color: #fff;
  font-weight: 800;
}

.paper-upload-ghost:hover,
.paper-upload-ghost:focus {
  border-color: rgba(255, 255, 255, 0.72);
  background: rgba(255, 255, 255, 0.26);
  color: #fff;
}

.paper-display-board {
  position: relative;
  z-index: 1;
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.paper-card {
  min-height: 260px;
  padding: 16px;
  border: 1px solid rgba(255, 255, 255, 0.28);
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.92);
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  box-shadow: 0 16px 28px rgba(31, 45, 61, 0.16);
  transition: transform 0.18s ease, box-shadow 0.18s ease;
}

.paper-card-cover {
  display: grid;
  place-items: center;
  height: 92px;
  margin-bottom: 12px;
  overflow: hidden;
  border-radius: 8px;
  background: #f4f7fb;
}

.paper-card-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.paper-card-cover.empty {
  background:
    radial-gradient(circle at 76% 18%, rgba(249, 115, 22, 0.18), transparent 28%),
    linear-gradient(135deg, #f5f3ff, #eff6ff);
  color: #7c3aed;
  font-size: 34px;
}

.paper-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 22px 36px rgba(31, 45, 61, 0.22);
}

.paper-card > span {
  display: inline-block;
  margin-bottom: 12px;
  padding: 5px 9px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 800;
}

.paper-card > span.done {
  background: #ecfdf5;
  color: #059669;
}

.paper-card > span.progress {
  background: #fff7ed;
  color: #ea580c;
}

.paper-card > span.review {
  background: #eef2ff;
  color: #4f46e5;
}

.paper-card > span.published {
  background: #ecfdf5;
  color: #059669;
}

.paper-card strong {
  display: block;
  min-height: 46px;
  font-size: 16px;
  line-height: 1.45;
}

.paper-card p {
  display: -webkit-box;
  min-height: 62px;
  margin: 10px 0 12px;
  overflow: hidden;
  color: #64748b;
  line-height: 1.55;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 3;
}

.paper-card div {
  display: flex;
  justify-content: space-between;
  gap: 10px;
  color: #7c3aed;
  font-size: 12px;
}

.paper-card em,
.paper-card b {
  font-style: normal;
}

.paper-browser {
  padding: 24px;
}

.paper-browser-head {
  align-items: center;
}

.paper-browser-head h3 i {
  margin-right: 8px;
  color: var(--ability-main);
}

.paper-category-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 14px;
  padding: 12px 0 22px;
  border-bottom: 1px solid #e8eef5;
}

.paper-category-tabs button {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  min-width: 142px;
  padding: 12px 20px;
  border: 0;
  border-radius: 999px;
  background: #f3f6fb;
  color: #5f6b7a;
  font-size: 15px;
  font-weight: 800;
  cursor: pointer;
  transition: all 0.18s ease;
}

.paper-category-tabs button b {
  display: grid;
  place-items: center;
  min-width: 24px;
  height: 24px;
  padding: 0 8px;
  border-radius: 999px;
  background: #e8f2ff;
  color: #409eff;
}

.paper-category-tabs button.active {
  background: linear-gradient(135deg, #409eff, #7c3aed);
  color: #fff;
  box-shadow: 0 12px 26px rgba(64, 158, 255, 0.22);
}

.paper-category-tabs button.active b {
  background: rgba(255, 255, 255, 0.22);
  color: #fff;
}

.paper-gallery-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 18px;
  min-height: 220px;
  padding-top: 22px;
}

.paper-gallery-card {
  min-height: 330px;
  padding: 20px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background:
    linear-gradient(135deg, rgba(124, 58, 237, 0.04), rgba(249, 115, 22, 0.04)),
    #fff;
  text-align: left;
  cursor: pointer;
  box-shadow: 0 12px 24px rgba(31, 45, 61, 0.06);
  transition: transform 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease;
}

.paper-gallery-cover {
  display: grid;
  place-items: center;
  height: 128px;
  margin-bottom: 14px;
  overflow: hidden;
  border-radius: 8px;
  background: #f4f7fb;
}

.paper-gallery-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.paper-gallery-cover.empty {
  background:
    radial-gradient(circle at 82% 18%, rgba(124, 58, 237, 0.16), transparent 28%),
    linear-gradient(135deg, #f8fafc, #eef6ff);
  color: #7c3aed;
  font-size: 42px;
}

.paper-gallery-card:hover {
  transform: translateY(-4px);
  border-color: rgba(124, 58, 237, 0.38);
  box-shadow: 0 18px 32px rgba(31, 45, 61, 0.12);
}

.paper-gallery-card > span {
  display: inline-block;
  margin-bottom: 14px;
  padding: 6px 12px;
  border-radius: 999px;
  background: #ecfdf5;
  color: #059669;
  font-size: 12px;
  font-weight: 900;
}

.paper-gallery-card strong {
  display: block;
  min-height: 52px;
  color: #1f2d3d;
  font-size: 18px;
  line-height: 1.45;
}

.paper-gallery-card p {
  display: -webkit-box;
  min-height: 66px;
  margin: 12px 0 16px;
  overflow: hidden;
  color: #64748b;
  line-height: 1.6;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 3;
}

.paper-gallery-card div {
  display: flex;
  justify-content: space-between;
  gap: 12px;
  color: #7c3aed;
  font-size: 13px;
  font-weight: 800;
}

.paper-gallery-card em,
.paper-gallery-card b {
  font-style: normal;
}

.paper-review-layout {
  align-items: stretch;
}

.paper-review-panel {
  position: relative;
  overflow: hidden;
}

.paper-review-panel::before {
  content: '';
  position: absolute;
  right: -90px;
  top: -90px;
  width: 190px;
  height: 190px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(249, 115, 22, 0.16), rgba(124, 58, 237, 0));
  pointer-events: none;
}

.paper-standard-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.paper-standard-grid > div {
  padding: 16px;
  border: 1px solid #e8eef5;
  border-radius: 8px;
  background: #fbfdff;
}

.paper-standard-grid i {
  display: grid;
  place-items: center;
  width: 38px;
  height: 38px;
  margin-bottom: 12px;
  border-radius: 8px;
  background: #f3e8ff;
  color: #7c3aed;
  font-size: 19px;
}

.paper-standard-grid strong,
.paper-review-steps strong {
  display: block;
  color: #1f2d3d;
  font-size: 16px;
}

.paper-standard-grid p,
.paper-review-steps p {
  margin: 8px 0 0;
  color: #64748b;
  line-height: 1.65;
}

.paper-review-steps {
  position: relative;
  display: grid;
  gap: 16px;
  padding-left: 20px;
}

.paper-review-steps::before {
  content: '';
  position: absolute;
  left: 40px;
  top: 24px;
  bottom: 24px;
  width: 2px;
  border-radius: 999px;
  background: linear-gradient(180deg, #7c3aed, #d45b8a, #f97316);
  opacity: 0.28;
}

.paper-review-steps > div {
  position: relative;
  display: grid;
  grid-template-columns: 42px minmax(0, 1fr);
  gap: 16px;
  align-items: stretch;
  padding: 0;
  border-radius: 8px;
  background: transparent;
}

.paper-review-steps span {
  position: relative;
  z-index: 1;
  align-self: center;
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 50%;
  background: linear-gradient(135deg, #7c3aed, #f97316);
  color: #fff;
  box-shadow: 0 10px 22px rgba(124, 58, 237, 0.18);
  font-weight: 900;
}

.paper-review-steps > div > div {
  position: relative;
  min-height: 82px;
  padding: 16px 18px 16px 54px;
  border: 1px solid #edf1f7;
  border-radius: 8px;
  background: linear-gradient(180deg, #fff, #fbfdff);
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.05);
}

.paper-review-steps > div > div > i {
  position: absolute;
  left: 18px;
  top: 18px;
  display: grid;
  place-items: center;
  width: 24px;
  height: 24px;
  border-radius: 7px;
  color: #7c3aed;
  background: #f3e8ff;
  font-size: 15px;
}

.paper-review-steps > div:nth-child(2) span {
  background: linear-gradient(135deg, #d946ef, #f97316);
}

.paper-review-steps > div:nth-child(2) > div > i {
  color: #d97706;
  background: #fff7ed;
}

.paper-review-steps > div:nth-child(3) span {
  background: linear-gradient(135deg, #409eff, #22c55e);
}

.paper-review-steps > div:nth-child(3) > div > i {
  color: #16a34a;
  background: #f0fdf4;
}

.innovation-learning-panel {
  position: relative;
  overflow: hidden;
  margin-top: 0;
}

.innovation-learning-panel::before {
  content: '';
  position: absolute;
  inset: 0;
  background:
    linear-gradient(90deg, rgba(124, 58, 237, 0.06), rgba(249, 115, 22, 0.04)),
    radial-gradient(circle at 92% 18%, rgba(249, 115, 22, 0.12), transparent 28%);
  pointer-events: none;
}

.innovation-learning-panel > * {
  position: relative;
  z-index: 1;
}

.innovation-learning-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.innovation-learning-grid button {
  display: grid;
  grid-template-columns: 46px minmax(0, 1fr) auto;
  gap: 14px;
  align-items: center;
  min-height: 118px;
  padding: 18px;
  border: 1px solid #e8eef5;
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.88);
  text-align: left;
  cursor: pointer;
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.05);
  transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
}

.innovation-learning-grid button:hover {
  transform: translateY(-2px);
  border-color: #c4b5fd;
  box-shadow: 0 16px 28px rgba(124, 58, 237, 0.12);
}

.innovation-learning-grid button > i {
  display: grid;
  place-items: center;
  width: 46px;
  height: 46px;
  border-radius: 8px;
  color: #7c3aed;
  background: #f3e8ff;
  font-size: 22px;
}

.innovation-learning-grid button:nth-child(2) > i {
  color: #d97706;
  background: #fff7ed;
}

.innovation-learning-grid button:nth-child(3) > i {
  color: #409eff;
  background: #eff6ff;
}

.innovation-learning-grid span,
.innovation-learning-grid strong,
.innovation-learning-grid p {
  display: block;
}

.innovation-learning-grid span {
  color: #8a94a6;
  font-size: 13px;
  font-weight: 800;
}

.innovation-learning-grid strong {
  margin-top: 4px;
  color: #1f2d3d;
  font-size: 18px;
  font-weight: 900;
}

.innovation-learning-grid p {
  margin: 7px 0 0;
  color: #64748b;
  line-height: 1.55;
}

.innovation-learning-grid em {
  align-self: start;
  padding: 7px 10px;
  border-radius: 999px;
  color: #7c3aed;
  background: #f3e8ff;
  font-style: normal;
  font-weight: 900;
  white-space: nowrap;
}

.paper-upload-dialog :deep(.el-dialog__body) {
  padding-bottom: 12px;
}

.paper-upload-dialog :deep(.el-upload),
.paper-upload-dialog :deep(.el-upload-dragger) {
  width: 100%;
}

.paper-upload-tip {
  display: grid;
  grid-template-columns: 42px minmax(0, 1fr);
  gap: 12px;
  margin-left: 96px;
  padding: 14px 16px;
  border-radius: 8px;
  background: #f4f5f7;
  color: #7b8794;
}

.paper-upload-tip i {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 50%;
  background: #909399;
  color: #fff;
  font-size: 20px;
}

.paper-upload-tip strong {
  color: #606266;
}

.paper-upload-tip p {
  margin: 4px 0 0;
  line-height: 1.6;
}

.paper-score {
  position: relative;
  z-index: 1;
  justify-self: center;
}

.hero-visual {
  display: flex;
  align-items: center;
  justify-content: center;
  min-width: 220px;
  min-height: 108px;
}

.hero-visual.practice {
  gap: 0;
}

.hero-visual.practice span {
  position: relative;
  display: grid;
  place-items: center;
  width: 68px;
  height: 68px;
  border: 2px solid rgba(255, 255, 255, 0.72);
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.15);
  font-weight: 800;
}

.hero-visual.practice span + span::before {
  content: "";
  position: absolute;
  right: 100%;
  width: 34px;
  height: 3px;
  background: rgba(255, 255, 255, 0.7);
}

.hero-visual.innovation {
  position: relative;
  gap: 10px;
}

.hero-visual.innovation > i {
  display: grid;
  place-items: center;
  width: 72px;
  height: 72px;
  border-radius: 22px;
  background: rgba(255, 255, 255, 0.2);
  font-size: 34px;
  transform: rotate(-8deg);
}

.hero-visual.innovation span,
.hero-visual.safety span {
  padding: 8px 12px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.18);
  font-weight: 800;
}

.hero-visual.literacy {
  display: grid;
  grid-template-columns: repeat(2, 88px);
  gap: 10px;
}

.hero-visual.literacy span {
  position: relative;
  padding: 10px;
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.16);
  font-size: 12px;
  font-weight: 800;
}

.hero-visual.literacy span::after {
  content: "";
  display: block;
  width: var(--score);
  height: 4px;
  margin-top: 8px;
  border-radius: 999px;
  background: #fff;
}

.hero-visual.application {
  display: grid;
  grid-template-columns: repeat(2, 54px);
  gap: 12px;
}

.hero-visual.application i {
  display: grid;
  place-items: center;
  width: 54px;
  height: 54px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.18);
  font-size: 26px;
}

.hero-visual.safety {
  gap: 10px;
}

.hero-visual.safety > i {
  display: grid;
  place-items: center;
  width: 84px;
  height: 94px;
  clip-path: polygon(50% 0, 92% 16%, 86% 72%, 50% 100%, 14% 72%, 8% 16%);
  background: rgba(255, 255, 255, 0.22);
  font-size: 36px;
}

.hero-kicker {
  display: inline-block;
  margin-bottom: 8px;
  color: rgba(255, 255, 255, 0.78);
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 1.5px;
  text-transform: uppercase;
}

.overview-hero h3 {
  margin: 0 0 10px;
  font-size: 28px;
}

.overview-hero p {
  max-width: 760px;
  margin: 0;
  line-height: 1.8;
  color: rgba(255, 255, 255, 0.9);
}

.hero-score {
  display: grid;
  place-items: center;
  width: 116px;
  height: 116px;
  flex: 0 0 116px;
  border: 1px solid rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.14);
  box-shadow: inset 0 0 0 8px rgba(255, 255, 255, 0.08);
}

.hero-score strong {
  font-size: 34px;
  line-height: 1;
}

.hero-score span {
  margin-top: -24px;
  color: rgba(255, 255, 255, 0.86);
  font-size: 13px;
}

.ability-panel {
  padding: 22px;
}

.section-head {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 18px;
}

.section-head h3 {
  margin: 0 0 6px;
  color: #1f2d3d;
  font-size: 20px;
}

.section-head p {
  margin: 0;
  color: #7b8794;
}

.module-card-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 14px;
}

.module-card-grid.practice {
  grid-template-columns: repeat(4, minmax(0, 1fr));
  counter-reset: practice-step;
}

.module-card-grid.innovation {
  grid-template-columns: 1.2fr 1fr 1fr;
  grid-auto-rows: minmax(118px, auto);
}

.module-card-grid.innovation .ability-module-card:first-child {
  grid-row: span 2;
}

.module-card-grid.literacy {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.module-card-grid.application {
  grid-template-columns: 1fr;
  position: relative;
}

.module-card-grid.application::before {
  content: "";
  position: absolute;
  left: 35px;
  top: 22px;
  bottom: 22px;
  width: 2px;
  background: linear-gradient(180deg, var(--ability-main), var(--ability-accent));
}

.module-card-grid.safety {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.ability-module-card {
  display: grid;
  grid-template-columns: 44px minmax(0, 1fr) 16px;
  align-items: center;
  gap: 12px;
  min-height: 132px;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  transition: transform 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease;
}

.ability-overview .ability-module-card:hover {
  border-color: var(--ability-main);
}

.module-card-grid.practice .ability-module-card {
  position: relative;
  padding-top: 28px;
}

.module-card-grid.practice .ability-module-card::before {
  counter-increment: practice-step;
  content: "STEP " counter(practice-step);
  position: absolute;
  left: 16px;
  top: 10px;
  color: var(--ability-main);
  font-size: 11px;
  font-weight: 900;
}

.module-card-grid.innovation .ability-module-card {
  background:
    linear-gradient(135deg, rgba(124, 58, 237, 0.06), rgba(249, 115, 22, 0.06)),
    #fff;
}

.module-card-grid.literacy .ability-module-card {
  min-height: 118px;
  border-left: 4px solid var(--ability-accent);
}

.module-card-grid.application .ability-module-card {
  grid-template-columns: 58px minmax(0, 1fr) 24px;
  margin-left: 8px;
  background: linear-gradient(90deg, #fff 0%, #f0fdfa 100%);
}

.module-card-grid.application .ability-module-card > i:first-child {
  position: relative;
  z-index: 1;
}

.module-card-grid.safety .ability-module-card {
  border-top: 4px solid var(--ability-accent);
  background: linear-gradient(180deg, #fffaf0, #fff);
}

.ability-module-card:hover {
  transform: translateY(-2px);
  border-color: #409eff;
  box-shadow: 0 12px 24px rgba(31, 45, 61, 0.1);
}

.ability-module-card > i:first-child {
  display: grid;
  place-items: center;
  width: 44px;
  height: 44px;
  border-radius: 8px;
  background: #eef6ff;
  color: #409eff;
  font-size: 22px;
}

.ability-overview .ability-module-card > i:first-child {
  background: color-mix(in srgb, var(--ability-main) 12%, #fff);
  color: var(--ability-main);
}

.ability-module-card span {
  display: inline-block;
  margin-bottom: 6px;
  color: #409eff;
  font-size: 12px;
  font-weight: 700;
}

.ability-module-card strong,
.ability-module-card p {
  display: block;
  margin: 0;
}

.ability-module-card strong {
  font-size: 16px;
}

.ability-module-card p {
  margin-top: 6px;
  color: #6b7a8c;
  font-size: 13px;
  line-height: 1.5;
}

.ability-two-col {
  display: grid;
  grid-template-columns: minmax(0, 1.15fr) minmax(360px, 0.85fr);
  gap: 18px;
}

.task-list {
  display: grid;
  gap: 12px;
}

.task-list.practice {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.task-list.innovation .task-item {
  border-style: dashed;
  background: #fff7ed;
}

.task-list.literacy {
  grid-template-columns: 1fr;
}

.task-list.application {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.task-list.safety .task-item {
  background: #fff7ed;
}

.task-item {
  display: flex;
  gap: 14px;
  padding: 14px;
  border: 1px solid #e9f0f7;
  border-radius: 8px;
  background: #f8fbff;
}

.task-item > span {
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  flex: 0 0 34px;
  border-radius: 8px;
  background: #409eff;
  color: #fff;
  font-weight: 800;
}

.ability-overview .task-item > span {
  background: var(--ability-main);
}

.task-list.literacy .task-item {
  display: grid;
  grid-template-columns: 42px minmax(0, 1fr);
  border-left: 4px solid var(--ability-accent);
}

.task-list.application .task-item {
  display: grid;
  align-content: start;
  min-height: 164px;
}

.task-list.safety .task-item > span {
  background: #b91c1c;
}

.task-item strong,
.task-item p {
  display: block;
  margin: 0;
}

.task-item p {
  margin-top: 6px;
  color: #6b7a8c;
  line-height: 1.6;
}

.rubric-list {
  display: grid;
  gap: 14px;
}

.rubric-list.innovation {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.rubric-list.innovation > div,
.rubric-list.literacy > div {
  grid-template-columns: 1fr;
  padding: 14px;
  border: 1px solid #e8eef5;
  border-radius: 8px;
  background: #fff;
}

.rubric-list.application > div {
  grid-template-columns: 108px minmax(0, 1fr) 44px;
  padding: 10px 12px;
  border-radius: 999px;
  background: #f0fdfa;
}

.rubric-list.safety > div {
  grid-template-columns: 92px minmax(0, 1fr) 44px;
  padding: 12px;
  border: 1px solid #fed7aa;
  border-radius: 8px;
  background: #fff7ed;
}

.rubric-list > div {
  display: grid;
  grid-template-columns: 96px minmax(0, 1fr) 44px;
  align-items: center;
  gap: 12px;
}

.rubric-list span {
  color: #1f2d3d;
  font-weight: 700;
}

.rubric-list em {
  color: #409eff;
  font-style: normal;
  font-weight: 800;
  text-align: right;
}

.ability-overview .rubric-list em {
  color: var(--ability-main);
}

.practice-lab {
  position: relative;
  overflow: hidden;
}

.practice-lab::before {
  content: "";
  position: absolute;
  left: 64px;
  right: 64px;
  top: 128px;
  height: 4px;
  border-radius: 999px;
  background: linear-gradient(90deg, #2563eb, #16a34a);
  opacity: 0.28;
}

.practice-flow {
  position: relative;
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 18px;
}

.practice-step-card {
  position: relative;
  z-index: 1;
  display: grid;
  gap: 10px;
  min-height: 178px;
  padding: 18px;
  border: 1px solid #dbeafe;
  border-radius: 8px;
  background: #fff;
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  box-shadow: 0 12px 26px rgba(37, 99, 235, 0.08);
}

.practice-step-card:hover {
  transform: translateY(-3px);
  border-color: #2563eb;
}

.practice-step-card > span {
  color: #2563eb;
  font-size: 12px;
  font-weight: 800;
}

.practice-step-card i {
  display: grid;
  place-items: center;
  width: 46px;
  height: 46px;
  border-radius: 10px;
  background: #eff6ff;
  color: #2563eb;
  font-size: 24px;
}

.practice-step-card strong,
.practice-step-card p {
  margin: 0;
}

.practice-step-card p {
  color: #64748b;
  line-height: 1.55;
}

.practice-board,
.application-grid,
.safety-console,
.literacy-profile {
  display: grid;
  gap: 18px;
}

.practice-board {
  grid-template-columns: minmax(0, 1fr) 360px;
}

.kanban-list {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.kanban-card {
  min-height: 142px;
  padding: 16px;
  border: 1px solid #dbeafe;
  border-radius: 8px;
  background: linear-gradient(180deg, #f8fbff 0%, #fff 100%);
}

.kanban-card span {
  display: inline-grid;
  place-items: center;
  width: 34px;
  height: 34px;
  margin-bottom: 14px;
  border-radius: 8px;
  background: #2563eb;
  color: #fff;
  font-weight: 900;
}

.kanban-card strong,
.kanban-card p,
.lab-score-panel h3 {
  display: block;
  margin: 0;
}

.kanban-card p {
  margin-top: 8px;
  color: #64748b;
  line-height: 1.6;
}

.lab-score-panel {
  align-content: start;
}

.lab-meter {
  position: relative;
  display: grid;
  grid-template-columns: 1fr auto;
  gap: 8px;
  margin-top: 18px;
  padding-bottom: 12px;
}

.lab-meter::after,
.lab-meter i {
  content: "";
  position: absolute;
  left: 0;
  bottom: 0;
  height: 7px;
  border-radius: 999px;
}

.lab-meter::after {
  width: 100%;
  background: #e2e8f0;
}

.lab-meter i {
  background: linear-gradient(90deg, #2563eb, #16a34a);
  z-index: 1;
}

.lab-meter b {
  color: #2563eb;
}

.innovation-canvas {
  position: relative;
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 18px;
  min-height: 420px;
  padding: 28px;
  border: 1px solid #eadcff;
  border-radius: 8px;
  background:
    radial-gradient(circle at 50% 48%, rgba(124, 58, 237, 0.13), transparent 24%),
    radial-gradient(circle at 82% 18%, rgba(249, 115, 22, 0.13), transparent 24%),
    #fff;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.06);
}

.canvas-center {
  grid-column: 2;
  grid-row: 1 / span 2;
  align-self: center;
  justify-self: center;
  width: min(300px, 100%);
  padding: 28px;
  border: 1px solid #eadcff;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  text-align: center;
  box-shadow: 0 18px 40px rgba(124, 58, 237, 0.14);
}

.canvas-center span {
  color: #7c3aed;
  font-weight: 900;
}

.canvas-center strong {
  display: block;
  margin: 10px 0;
  color: #1f2d3d;
  font-size: 22px;
}

.canvas-center p {
  margin: 0;
  color: #64748b;
  line-height: 1.7;
}

.idea-node {
  min-height: 152px;
  padding: 18px;
  border: 1px dashed #d8b4fe;
  border-radius: 8px;
  background: #fff;
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
}

.idea-node:hover {
  border-style: solid;
  border-color: #7c3aed;
  box-shadow: 0 12px 28px rgba(124, 58, 237, 0.14);
}

.idea-node i {
  color: #f97316;
  font-size: 24px;
}

.idea-node span,
.idea-node strong,
.idea-node p {
  display: block;
}

.idea-node span {
  margin: 10px 0 6px;
  color: #7c3aed;
  font-size: 12px;
  font-weight: 800;
}

.idea-node p {
  margin: 8px 0 0;
  color: #64748b;
  line-height: 1.55;
}

.innovation-radar {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.innovation-radar div {
  display: grid;
  place-items: center;
  min-height: 112px;
  border: 1px solid #eadcff;
  border-radius: 50%;
  background: radial-gradient(circle, #fff 0%, #faf5ff 100%);
}

.innovation-radar b {
  color: #7c3aed;
  font-size: 28px;
}

.innovation-radar span {
  color: #64748b;
  font-weight: 700;
}

.modeling-learning-center {
  overflow: hidden;
  border-color: #e8edf6;
  background: #fff;
  box-shadow: 0 14px 34px rgba(15, 23, 42, 0.04);
}

/* ===== 学习层：横向标签 + 卡片网格 ===== */
.learning-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin: 4px 0 18px;
  padding-bottom: 16px;
  border-bottom: 1px solid #eef2f7;
}

.learning-tab {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 9px 16px;
  border: 1px solid #e2e8f0;
  border-radius: 999px;
  background: #fff;
  color: #475569;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.learning-tab i {
  font-size: 14px;
}

.learning-tab:hover {
  border-color: #94a3b8;
  color: #1e293b;
}

.learning-tab.active {
  color: #fff;
  font-weight: 600;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
}

.learning-current-module {
  margin-bottom: 18px;
  padding: 14px 16px;
  background: #f8fafc;
  border-left: 3px solid #3b82f6;
  border-radius: 0 8px 8px 0;
}

.module-title-row {
  display: flex;
  align-items: center;
  gap: 10px;
}

.module-prefix {
  font-size: 12px;
  font-weight: 600;
  letter-spacing: 1px;
}

.module-arrow {
  color: #94a3b8;
  font-size: 14px;
}

.module-title-row h4 {
  margin: 0;
  font-size: 18px;
  font-weight: 700;
  color: #1e293b;
}

.module-intro {
  margin: 6px 0 0;
  font-size: 13px;
  color: #64748b;
  line-height: 1.6;
}

.learning-card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
  gap: 16px;
}

.learning-card {
  display: flex;
  flex-direction: column;
  padding: 0;
  border: 1px solid #e5edf5;
  border-radius: 12px;
  background: #fff;
  text-align: left;
  cursor: pointer;
  overflow: hidden;
  transition: all 0.25s;
}

.learning-card:hover {
  transform: translateY(-3px);
  border-color: #c7d2fe;
  box-shadow: 0 12px 28px rgba(15, 23, 42, 0.1);
}

.learning-card-cover {
  position: relative;
  height: 140px;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
}

.learning-card-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.learning-card-cover.empty i {
  font-size: 48px;
  color: rgba(255, 255, 255, 0.85);
}

.learning-card-body {
  padding: 14px 16px 16px;
}

.learning-card-body h5 {
  margin: 0 0 6px;
  font-size: 16px;
  font-weight: 700;
  color: #1e293b;
}

.learning-card-body p {
  margin: 0 0 10px;
  font-size: 12.5px;
  line-height: 1.6;
  color: #64748b;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.learning-card-meta {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 8px;
}

.meta-difficulty {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 4px;
  font-size: 11px;
  font-weight: 600;
}

.meta-difficulty.入门 {
  background: #dcfce7;
  color: #16a34a;
}

.meta-difficulty.进阶 {
  background: #fef3c7;
  color: #d97706;
}

.meta-difficulty.高级 {
  background: #fee2e2;
  color: #dc2626;
}

.meta-duration {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #64748b;
}

.meta-duration i {
  font-size: 12px;
}

.learning-card-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.learning-card-tags span {
  font-size: 11px;
  color: #64748b;
  background: #f1f5f9;
  padding: 2px 8px;
  border-radius: 4px;
}

/* ===== 学习状态条 ===== */
.learning-status-bar {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  margin-top: auto;
  border-top: 1px solid #eef2f7;
  background: #f8fafc;
  color: #64748b;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.2s;
  user-select: none;
}

.learning-status-bar:hover {
  background: #f1f5f9;
}

.learning-status-bar .status-icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 18px;
  height: 18px;
  border-radius: 50%;
  font-size: 11px;
  flex-shrink: 0;
}

.learning-status-bar .status-text {
  flex: 1;
  font-weight: 500;
}

.learning-status-bar .status-action-hint {
  font-size: 11px;
  color: #cbd5e1;
  padding: 2px 8px;
  border: 1px solid #e2e8f0;
  border-radius: 4px;
  transition: all 0.2s;
}

.learning-status-bar:hover .status-action-hint {
  color: #475569;
  border-color: #cbd5e1;
}

/* 三档状态色 */
.learning-status-bar.not_started {
  background: #f8fafc;
  color: #94a3b8;
}

.learning-status-bar.not_started .status-icon {
  background: #e2e8f0;
  color: #94a3b8;
}

.learning-status-bar.learning {
  background: #eff6ff;
  color: #2563eb;
  border-top-color: #dbeafe;
}

.learning-status-bar.learning .status-icon {
  background: #3b82f6;
  color: #fff;
}

.learning-status-bar.learning .status-action-hint {
  color: #2563eb;
  border-color: #bfdbfe;
}

.learning-status-bar.completed {
  background: #f0fdf4;
  color: #16a34a;
  border-top-color: #dcfce7;
}

.learning-status-bar.completed .status-icon {
  background: #16a34a;
  color: #fff;
}

.learning-status-bar.completed .status-action-hint {
  color: #16a34a;
  border-color: #bbf7d0;
}

/* 已完成时整个卡片加左侧绿色提示条 */
.learning-card:has(.learning-status-bar.completed) {
  border-color: #bbf7d0;
  box-shadow: 0 12px 28px rgba(22, 163, 74, 0.12);
}

.learning-card:has(.learning-status-bar.learning) {
  border-color: #bfdbfe;
  box-shadow: 0 12px 28px rgba(59, 130, 246, 0.12);
}

/* ===== 顶部能力概览板样式 ===== */
.modeling-overview-panel {
  overflow: hidden;
  border-color: rgba(180, 83, 9, 0.12);
  background:
    linear-gradient(135deg, #fffaf0 0%, #fef3c7 48%, #fde2d2 100%),
    linear-gradient(90deg, rgba(180, 83, 9, 0.08) 1px, transparent 1px);
  background-size: auto, 32px 32px;
  color: #273142;
  box-shadow: 0 14px 30px rgba(180, 83, 9, 0.08);
}

.modeling-overview-grid {
  display: grid;
  grid-template-columns: 30% 70%;
  height: 460px;
  gap: 0;
}

.modeling-overview-left {
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 36px 32px;
  border-right: 1px solid rgba(180, 83, 9, 0.12);
  position: relative;
}

.modeling-overview-left::before {
  content: '';
  position: absolute;
  left: 0;
  top: 36px;
  bottom: 36px;
  width: 4px;
  background: linear-gradient(180deg, #f59e0b 0%, #b45309 100%);
  border-radius: 2px;
}

.modeling-overview-left .overview-kicker {
  font-size: 12px;
  letter-spacing: 2px;
  color: #b45309;
  font-weight: 600;
  margin-bottom: 14px;
  text-transform: uppercase;
}

.modeling-overview-left .overview-main-title {
  font-size: 28px;
  font-weight: 700;
  color: #273142;
  margin: 0 0 18px 0;
  line-height: 1.3;
}

.modeling-overview-left .overview-main-desc {
  font-size: 14px;
  line-height: 1.8;
  color: #6b7280;
  margin: 0 0 22px 0;
}

.modeling-overview-left .overview-hint {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 8px 14px;
  background: rgba(180, 83, 9, 0.08);
  border-radius: 8px;
  font-size: 12px;
  color: #b45309;
  width: fit-content;
}

.modeling-overview-left .overview-hint i {
  font-size: 14px;
}

.modeling-overview-right {
  position: relative;
  padding: 12px;
  height: 100%;
}

.modeling-overview-right .ability-knowledge-graph {
  width: 100%;
  height: 100%;
}

.modeling-head {
  align-items: center;
  margin-bottom: 4px;
}

.modeling-head .el-tag {
  border-color: #f1d6a8;
  background: #fffbeb;
  color: #b45309;
  font-weight: 800;
}

.modeling-refresh-btn {
  border-color: #f7c66f;
  background: linear-gradient(135deg, #fffaf0, #ffffff);
  color: #b65b00;
  font-weight: 800;
}

.modeling-refresh-btn:hover,
.modeling-refresh-btn:focus {
  border-color: #f59e0b;
  background: #fff4db;
  color: #9a4a00;
}

.modeling-workflow-grid {
  display: grid;
  grid-template-columns: minmax(340px, 0.82fr) minmax(0, 1.18fr);
  gap: 18px;
  align-items: stretch;
}

.modeling-course-card {
  display: grid;
  gap: 16px;
  align-content: start;
  min-height: 286px;
  padding: 24px;
  border-radius: 8px;
  background:
    radial-gradient(circle at top right, rgba(251, 191, 36, 0.24), transparent 32%),
    linear-gradient(135deg, #fffdf7 0%, #fff8e6 100%);
  color: #273142;
  border: 1px solid #f3cf89;
  box-shadow: 0 18px 34px rgba(217, 119, 6, 0.08);
}

.modeling-card-kicker {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #b45309;
}

.modeling-card-kicker span {
  display: inline-grid;
  place-items: center;
  width: 34px;
  height: 34px;
  border-radius: 50%;
  background: #f59e0b;
  color: #fff;
  font-size: 13px;
  font-weight: 900;
}

.modeling-card-kicker b {
  font-size: 12px;
  letter-spacing: 1px;
  text-transform: uppercase;
}

.modeling-course-card h3 {
  margin: 0;
  font-size: 24px;
  letter-spacing: 0;
}

.modeling-course-card p {
  margin: 0;
  color: #6b7280;
  line-height: 1.75;
}

.modeling-resource-actions {
  display: flex;
  gap: 8px;
  flex-shrink: 0;
}

.modeling-resource-actions button {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 6px 14px;
  border: 1px solid #e5d5b8;
  border-radius: 8px;
  background: #fffdf7;
  color: #92400e;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.2s;
}

.modeling-resource-actions button:hover {
  background: #fef3c7;
  border-color: #d97706;
}

.modeling-topic-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 12px;
}

.modeling-topic-grid button {
  display: grid;
  grid-template-columns: 44px minmax(0, 1fr);
  gap: 12px;
  min-height: 116px;
  padding: 16px;
  border: 1px solid #e8edf6;
  border-radius: 8px;
  background:
    linear-gradient(180deg, #ffffff 0%, #fbfdff 100%);
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.035);
}

.modeling-topic-grid button:hover {
  border-color: #d97706;
  box-shadow: 0 14px 30px rgba(180, 83, 9, 0.12);
  transform: translateY(-2px);
}

.modeling-topic-grid i {
  display: grid;
  place-items: center;
  width: 40px;
  height: 40px;
  border-radius: 8px;
  background: #fffbeb;
  color: #b45309;
  font-size: 20px;
}

.modeling-topic-grid span,
.modeling-topic-grid strong,
.modeling-topic-grid p {
  display: block;
}

.modeling-topic-grid span {
  color: #64748b;
  font-size: 12px;
  font-weight: 800;
}

.modeling-topic-grid p {
  margin: 0;
  color: #64748b;
  line-height: 1.55;
}

.modeling-experiment-panel {
  background: #fff;
  height: 100%;
  border-color: #e8edf6;
  box-shadow: 0 14px 34px rgba(15, 23, 42, 0.04);
}

.modeling-experiment-flow {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.modeling-experiment-flow > div {
  min-height: 170px;
  padding: 18px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  background: linear-gradient(180deg, #fff 0%, #f8fafc 100%);
}

.modeling-experiment-flow span {
  display: inline-grid;
  place-items: center;
  width: 36px;
  height: 36px;
  margin-bottom: 12px;
  border-radius: 50%;
  background: linear-gradient(135deg, #334155, #111827);
  color: #fff;
  font-size: 13px;
  font-weight: 900;
}

.modeling-experiment-flow strong,
.modeling-experiment-flow p {
  display: block;
  margin: 0;
}

.modeling-experiment-flow p {
  margin-top: 8px;
  color: #64748b;
  line-height: 1.6;
}

.modeling-bottom-grid {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 340px;
  gap: 18px;
}

.modeling-rubrics {
  display: grid;
  gap: 14px;
}

.modeling-rubrics div {
  display: grid;
  grid-template-columns: 108px minmax(0, 1fr) 48px;
  align-items: center;
  gap: 12px;
  padding: 12px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  background: #f8fafc;
}

.modeling-rubrics span {
  color: #1f2d3d;
  font-weight: 800;
}

.modeling-rubrics i {
  height: 8px;
  overflow: hidden;
  border-radius: 999px;
  background: #e2e8f0;
}

.modeling-rubrics b {
  display: block;
  height: 100%;
  border-radius: inherit;
  background: linear-gradient(90deg, #d97706, #f59e0b);
}

.modeling-rubrics em {
  color: #b45309;
  font-style: normal;
  font-weight: 900;
  text-align: right;
}

/* ===== 算法建模实践工坊 ===== */
.modeling-practice-panel {
  border-color: #e8d5b5;
  background: linear-gradient(135deg, #fffdf7, #ffffff);
}
.modeling-practice-panel .section-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  flex-wrap: wrap;
  gap: 16px;
  margin-bottom: 20px;
}
.modeling-practice-panel .panel-kicker {
  font-size: 12px;
  font-weight: 700;
  letter-spacing: 0.1em;
  color: #d97706;
  text-transform: uppercase;
}
.modeling-practice-panel .section-head h3 {
  margin: 4px 0 6px;
  font-size: 22px;
  color: #1f2937;
}
.modeling-practice-panel .section-head p {
  margin: 0;
  font-size: 14px;
  color: #6b7280;
  line-height: 1.6;
  max-width: 640px;
}
.practice-card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 16px;
  margin-top: 8px;
  min-height: 120px;
}
.practice-card {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 18px 20px;
  border: 1px solid #e5e7eb;
  border-radius: 12px;
  background: #ffffff;
  cursor: pointer;
  transition: all 0.25s;
}
.practice-card:hover {
  border-color: #d97706;
  box-shadow: 0 6px 20px rgba(217, 119, 6, 0.12);
  transform: translateY(-2px);
}
.practice-card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.practice-no {
  font-size: 12px;
  font-weight: 600;
  color: #92400e;
  background: #fef3c7;
  padding: 2px 8px;
  border-radius: 6px;
}
.practice-card h5 {
  margin: 0;
  font-size: 16px;
  color: #1f2937;
  font-weight: 600;
}
.practice-card-desc {
  margin: 0;
  font-size: 13px;
  color: #6b7280;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
.practice-card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: auto;
  padding-top: 8px;
  border-top: 1px solid #f3f4f6;
}
.practice-duration {
  font-size: 12px;
  color: #9ca3af;
}
.practice-enter {
  font-size: 13px;
  color: #d97706;
  font-weight: 500;
}
.practice-empty {
  grid-column: 1 / -1;
  text-align: center;
  padding: 40px;
  color: #9ca3af;
  font-size: 14px;
}

/* 实践详情弹窗 */
.algo-practice-dialog .practice-dialog-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #e5e7eb;
}
.algo-practice-dialog .practice-dialog-header h4 {
  margin: 4px 0 0;
  font-size: 18px;
  color: #1f2937;
}
.algo-practice-dialog .practice-dialog-section {
  margin-bottom: 18px;
}
.algo-practice-dialog .practice-dialog-section h5 {
  margin: 0 0 8px;
  font-size: 14px;
  color: #374151;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 6px;
}
.algo-practice-dialog .practice-dialog-section h5 i {
  color: #d97706;
}
.algo-practice-dialog .practice-dialog-section p {
  margin: 0;
  font-size: 13px;
  color: #4b5563;
  line-height: 1.7;
}
.practice-materials-placeholder {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 16px;
  background: #f9fafb;
  border: 1px dashed #d1d5db;
  border-radius: 8px;
  color: #9ca3af;
  font-size: 13px;
}
.practice-materials-placeholder i {
  font-size: 20px;
}
.submission-record {
  padding: 14px 16px;
  background: #f9fafb;
  border-radius: 8px;
  border: 1px solid #e5e7eb;
}
.submission-record .score-line {
  font-size: 14px;
  color: #6b7280;
  margin-bottom: 8px;
}
.submission-record .score-num {
  font-size: 28px;
  font-weight: 700;
  color: #d97706;
}
.submission-record .meta-line {
  font-size: 13px;
  color: #4b5563;
  margin-bottom: 4px;
}
.submission-record .comment-line {
  font-size: 13px;
  color: #6b7280;
  margin-top: 8px;
  padding-top: 8px;
  border-top: 1px solid #e5e7eb;
}

.modeling-test-panel {
  display: grid;
  align-content: center;
  gap: 14px;
  min-height: 260px;
  border-color: #f1d6a8;
  background:
    linear-gradient(135deg, #fffbeb, #ffffff),
    #fff;
}

.modeling-test-panel > span {
  color: #b45309;
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 1px;
  text-transform: uppercase;
}

.modeling-test-panel h3,
.modeling-test-panel p {
  margin: 0;
}

.modeling-test-panel h3 {
  color: #1f2d3d;
  font-size: 24px;
}

.modeling-test-panel p {
  color: #64748b;
  line-height: 1.7;
}

.modeling-test-panel .el-button {
  width: 100%;
  border-color: #d97706;
  background: linear-gradient(135deg, #d97706, #f59e0b);
}

.literacy-profile {
  grid-template-columns: 380px minmax(0, 1fr);
}

.learner-card {
  background:
    linear-gradient(180deg, rgba(51, 65, 85, 0.04), rgba(56, 189, 248, 0.06)),
    #fff;
}

.learner-card > span {
  color: #38bdf8;
  font-size: 12px;
  font-weight: 900;
  letter-spacing: 1px;
}

.learner-card h3 {
  margin: 8px 0;
  color: #1f2d3d;
  font-size: 24px;
}

.learner-card p {
  margin: 0 0 20px;
  color: #64748b;
  line-height: 1.7;
}

.profile-bars {
  display: grid;
  gap: 16px;
}

.profile-bars div {
  position: relative;
  display: grid;
  grid-template-columns: 88px 1fr 44px;
  gap: 10px;
  align-items: center;
}

.profile-bars div::before,
.profile-bars i {
  content: "";
  height: 8px;
  border-radius: 999px;
}

.profile-bars div::before {
  background: #e2e8f0;
}

.profile-bars i {
  position: absolute;
  left: 98px;
  background: linear-gradient(90deg, #334155, #38bdf8);
}

.profile-bars b {
  color: #334155;
}

.evidence-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.evidence-grid button {
  padding: 18px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  background: #fff;
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
}

.evidence-grid button:hover {
  border-color: #38bdf8;
  box-shadow: 0 12px 28px rgba(56, 189, 248, 0.12);
}

.evidence-grid i {
  color: #38bdf8;
  font-size: 24px;
}

.evidence-grid span,
.evidence-grid strong,
.evidence-grid p {
  display: block;
}

.evidence-grid span {
  margin-top: 12px;
  color: #64748b;
  font-size: 12px;
  font-weight: 800;
}

.evidence-grid p {
  margin: 8px 0 0;
  color: #64748b;
  line-height: 1.55;
}

.reflection-timeline > div:last-child {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.reflection-item {
  padding: 16px;
  border-left: 4px solid #38bdf8;
  border-radius: 8px;
  background: #f8fafc;
}

.reflection-item span {
  color: #38bdf8;
  font-weight: 900;
}

.reflection-item strong,
.reflection-item p {
  display: block;
  margin: 8px 0 0;
}

.reflection-item p {
  color: #64748b;
  line-height: 1.6;
}

.app-workbench {
  overflow: hidden;
}

.workflow-line {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 0;
  border: 1px solid #ccfbf1;
  border-radius: 12px;
  overflow: hidden;
}

.workflow-line button {
  position: relative;
  display: grid;
  gap: 10px;
  min-height: 150px;
  padding: 20px;
  border: 0;
  border-right: 1px solid #ccfbf1;
  background: linear-gradient(180deg, #f0fdfa 0%, #fff 100%);
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
}

.workflow-line button:last-child {
  border-right: 0;
}

.workflow-line button:hover {
  background: #ecfdf5;
}

.workflow-line button:not(:last-child)::after {
  content: "";
  position: absolute;
  right: -11px;
  top: 50%;
  width: 22px;
  height: 22px;
  border-top: 1px solid #ccfbf1;
  border-right: 1px solid #ccfbf1;
  background: #fff;
  transform: translateY(-50%) rotate(45deg);
  z-index: 1;
}

.workflow-line i {
  color: #0f766e;
  font-size: 28px;
}

.workflow-line span {
  color: #0f766e;
  font-size: 12px;
  font-weight: 900;
}

.application-grid {
  grid-template-columns: minmax(0, 1fr) 360px;
}

.tool-task {
  display: flex;
  gap: 12px;
  padding: 14px;
  border-bottom: 1px solid #e2e8f0;
}

.tool-task:last-child {
  border-bottom: 0;
}

.tool-task > i {
  color: #0f766e;
}

.tool-task strong,
.tool-task p {
  display: block;
  margin: 0;
}

.tool-task p {
  margin-top: 6px;
  color: #64748b;
  line-height: 1.6;
}

.tool-checklist h3,
.tool-checklist p {
  margin: 0;
}

.tool-checklist p {
  margin: 8px 0 18px;
  color: #64748b;
  line-height: 1.7;
}

.tool-checklist label {
  display: grid;
  grid-template-columns: 26px minmax(0, 1fr) 50px;
  gap: 10px;
  align-items: center;
  margin-bottom: 12px;
  padding: 12px;
  border-radius: 8px;
  background: #f0fdfa;
}

.tool-checklist i,
.tool-checklist b {
  color: #0f766e;
}

.safety-console {
  grid-template-columns: minmax(0, 1.02fr) minmax(520px, 0.98fr);
  align-items: stretch;
}

.risk-matrix {
  display: grid;
  align-content: start;
  gap: 18px;
  height: 100%;
  padding: 14px;
}

.risk-matrix .section-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 12px;
  border-bottom: 1px solid #e5edf5;
  margin-bottom: 8px;
}

.risk-matrix .section-head h3,
.risk-matrix .section-head p {
  max-width: 760px;
}

.section-actions {
  display: flex;
  gap: 10px;
  align-items: center;
  flex-shrink: 0;
}

.risk-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
  align-items: stretch;
}

.risk-grid button {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  justify-content: center;
  min-height: 160px;
  padding: 20px;
  border: 1px solid #fed7aa;
  border-radius: 16px;
  background: linear-gradient(180deg, #fff7ed 0%, #fff 100%);
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
}

.risk-grid button:hover {
  border-color: #b91c1c;
  box-shadow: 0 16px 28px rgba(185, 28, 28, 0.12);
  transform: translateY(-2px);
}

.risk-grid i {
  color: #b91c1c;
  font-size: 28px;
}

.risk-grid span {
  margin-top: 12px;
  color: #f59e0b;
  font-size: 12px;
  font-weight: 900;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.risk-grid strong {
  margin-top: 8px;
  font-size: 16px;
  font-weight: 600;
  color: #1f2d3d;
}

.risk-grid p {
  margin-top: 8px;
  color: #64748b;
  font-size: 13px;
  line-height: 1.6;
}

.ethics-panel h3 {
  margin: 0 0 16px;
  color: #1f2d3d;
}

.ethics-case {
  display: flex;
  gap: 12px;
  margin-bottom: 12px;
  padding: 14px;
  border-radius: 8px;
  background: #fff7ed;
}

.ethics-case > span {
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  flex: 0 0 34px;
  border-radius: 8px;
  background: #b91c1c;
  color: #fff;
  font-weight: 900;
}

.ethics-case strong,
.ethics-case p {
  display: block;
  margin: 0;
}

.ethics-case p {
  margin-top: 6px;
  color: #64748b;
  line-height: 1.55;
}

.ethics-rubrics {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 16px;
}

.ethics-rubrics em {
  padding: 7px 10px;
  border-radius: 999px;
  background: #fee2e2;
  color: #991b1b;
  font-style: normal;
  font-weight: 800;
}

.tree-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  padding: 18px 24px;
  border-bottom: 1px solid #e8eef5;
}

.tree-head h3 {
  margin: 0 0 6px;
  color: #1f2d3d;
  font-size: 22px;
}

.knowledge-map {
  padding: 26px 30px 30px;
  background:
    radial-gradient(circle at 16% 16%, rgba(22, 133, 217, 0.12), transparent 28%),
    radial-gradient(circle at 84% 12%, rgba(20, 145, 74, 0.12), transparent 30%),
    linear-gradient(180deg, #f7fbff 0%, #fff 72%);
}

.tree-image-map {
  padding: 18px 6px 24px;
  background: #fff;
}

.tree-toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 10px;
  padding: 0 18px;
  text-align: left;
}

.tree-toolbar strong {
  display: block;
  color: #1f2d3d;
  font-size: 20px;
}

.tree-toolbar span {
  color: #6b7a8c;
  font-size: 13px;
}

.tree-canvas {
  position: relative;
  width: min(1200px, 100%);
  margin: 0 auto;
  overflow: hidden;
  border-radius: 10px;
  background: transparent;
}

.tree-bg {
  display: block;
  width: 100%;
  height: auto;
  user-select: none;
  pointer-events: none;
}

.root-core {
  display: inline-flex;
  align-items: center;
  gap: 12px;
  width: fit-content;
  min-width: 0;
  margin: 0;
  padding: 9px 16px;
  border: 1px solid rgba(21, 72, 39, 0.14);
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.9);
  color: #173824;
  text-align: left;
  box-shadow: 0 12px 26px rgba(31, 45, 61, 0.12);
  backdrop-filter: blur(6px);
}

.root-core strong {
  display: block;
  color: #1f2d3d;
  font-size: 22px;
  line-height: 1;
}

.root-formula {
  display: block;
  margin-top: 0;
  font-size: 15px;
  font-weight: 800;
}

.root-formula em,
.root-formula b {
  font-style: normal;
}

.root-formula b {
  margin: 0 6px;
  color: #1f2d3d;
}

.root-formula .data {
  color: #1685d9;
}

.root-formula .model {
  color: #ef7d00;
}

.root-formula .compute {
  color: #14914a;
}

.leaf-hotspot {
  --leaf-color: #1685d9;
  position: absolute;
  z-index: 3;
  display: inline-flex;
  align-items: center;
  gap: 6px;
  max-width: 132px;
  padding: 5px 9px 5px 5px;
  border: 1px solid rgba(255, 255, 255, 0.72);
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.9);
  color: #1f2d3d;
  font-size: 11px;
  font-weight: 700;
  line-height: 1;
  box-shadow: 0 8px 16px rgba(31, 45, 61, 0.14);
  cursor: pointer;
  transform: translate(-50%, -50%);
  transition: transform 0.18s ease, box-shadow 0.18s ease, background 0.18s ease;
  backdrop-filter: blur(8px);
}

.leaf-hotspot.data { --leaf-color: #1685d9; }
.leaf-hotspot.model { --leaf-color: #ef7d00; }
.leaf-hotspot.compute { --leaf-color: #14914a; }

.leaf-hotspot:hover,
.leaf-hotspot.active {
  background: #fff;
  color: var(--leaf-color);
  box-shadow: 0 12px 24px rgba(31, 45, 61, 0.22), 0 0 0 4px color-mix(in srgb, var(--leaf-color) 18%, transparent);
  transform: translate(-50%, -50%) scale(1.04);
}

.leaf-icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 20px;
  height: 20px;
  flex: 0 0 20px;
  border-radius: 50%;
  background: color-mix(in srgb, var(--leaf-color) 12%, #fff);
  color: var(--leaf-color);
  box-shadow: inset 0 0 0 1px color-mix(in srgb, var(--leaf-color) 28%, transparent);
}

.leaf-icon i {
  font-size: 13px;
}

.leaf-label {
  overflow: hidden;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.core-band {
  position: relative;
  max-width: 1040px;
  margin: 0 auto 34px;
  padding: 18px 0 22px;
}

.core-eyebrow {
  margin-bottom: 10px;
  color: #8492a6;
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 2px;
  text-align: center;
  text-transform: uppercase;
}

.core-line {
  height: 2px;
  width: min(760px, 92%);
  margin: 18px auto 0;
  border-radius: 999px;
  background: linear-gradient(90deg, #1685d9, #ef7d00, #14914a);
  opacity: 0.34;
}

.core-mark {
  position: relative;
  z-index: 1;
  width: min(460px, 82%);
  margin: 0 auto;
  padding: 20px 28px;
  border: 1px solid rgba(64, 158, 255, 0.2);
  border-radius: 18px;
  background: linear-gradient(180deg, rgba(255, 255, 255, 0.96), rgba(248, 252, 255, 0.88));
  text-align: center;
  box-shadow: 0 18px 44px rgba(31, 45, 61, 0.1);
  backdrop-filter: blur(10px);
}

.core-mark span {
  display: block;
  color: #2f80ed;
  font-size: 42px;
  line-height: 1;
  font-weight: 800;
}

.core-mark strong {
  display: block;
  margin-top: 6px;
  color: #1f2d3d;
  font-size: 22px;
}

.core-chips {
  position: relative;
  z-index: 2;
  display: flex;
  justify-content: center;
  gap: 10px;
  margin-top: 16px;
}

.core-chips span {
  padding: 6px 12px;
  border: 1px solid #dce8f6;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.92);
  color: #5f6f7f;
  font-size: 12px;
  font-weight: 700;
}

.module-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 20px;
  margin-top: 6px;
}

.module-panel {
  position: relative;
  min-height: 460px;
  border: 1px solid rgba(223, 234, 246, 0.9);
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.92);
  overflow: hidden;
  box-shadow: 0 16px 42px rgba(31, 45, 61, 0.08);
}

.module-panel::before {
  content: "";
  position: absolute;
  inset: 0;
  height: 4px;
  background: var(--module-color);
}

.module-panel.data { --module-color: #1685d9; --module-soft: #eef7ff; }
.module-panel.model { --module-color: #ef7d00; --module-soft: #fff5e8; }
.module-panel.compute { --module-color: #14914a; --module-soft: #edf9f2; }

.module-head {
  display: flex;
  align-items: center;
  gap: 14px;
  width: 100%;
  padding: 22px 20px 16px;
  border: 0;
  border-bottom: 1px solid #e9f0f7;
  background: linear-gradient(135deg, var(--module-soft), rgba(255, 255, 255, 0.96));
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
}

.module-index {
  color: color-mix(in srgb, var(--module-color) 62%, #fff);
  font-size: 24px;
  font-weight: 900;
}

.module-icon {
  display: grid;
  place-items: center;
  width: 48px;
  height: 48px;
  border-radius: 12px;
  background: var(--module-color);
  color: #fff;
  font-size: 24px;
  box-shadow: 0 8px 18px color-mix(in srgb, var(--module-color) 24%, transparent);
}

.module-head strong {
  display: block;
  font-size: 22px;
}

.module-head em {
  display: block;
  margin-top: 4px;
  color: #8492a6;
  font-size: 13px;
  font-style: normal;
}

.module-meta {
  display: flex;
  justify-content: space-between;
  gap: 10px;
  padding: 14px 18px 8px;
  color: #6b7a8c;
  font-size: 12px;
  font-weight: 700;
}

.module-progress {
  height: 6px;
  margin: 0 18px 14px;
  overflow: hidden;
  border-radius: 999px;
  background: #edf2f7;
}

.module-progress span {
  display: block;
  height: 100%;
  border-radius: inherit;
  background: linear-gradient(90deg, var(--module-color), color-mix(in srgb, var(--module-color) 45%, #fff));
}

.topic-stack {
  display: grid;
  gap: 10px;
  padding: 0 16px 18px;
}

.topic-card {
  border: 1px solid #e5edf5;
  border-radius: 12px;
  background: #fff;
  overflow: hidden;
  transition: border-color 0.2s, box-shadow 0.2s, transform 0.2s;
}

.topic-card:hover,
.topic-card.open,
.topic-card.active {
  border-color: color-mix(in srgb, var(--module-color) 45%, #dbe6f2);
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.08);
  transform: translateY(-1px);
}

.branch-fill,
.branch-gloss,
.twig {
  fill: none;
  stroke-linecap: round;
  stroke-linejoin: round;
}

.branch-fill {
  stroke: rgba(91, 63, 34, 0.12);
  stroke-width: 1;
  filter: drop-shadow(0 6px 5px rgba(31, 45, 61, 0.08));
}

.branch-fill.data-main,
.branch-fill.data-sub {
  fill: url("#dataBranch");
}

.branch-fill.model-main,
.branch-fill.model-sub {
  fill: url("#modelBranch");
}

.branch-fill.compute-main,
.branch-fill.compute-sub,
.branch-fill.compute-low {
  fill: url("#computeBranch");
}

.branch-fill.compute-purple {
  fill: #884bc7;
}

.branch-gloss {
  stroke: rgba(255, 255, 255, 0.24);
  stroke-width: 3;
  opacity: 0.42;
}

.branch-gloss.blue {
  stroke: rgba(30, 120, 190, 0.24);
}

.branch-gloss.warm {
  stroke: rgba(255, 227, 171, 0.54);
}

.branch-gloss.green {
  stroke: rgba(135, 220, 128, 0.42);
}

.branch-gloss.purple {
  stroke: rgba(226, 157, 255, 0.5);
}

.twig {
  stroke: #6f5132;
  stroke-width: 4;
  opacity: 0.24;
}

.warm { stroke: #d06d1f; }
.green { stroke: #2f7d24; }
.purple { stroke: #7c45bd; }

.canopy-blur {
  opacity: 0.12;
  filter: blur(22px);
}

.canopy-blur.blue { fill: #2f80ed; }
.canopy-blur.green { fill: #67c23a; }
.canopy-blur.lime { fill: #8bc34a; }

.trunk-line {
  fill: none;
  stroke: rgba(74, 45, 22, 0.45);
  stroke-width: 8;
  stroke-linecap: round;
}

.trunk-body {
  fill: url("#trunkGradient");
  filter: drop-shadow(0 14px 14px rgba(31, 45, 61, 0.16));
}

.core-panel {
  fill: rgba(255, 255, 255, 0.92);
  filter: drop-shadow(0 10px 18px rgba(31, 45, 61, 0.16));
}

.core-ai {
  fill: #2f80ed;
  font-size: 44px;
  font-weight: 800;
}

.core-text,
.root-text {
  fill: #1f2d3d;
  font-size: 25px;
  font-weight: 800;
}

.root-panel {
  fill: #fff4db;
  filter: drop-shadow(0 8px 14px rgba(31, 45, 61, 0.14));
}

.root-root {
  fill: none;
  stroke: #8a5b33;
  stroke-width: 9;
  stroke-linecap: round;
  opacity: 0.42;
}

.root-root.thin {
  stroke-width: 4;
  opacity: 0.26;
}

.tree-tech-icon {
  position: absolute;
  z-index: 3;
  display: grid;
  place-items: center;
  aspect-ratio: 1;
  border: 3px solid rgba(31, 45, 61, 0.18);
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.94);
  color: #2f80ed;
  font-size: 30px;
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.14);
}

.tree-tech-icon:nth-child(even) {
  color: #2f7d24;
}

.module-ribbon {
  position: absolute;
  z-index: 4;
  padding: 13px 10px;
  border-radius: 5px;
  color: #fff;
  text-align: center;
  font-size: 30px;
  font-weight: 800;
  cursor: pointer;
  letter-spacing: 2px;
  box-shadow: 0 10px 18px rgba(31, 45, 61, 0.18);
}

.module-ribbon::before,
.module-ribbon::after {
  content: "";
  position: absolute;
  top: 14px;
  width: 26px;
  height: 38px;
  background: inherit;
  filter: brightness(0.82);
  z-index: -1;
}

.module-ribbon::before {
  left: -18px;
  clip-path: polygon(0 0, 100% 16%, 100% 84%, 0 100%, 26% 50%);
}

.module-ribbon::after {
  right: -18px;
  clip-path: polygon(0 16%, 100% 0, 74% 50%, 100% 100%, 0 84%);
}

.module-ribbon.data { background: #0f75bb; }
.module-ribbon.model { background: #ef6c00; }
.module-ribbon.compute { background: #2f7d24; }
.module-ribbon.active { outline: 4px solid rgba(64, 158, 255, 0.22); }

.topic-title {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  width: 100%;
  min-height: 48px;
  padding: 12px 14px;
  border: 0;
  background: transparent;
  color: #1f2d3d;
  font-size: 15px;
  font-weight: 700;
  cursor: pointer;
}

.topic-title span {
  display: inline-flex;
  align-items: center;
  gap: 9px;
}

.topic-title span em {
  min-width: 28px;
  padding: 3px 0;
  border-radius: 999px;
  background: var(--module-soft);
  color: var(--module-color);
  font-size: 11px;
  font-style: normal;
  text-align: center;
}

.topic-card.open .topic-title,
.topic-card.active .topic-title {
  color: var(--module-color);
  background: var(--module-soft);
}

.leaf-dropdown {
  padding: 4px 14px 12px;
  background: #fff;
  box-shadow: none;
}

.leaf-dropdown button {
  display: block;
  width: 100%;
  padding: 9px 6px;
  border: 0;
  border-bottom: 1px dashed #d7e1ec;
  background: transparent;
  color: #1f2d3d;
  text-align: left;
  font-size: 14px;
  cursor: pointer;
}

.leaf-dropdown button:last-child {
  border-bottom: 0;
}

.leaf-dropdown button:hover,
.leaf-dropdown button.active {
  color: var(--module-color);
  font-weight: 700;
}

.dropdown-enter-active,
.dropdown-leave-active {
  transition: opacity 0.18s, transform 0.18s;
}

.dropdown-enter,
.dropdown-leave-to {
  opacity: 0;
  transform: translateY(-6px);
}

.detail-card {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 520px;
  gap: 22px;
  padding: 22px;
}

.detail-title {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-bottom: 14px;
}

.detail-title i {
  display: grid;
  place-items: center;
  width: 48px;
  height: 48px;
  border-radius: 8px;
  background: #eef6ff;
  color: #2f80ed;
  font-size: 24px;
}

.detail-title span {
  color: #2f80ed;
  font-size: 13px;
  font-weight: 700;
}

.detail-title h3,
.panel-header h3,
.test-entry-card h3 {
  margin: 0;
  color: #1f2d3d;
}

.detail-main p {
  margin: 0 0 18px;
  color: #5f6f7f;
  line-height: 1.8;
}

.point-list {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.point-list span {
  padding: 8px 12px;
  border-radius: 6px;
  background: #f3f8ff;
  color: #2f80ed;
  font-weight: 600;
}

.resource-panel {
  border-left: 1px solid #e8eef5;
  padding-left: 22px;
}

.panel-header {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 14px;
}

.panel-header span {
  color: #8492a6;
  font-size: 13px;
}

.resource-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
}

.resource-item {
  min-height: 128px;
  padding: 16px;
  border: 1px solid #d9e6f2;
  border-radius: 8px;
  background: #fff;
  color: #1f2d3d;
  cursor: pointer;
  text-align: left;
}

.resource-item:hover {
  border-color: #2f80ed;
  background: #f7fbff;
}

.resource-item i {
  display: block;
  margin-bottom: 12px;
  font-size: 28px;
}

.resource-item strong {
  display: block;
  margin-bottom: 8px;
  font-size: 16px;
}

.resource-item span {
  display: -webkit-box;
  overflow: hidden;
  color: #748494;
  font-size: 13px;
  line-height: 1.45;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 2;
}

.ppt i { color: #e67e22; }
.docx i { color: #2f80ed; }
.video i { color: #27ae60; }

.test-entry-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  padding: 22px;
}

.test-section {
  min-height: 600px;
}

@media (max-width: 1100px) {
  .module-card-grid,
  .ability-two-col,
  .safety-news-hero,
  .paper-showcase-hero,
  .paper-display-board,
  .practice-flow,
  .practice-board,
  .kanban-list,
  .innovation-canvas,
  .literacy-profile,
  .modeling-workflow-grid,
  .modeling-experiment-flow,
  .modeling-bottom-grid,
  .reflection-timeline > div:last-child,
  .workflow-line,
  .application-grid,
  .safety-console,
  .risk-grid {
    grid-template-columns: 1fr;
  }

  .canvas-center {
    grid-column: auto;
    grid-row: auto;
  }

  .workflow-line button {
    border-right: 0;
    border-bottom: 1px solid #ccfbf1;
  }

  .workflow-line button:not(:last-child)::after {
    display: none;
  }

  .module-grid {
    grid-template-columns: 1fr;
  }

  .detail-card {
    grid-template-columns: 1fr;
  }

  .resource-panel {
    border-left: 0;
    border-top: 1px solid #e8eef5;
    padding-left: 0;
    padding-top: 18px;
  }
}

@media (max-width: 720px) {
  .page-header,
  .tree-head,
  .test-entry-card {
    flex-direction: column;
    align-items: stretch;
  }

  .header-actions,
  .resource-grid,
  .modeling-topic-grid,
  .modeling-rubrics div {
    grid-template-columns: 1fr;
    flex-direction: column;
  }
}

 .overview-banner {
  display: flex;
  align-items: stretch;
  justify-content: space-between;
  gap: 28px;
  padding: 28px 32px;
  background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
  border-radius: 18px;
  color: #fff;
  margin-bottom: 24px;
  box-shadow: 0 20px 40px rgba(17, 153, 142, 0.18);
}

 .overview-text {
  flex: 1;
  display: flex;
  flex-direction: column;
}

 .overview-label {
  font-size: 12px;
  font-weight: 600;
  letter-spacing: 1.4px;
  opacity: 0.82;
  margin-bottom: 10px;
}

 .overview-title {
  margin: 0 0 10px;
  font-size: 26px;
  font-weight: 700;
  color: #fff;
}

 .overview-desc {
  margin: 0 0 20px;
  font-size: 0;
  opacity: 0.94;
  line-height: 1.7;
  max-width: 560px;
}

 .overview-desc::before {
  content: "围绕课程实验，按学习、提交、审核、反馈四个环节完成整套实践闭环。";
  font-size: 14px;
}

 .overview-steps {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px 16px;
}

 .overview-step {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  padding: 12px 14px;
  border-radius: 14px;
  background: rgba(255, 255, 255, 0.14);
  border: 1px solid rgba(255, 255, 255, 0.16);
}

 .step-index {
  flex: none;
  min-width: 34px;
  height: 34px;
  border-radius: 10px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.2);
  font-size: 12px;
  font-weight: 700;
  letter-spacing: 0.4px;
}

 .step-copy {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

 .step-copy strong {
  color: #fff;
  font-size: 14px;
  line-height: 1.4;
}

 .step-copy span {
  color: rgba(255, 255, 255, 0.88);
  font-size: 12px;
  line-height: 1.6;
}

 .overview-icons {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
  align-content: center;
  min-width: 188px;
}

 .icon-item {
  min-height: 96px;
  padding: 16px 12px;
  border-radius: 16px;
  background: rgba(255,255,255,0.18);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 10px;
  text-align: center;
  font-size: 22px;
  border: 1px solid rgba(255,255,255,0.14);
}

 .icon-item span {
  font-size: 12px;
  font-weight: 600;
  line-height: 1.4;
  color: rgba(255, 255, 255, 0.96);
}

 .ability-tabs {
  display: flex;
  gap: 16px;
  margin-bottom: 24px;
  padding: 8px;
  background: #f5f7fa;
  border-radius: 12px;
  border: none;
}

 .ability-tabs button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  min-height: 48px;
  padding: 0 24px;
  border: 0;
  border-radius: 10px;
  background: transparent;
  color: #606266;
  font-size: 16px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  flex: 1;
}

 .ability-tabs button:hover {
  background: rgba(64, 158, 255, 0.08);
  color: #409eff;
}

 .ability-tabs button.active {
  background: linear-gradient(135deg, #409eff 0%, #66b1ff 100%);
  color: #fff;
  box-shadow: 0 4px 14px rgba(64, 158, 255, 0.35);
  font-weight: 600;
}

 .ability-tabs.compact button {
  min-width: 128px;
}

 .module-section {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  padding: 22px;
  margin-bottom: 20px;
}

 .experiment-section {
  margin-top: 8px;
  padding: 6px 4px 2px;
}

 .experiment-section-title {
  margin-bottom: 22px;
}

 .experiment-section-title h4 {
  margin: 0 0 6px;
  font-size: 22px;
  color: #1f2d3d;
  font-weight: 700;
}

 .experiment-section-title p {
  margin: 0;
  color: #667085;
  font-size: 14px;
  line-height: 1.75;
  max-width: 620px;
}

 .experiment-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 18px;
}

 .experiment-item {
  display: flex;
  flex-direction: column;
  align-items: stretch;
  gap: 16px;
  min-height: 248px;
  padding: 22px 20px 18px;
  border: 1px solid #dbe5f0;
  border-radius: 18px;
  background: linear-gradient(180deg, #ffffff 0%, #f8fbff 100%);
  cursor: pointer;
  transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.04);
}

 .experiment-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 18px 32px rgba(64, 158, 255, 0.14);
  border-color: #7db8ff;
}

 .experiment-icon {
  width: 56px;
  height: 56px;
  border-radius: 16px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-size: 24px;
  box-shadow: 0 12px 24px rgba(102, 126, 234, 0.28);
}

 .experiment-icon.icon-color-1 {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  box-shadow: 0 12px 24px rgba(102, 126, 234, 0.28);
}

 .experiment-icon.icon-color-2 {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  box-shadow: 0 12px 24px rgba(245, 87, 108, 0.28);
}

 .experiment-icon.icon-color-3 {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
  box-shadow: 0 12px 24px rgba(79, 172, 254, 0.28);
}

 .experiment-icon.icon-color-4 {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
  box-shadow: 0 12px 24px rgba(67, 233, 123, 0.28);
}

 .experiment-icon.icon-color-5 {
  background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
  box-shadow: 0 12px 24px rgba(250, 112, 154, 0.28);
}

 .experiment-info {
  width: 100%;
  flex: 1;
  display: flex;
  flex-direction: column;
}

 .experiment-name {
  font-size: 15px;
  font-weight: 700;
  color: #1f2d3d;
  margin-bottom: 10px;
  line-height: 1.5;
  min-height: 46px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

 .exp-name-badge {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 6px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: #fff;
  font-size: 11px;
  font-weight: 600;
  margin-right: 8px;
  vertical-align: middle;
  line-height: 1.4;
}

 .exp-name-badge.badge-color-1 {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

 .exp-name-badge.badge-color-2 {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
}

 .exp-name-badge.badge-color-3 {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

 .exp-name-badge.badge-color-4 {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
}

 .exp-name-badge.badge-color-5 {
  background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
}

 .experiment-desc {
  font-size: 13px;
  color: #667085;
  line-height: 1.7;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
  min-height: 44px;
}

 .experiment-cta {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  padding-top: 14px;
  border-top: 1px solid #e8eef6;
  color: #409eff;
  font-size: 13px;
  font-weight: 600;
}

 .experiment-cta i {
  font-size: 14px;
  transition: transform 0.25s ease;
}

 .experiment-item:hover .experiment-cta i {
  transform: translateX(3px);
}

 .section-title {
  margin-bottom: 18px;
}

 .section-title h3 {
  margin: 0 0 8px;
  font-size: 20px;
}

 .section-title p {
  margin: 0;
  color: #667085;
  line-height: 1.7;
}

 .row-title {
  display: flex;
  justify-content: space-between;
  gap: 16px;
  align-items: center;
}

 .assignment-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

 .assignment-card {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 280px;
  gap: 18px;
  padding: 18px;
  border: 1px solid #e4e7ed;
  border-radius: 8px;
  background: #fff;
}

 .assignment-main {
  min-width: 0;
}

 .assignment-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  cursor: pointer;
  padding: 4px 0;
}

 .head-left {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
}

 .experiment-badge {
  display: inline-flex;
  align-items: center;
  height: 24px;
  padding: 0 10px;
  border-radius: 12px;
  background: #ecf5ff;
  color: #409eff;
  font-size: 13px;
  font-weight: 600;
}

 .assignment-head h4 {
  margin: 10px 0;
  font-size: 18px;
}

 .card-desc {
  margin: 0;
  color: #667085;
  line-height: 1.7;
}

 .expand-content {
  animation: expandIn 0.3s ease;
}

@keyframes expandIn {
  from {
    opacity: 0;
    transform: translateY(-6px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

 .requirement-box {
  margin-top: 14px;
  padding: 14px;
  background: #f8fafc;
  border-radius: 8px;
  color: #344054;
  line-height: 1.8;
}

 .box-label {
  margin-bottom: 8px;
  font-weight: 600;
  color: #303133;
}

 .requirement-box p {
  margin: 0;
}

 .submission-panel {
  padding: 14px;
  background: #f9fafb;
  border-radius: 8px;
  align-self: start;
}

 .score-line {
  margin-bottom: 10px;
}

 .score-num {
  font-size: 34px;
  line-height: 1;
  color: #67c23a;
  font-weight: 700;
}

 .score-total {
  color: #909399;
}

 .meta-line {
  margin-bottom: 8px;
  color: #606266;
  line-height: 1.6;
  word-break: break-all;
}

 .comment-line {
  margin-bottom: 8px;
  color: #606266;
  line-height: 1.6;
  word-break: break-all;
}

 .action-btns {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  justify-content: flex-start;
  align-items: flex-start;
}

 .tpl-btns {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

 .tpl-btns .el-button {
  justify-content: flex-start;
  white-space: nowrap;
}

 .summary-row {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}

 .summary-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 20px;
  border-radius: 12px;
  background: #fff;
  border: 1px solid #e4e7ed;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
  transition: all 0.3s ease;
}

 .summary-item:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}

 .item-icon {
  width: 48px;
  height: 48px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22px;
  flex-shrink: 0;
}

 .item-graded .item-icon {
  background: linear-gradient(135deg, #e6f7ff 0%, #bae7ff 100%);
  color: #1890ff;
}

 .item-pending .item-icon {
  background: linear-gradient(135deg, #fff7e6 0%, #ffe7ba 100%);
  color: #fa8c16;
}

 .item-rejected .item-icon {
  background: linear-gradient(135deg, #fff1f0 0%, #ffccc7 100%);
  color: #f5222d;
}

 .item-score .item-icon {
  background: linear-gradient(135deg, #f6ffed 0%, #d9f7be 100%);
  color: #52c41a;
}

 .item-body {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

 .summary-value {
  font-size: 28px;
  font-weight: 700;
  line-height: 1;
}

 .item-graded .summary-value {
  color: #1890ff;
}

 .item-pending .summary-value {
  color: #fa8c16;
}

 .item-rejected .summary-value {
  color: #f5222d;
}

 .item-score .summary-value {
  color: #52c41a;
}

 .item-total .item-icon {
  background: linear-gradient(135deg, #fff0f6 0%, #ffd6e7 100%);
  color: #eb2f96;
}

 .item-total .summary-value {
  color: #eb2f96;
}

 .summary-label {
  color: #667085;
  font-size: 13px;
}

 .score-table {
  margin-bottom: 18px;
}

 .muted {
  color: #c0c4cc;
}

 .upload-dialog h4 {
  margin: 10px 0;
  font-size: 18px;
}

@media (max-width: 1100px) {
   .experiment-grid {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
}

@media (max-width: 900px) {
   .experiment-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 768px) {
   .overview-banner {
    flex-direction: column;
    padding: 22px 20px;
    gap: 20px;
  }

   .overview-title {
    font-size: 22px;
  }

   .overview-steps {
    grid-template-columns: 1fr;
  }

   .overview-icons {
    width: 100%;
    min-width: 0;
  }

   .experiment-section {
    margin-top: 0;
    padding: 0;
  }

   .experiment-section-title {
    margin-bottom: 18px;
  }

   .experiment-section-title h4 {
    font-size: 20px;
  }

   .experiment-grid {
    grid-template-columns: 1fr;
    gap: 14px;
  }

   .experiment-item {
    min-height: unset;
    padding: 20px 18px 16px;
  }

   .experiment-name,
   .experiment-desc {
    min-height: unset;
  }

   .assignment-card {
    grid-template-columns: 1fr;
  }

   .summary-row {
    grid-template-columns: repeat(2, 1fr);
  }
}

.loading-card {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 16px 18px;
  margin-bottom: 16px;
  background: #f5f7fa;
  border-radius: 8px;
  color: #606266;
}
</style>













