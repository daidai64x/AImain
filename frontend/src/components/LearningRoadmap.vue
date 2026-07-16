<template>
  <div class="python-roadmap">
    <div class="roadmap-hero">
      <h2>
        <i class="el-icon-guide"></i>
        Python到人工智能学习路线
      </h2>
      <p>从 Python 初学者到 AI 专家的完整学习路径</p>
    </div>

    <section class="route-stage">
      <div class="stage-cards">
        <button
          v-for="(stage, index) in stages"
          :key="stage.id"
          class="stage-card"
          :class="{ active: activeStage && activeStage.id === stage.id }"
          :style="stageStyle(stage)"
          type="button"
          @click="selectStage(stage)"
        >
          <span class="stage-icon" :style="{ backgroundColor: stage.color }">
            <i :class="stage.icon"></i>
          </span>
          <span class="stage-number">{{ String(index + 1).padStart(2, '0') }}</span>
          <strong>{{ stage.title }}</strong>
          <i class="el-icon-arrow-down arrow" :class="{ open: activeStage && activeStage.id === stage.id }"></i>
        </button>
      </div>

      <div class="route-line">
        <span
          v-for="stage in stages"
          :key="stage.id"
          :style="{ backgroundColor: stage.color }"
        ></span>
      </div>

      <transition name="drop">
        <div
          v-if="activeStage"
          class="topic-popover"
          :style="{ '--stage-color': activeStage.color, left: popoverLeft }"
        >
          <button
            v-for="topic in activeStage.topics"
            :key="topic"
            type="button"
            class="topic-item"
            @click="openTopic(topic)"
          >
            <i class="el-icon-folder"></i>
            <span>{{ topic }}</span>
          </button>
        </div>
      </transition>
    </section>

    <section class="stage-legend">
      <h3>学习阶段</h3>
      <div class="legend-list">
        <button
          v-for="(stage, index) in stages"
          :key="stage.id"
          type="button"
          class="legend-item"
          :class="{ active: activeStage && activeStage.id === stage.id }"
          @click="selectStage(stage)"
        >
          <span class="legend-index">{{ String(index + 1).padStart(2, '0') }}</span>
          <span class="legend-dot" :style="{ backgroundColor: stage.color }"></span>
          <span>{{ stage.title }}</span>
        </button>
      </div>
    </section>

    <div class="route-tip">
      <i class="el-icon-info"></i>
      点击模块展开查看详细内容，从左到右逐步推进
    </div>
  </div>
</template>

<script>
export default {
  name: 'LearningRoadmap',
  data() {
    return {
      activeStage: null,
      stages: [
        {
          id: 1,
          title: 'Python编程基础',
          icon: 'el-icon-edit-outline',
          color: '#409eff',
          tint: '#eff7ff',
          topics: ['Python入门', '数据结构', '函数进阶', '面向对象', '异常与文件']
        },
        {
          id: 2,
          title: 'Python进阶技能',
          icon: 'el-icon-setting',
          color: '#67c23a',
          tint: '#f0faeb',
          topics: ['模块与包', '迭代器与生成器', '装饰器', '正则表达式', '项目工程化']
        },
        {
          id: 3,
          title: '数据处理与分析',
          icon: 'el-icon-data-analysis',
          color: '#e6a23c',
          tint: '#fff8e8',
          topics: ['NumPy基础', 'Pandas数据处理', '数据清洗', '可视化分析', '统计描述']
        },
        {
          id: 4,
          title: '机器学习',
          icon: 'el-icon-picture-outline',
          color: '#f56c6c',
          tint: '#fff1f1',
          topics: ['监督学习', '无监督学习', '模型评估', '特征工程', '过拟合与泛化']
        },
        {
          id: 5,
          title: '深度学习',
          icon: 'el-icon-s-grid',
          color: '#909399',
          tint: '#f4f5f7',
          topics: ['神经网络基础', 'CNN卷积网络', 'RNN序列模型', 'Transformer', '模型训练技巧']
        },
        {
          id: 6,
          title: 'AI应用实践',
          icon: 'el-icon-monitor',
          color: '#a66be8',
          tint: '#f6f0ff',
          topics: ['图像识别应用', '文本分析应用', '智能问答', 'AI项目部署', '课程作品展示']
        },
        {
          id: 7,
          title: 'AI大模型应用',
          icon: 'el-icon-cpu',
          color: '#35c9d0',
          tint: '#ecfbfc',
          topics: ['大模型基础', '提示词工程', 'RAG知识库', '智能体应用', '安全与伦理']
        }
      ]
    }
  },
  computed: {
    activeIndex() {
      if (!this.activeStage) return -1
      return this.stages.findIndex(stage => stage.id === this.activeStage.id)
    },
    popoverLeft() {
      const count = this.stages.length
      const percent = ((this.activeIndex + 0.5) / count) * 100
      if (this.activeIndex === 0) return '4%'
      if (this.activeIndex === count - 1) return 'calc(100% - 156px)'
      return `calc(${percent}% - 78px)`
    }
  },
  methods: {
    selectStage(stage) {
      this.activeStage = this.activeStage && this.activeStage.id === stage.id ? null : stage
    },
    stageStyle(stage) {
      return {
        '--stage-color': stage.color,
        '--stage-tint': stage.tint
      }
    },
    openTopic(topic) {
      this.$message.info(`${this.activeStage.title}：${topic}`)
    }
  }
}
</script>

<style scoped>
.python-roadmap {
  min-height: calc(100vh - 100px);
  padding: 34px 42px 28px;
  background: #f3f8fb;
  box-sizing: border-box;
}

.roadmap-hero {
  text-align: center;
  margin-bottom: 46px;
}

.roadmap-hero h2 {
  margin: 0;
  color: #202b3a;
  font-size: 30px;
  font-weight: 800;
  letter-spacing: 0;
}

.roadmap-hero h2 i {
  color: #7266d8;
  margin-right: 10px;
}

.roadmap-hero p {
  margin: 12px 0 0;
  color: #9aa4b2;
  font-size: 15px;
}

.route-stage {
  position: relative;
  max-width: 1320px;
  min-height: 360px;
  margin: 0 auto;
  padding: 8px 28px 0;
}

.stage-cards {
  position: relative;
  z-index: 2;
  display: grid;
  grid-template-columns: repeat(7, minmax(118px, 1fr));
  gap: 46px;
  align-items: start;
}

.stage-card {
  position: relative;
  height: 168px;
  border: 3px solid var(--stage-color);
  border-radius: 12px;
  background: linear-gradient(180deg, rgba(255, 255, 255, 0.94), var(--stage-tint));
  color: #222b38;
  cursor: pointer;
  box-shadow: 0 16px 34px rgba(31, 45, 61, 0.08);
  display: grid;
  grid-template-rows: 54px 16px 44px 14px;
  justify-items: center;
  align-content: center;
  row-gap: 7px;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.stage-card:hover,
.stage-card.active {
  transform: translateY(-8px);
  box-shadow: 0 18px 34px rgba(31, 45, 61, 0.14);
}

.stage-icon {
  width: 52px;
  height: 52px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  align-self: center;
  color: #fff;
  font-size: 24px;
  line-height: 1;
}

.stage-icon i {
  display: block;
  line-height: 1;
}

.stage-number {
  color: #aeb7c4;
  font-size: 12px;
  font-weight: 700;
}

.stage-card strong {
  min-height: 44px;
  font-size: 16px;
  line-height: 1.35;
  text-align: center;
  max-width: 96px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.stage-card .arrow {
  color: var(--stage-color);
  transition: transform 0.2s;
}

.stage-card .arrow.open {
  transform: rotate(180deg);
}

.route-line {
  position: absolute;
  left: 76px;
  right: 76px;
  top: 86px;
  z-index: 1;
  height: 8px;
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  border-radius: 99px;
  overflow: hidden;
  box-shadow: 0 8px 18px rgba(31, 45, 61, 0.1);
}

.route-line span {
  display: block;
}

.topic-popover {
  position: absolute;
  top: 202px;
  z-index: 3;
  width: 156px;
  padding: 12px;
  border-radius: 10px;
  background: rgba(255, 255, 255, 0.94);
  box-shadow: 0 14px 34px rgba(31, 45, 61, 0.12);
  border: 1px solid rgba(220, 226, 236, 0.8);
  box-sizing: border-box;
}

.topic-popover::before {
  content: '';
  position: absolute;
  left: 22px;
  top: -7px;
  width: 14px;
  height: 14px;
  background: #fff;
  border-left: 1px solid rgba(220, 226, 236, 0.8);
  border-top: 1px solid rgba(220, 226, 236, 0.8);
  transform: rotate(45deg);
}

.topic-item {
  width: 100%;
  min-height: 34px;
  border: 0;
  border-radius: 6px;
  background: #f8fafc;
  color: #536071;
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 0 10px;
  margin-bottom: 8px;
  cursor: pointer;
  text-align: left;
}

.topic-item:last-child {
  margin-bottom: 0;
}

.topic-item:hover {
  color: var(--stage-color);
  background: color-mix(in srgb, var(--stage-color) 10%, #fff);
}

.stage-legend {
  max-width: 1220px;
  margin: 10px auto 0;
  padding: 18px 24px;
  border-radius: 12px;
  background: #fff;
  box-shadow: 0 10px 28px rgba(31, 45, 61, 0.05);
  text-align: center;
}

.stage-legend h3 {
  margin: 0 0 14px;
  color: #2b3442;
  font-size: 15px;
}

.legend-list {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 16px;
  flex-wrap: wrap;
}

.legend-item {
  border: 0;
  background: transparent;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  color: #6c7685;
  cursor: pointer;
  padding: 6px 8px;
  border-radius: 6px;
}

.legend-item.active,
.legend-item:hover {
  background: #f3f7ff;
  color: #202b3a;
}

.legend-index {
  color: #b8c0cc;
  font-weight: 700;
}

.legend-dot {
  width: 10px;
  height: 10px;
  border-radius: 50%;
}

.route-tip {
  max-width: 1220px;
  margin: 14px auto 0;
  min-height: 36px;
  border-radius: 4px;
  background: #fff8e8;
  color: #d7982b;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  font-size: 13px;
}

.drop-enter-active,
.drop-leave-active {
  transition: opacity 0.18s ease, transform 0.18s ease;
}

.drop-enter,
.drop-leave-to {
  opacity: 0;
  transform: translateY(-8px);
}

@media (max-width: 1200px) {
  .python-roadmap {
    padding: 28px 20px;
  }

  .route-stage {
    overflow-x: auto;
    padding-bottom: 18px;
  }

  .stage-cards,
  .route-line {
    min-width: 1120px;
  }

  .topic-popover {
    position: absolute;
  }
}
</style>




