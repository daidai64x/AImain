<template>
  <section class="legal-training-toolkit" :class="mode">
    <template v-if="mode === 'launcher'">
      <div class="toolkit-launcher-inner">
        <div class="toolkit-header">
          <div>
            <p class="toolkit-desc">点击平台入口，直接跳转到对应网站的真实页面进行实训学习。</p>
            <span class="toolkit-kicker">LEGAL TRAINING LAB</span>
            <h3>AI伦理与法律工具集</h3>
          </div>
        </div>

        <div class="workflow-fan">
          <div class="fan-spine"></div>
          <div v-for="n in 5" :key="'rib-' + n" class="fan-rib" :class="'fan-rib-' + (n - 1)"></div>
          <button
            v-for="(item, index) in platforms"
            :key="item.type"
            type="button"
            class="workflow-card fan-card"
            :class="`fan-card-${index}`"
            @click="$emit('navigate', item.externalUrl || item.url || item.linkUrl || '')"
          >
            <div class="workflow-icon">
              <i :class="item.icon"></i>
            </div>
            <span class="workflow-index">{{ index + 1 }}</span>
            <strong>{{ getFanTitle(item, index) }}</strong>
            <em>{{ item.subtitle }}</em>
            <p>{{ item.description }}</p>
          </button>
        </div>
      </div>
    </template>

    <template v-else>
      <div class="embedded-lab">
        <div class="lab-toolbar">
          <div class="lab-platform">
            <span>当前实训平台</span>
            <strong>{{ activePlatform ? activePlatform.title : '未选择平台' }}</strong>
            <p>{{ activePlatform ? activePlatform.workspaceHint : '请选择一个法律平台开始实训。' }}</p>
          </div>

          <div class="lab-actions">
            <el-button icon="el-icon-refresh" @click="reloadFrame">刷新页面</el-button>
          </div>
        </div>

        <div class="site-shell">
          <div class="site-note">
            <span>当前地址</span>
            <strong>{{ frameUrl || '未配置地址' }}</strong>
            <p>若页面显示空白或拒绝加载，通常是目标网站设置了禁止 iframe 嵌入。</p>
          </div>

          <div class="site-frame-wrap">
            <iframe
              v-if="frameUrl"
              :key="frameKey"
              class="site-frame"
              :src="frameUrl"
              frameborder="0"
              referrerpolicy="strict-origin-when-cross-origin"
            />
            <div v-else class="site-empty">
              <i class="el-icon-reading"></i>
              <p>当前平台尚未配置可访问地址。</p>
            </div>
          </div>
        </div>
      </div>
    </template>
  </section>
</template>

<script>
import { getLegalPlatforms } from '@/api/legal'

const platformFallbackMap = {
  baidu: {
    type: 'baidu',
    title: '百度 AI 法律',
    subtitle: '法律助手',
    description: '面向 AI 法律问答、法规理解与合规辅助的内嵌工作台。',
    workspaceHint: '在系统内部显示百度 AI 法律真实页面，方便直接问答与查阅。',
    icon: 'el-icon-edit-outline',
    externalUrl: 'https://ailegal.baidu.com/'
  },
  '12309': {
    type: '12309',
    title: '国家智慧教育平台',
    subtitle: '课程资源',
    description: '汇聚高等教育优质课程资源，支持在线学习与教学实训。',
    workspaceHint: '在系统内部显示国家智慧教育平台真实页面，用于课程资源学习。',
    icon: 'el-icon-s-claim',
    externalUrl: 'https://higher.smartedu.cn/courses'
  },
  flk: {
    type: 'flk',
    title: '国家法律法规库',
    subtitle: '法条查询',
    description: '用于法律条文检索、制度对照与规则学习。',
    workspaceHint: '在系统内部显示国家法律法规库真实页面，便于法条查询。',
    icon: 'el-icon-notebook-1',
    externalUrl: 'https://flk.npc.gov.cn/index'
  },
  delilegal: {
    type: 'delilegal',
    title: '德里法律数据平台',
    subtitle: '结构分析',
    description: '提供结构化法律数据，适合做趋势和差异分析。',
    workspaceHint: '在系统内部显示德里法律数据平台真实页面，便于结构化分析。',
    icon: 'el-icon-data-analysis',
    externalUrl: 'https://data.delilegal.com/'
  },
  faxin: {
    type: 'faxin',
    title: '法信平台',
    subtitle: '知识融合',
    description: '聚合法条、案例和观点，适合综合法律实训。',
    workspaceHint: '在系统内部显示法信真实页面，便于做法条与案例联读。',
    icon: 'el-icon-collection-tag',
    externalUrl: 'https://www.faxin.cn/'
  }
}

export default {
  name: 'LegalTrainingToolkit',
  props: {
    mode: {
      type: String,
      default: 'launcher'
    },
    initialPlatform: {
      type: String,
      default: ''
    }
  },
  data() {
    return {
      platforms: [],
      activeType: '',
      frameKey: 0
    }
  },
  computed: {
    activePlatform() {
      return this.platforms.find(item => item.type === this.activeType) || null
    },
    frameUrl() {
      return this.activePlatform ? (this.activePlatform.externalUrl || this.activePlatform.url || '') : ''
    }
  },
  watch: {
    initialPlatform: {
      immediate: true,
      handler(value) {
        if (value) this.activeType = value
      }
    }
  },
  async created() {
    await this.loadPlatforms()
  },
  methods: {
    normalizePlatform(platform) {
      const fallback = platformFallbackMap[platform.type] || {}
      return {
        ...platform,
        ...fallback
      }
    },
    async loadPlatforms() {
      try {
        const res = await getLegalPlatforms()
        const success = res && (res.code === 200 || res.code === 0)
        const list = success && Array.isArray(res.data) ? res.data : []
        this.platforms = list.length
          ? list.map(this.normalizePlatform)
          : Object.keys(platformFallbackMap).map(type => ({ ...platformFallbackMap[type] }))
      } catch (error) {
        this.platforms = Object.keys(platformFallbackMap).map(type => ({ ...platformFallbackMap[type] }))
      }

      if (!this.activeType && this.platforms.length) {
        this.activeType = this.initialPlatform || this.platforms[0].type
      }
    },
    reloadFrame() {
      this.frameKey += 1
    },
    getFanTitle(item, index) {
      const fanTitles = ['百度法律', '智慧教育', '法规库', '德里法律', '法信平台']
      return fanTitles[index] || (item && item.title) || ''
    }
  }
}
</script>

<style scoped>
.legal-training-toolkit {
  display: grid;
  gap: 18px;
}

.legal-training-toolkit.launcher {
  padding: 28px 34px 30px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background:
    radial-gradient(circle at 67% 28%, rgba(225, 214, 196, 0.42), transparent 30%),
    linear-gradient(180deg, rgba(255, 250, 244, 0.92) 0%, #ffffff 38%),
    linear-gradient(135deg, rgba(180, 120, 70, 0.05) 0%, rgba(255, 255, 255, 0.85) 100%);
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.06);
}

.toolkit-launcher-inner {
  display: flex;
  align-items: center;
  min-height: 300px;
  gap: 30px;
}

.toolkit-header {
  flex: 0 0 34%;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
}

.toolkit-header > div {
  max-width: 280px;
}

.toolkit-desc {
  margin: 0 0 10px;
  color: #4a5568;
  font-size: 13px;
  line-height: 1.7;
  font-weight: 500;
}

.toolkit-kicker {
  display: inline-block;
  margin-bottom: 4px;
  font-size: 11px;
  font-weight: 700;
  color: #94a3b8;
}

.toolkit-header h3 {
  margin: 0;
  font-size: 28px;
  line-height: 1.2;
  color: #1f2d3d;
}

.workflow-fan {
  flex: 1;
  position: relative;
  height: 300px;
  min-width: 540px;
  display: flex;
  align-items: flex-end;
  justify-content: center;
  overflow: visible;
  isolation: isolate;
}

.workflow-card {
  position: relative;
  display: flex;
  flex-direction: column;
  justify-content: flex-start;
  text-align: left;
  cursor: pointer;
  transition: background 0.25s ease, transform 0.25s ease;
}

.fan-card {
  position: absolute;
  bottom: 86px;
  left: 50%;
  width: 150px;
  height: 220px;
  margin-left: 0;
  padding: 28px 18px 18px;
  border: 1px solid rgba(184, 163, 126, 0.36);
  border-radius: 76px 76px 12px 12px / 18px 18px 12px 12px;
  background:
    linear-gradient(180deg, rgba(255, 255, 250, 0.98) 0%, rgba(255, 251, 240, 0.98) 100%);
  color: #5c4033;
  transform-origin: center 348px;
  box-shadow: 0 14px 28px rgba(82, 61, 38, 0.16);
  align-items: center;
  text-align: center;
  gap: 8px;
  overflow: hidden;
}

.fan-card::before {
  content: '';
  position: absolute;
  inset: 12px 12px 18px;
  border: 1px solid rgba(162, 142, 104, 0.2);
  border-radius: 68px 68px 10px 10px / 16px 16px 10px 10px;
  pointer-events: none;
}

.fan-card::after {
  content: '';
  position: absolute;
  top: 12px;
  left: 50%;
  width: 4px;
  height: 4px;
  border-radius: 50%;
  background: rgba(84, 62, 42, 0.36);
  transform: translateX(-50%);
}

.fan-card-0:hover {
  transform: translateX(-50%) rotate(-56deg) translateY(-10px) scale(1.035);
  z-index: 10 !important;
  box-shadow: 0 8px 24px rgba(90, 60, 40, 0.18);
}

.fan-card-1:hover {
  transform: translateX(-50%) rotate(-28deg) translateY(-10px) scale(1.035);
  z-index: 10 !important;
  box-shadow: 0 8px 24px rgba(90, 60, 40, 0.18);
}

.fan-card-2:hover {
  transform: translateX(-50%) rotate(0deg) translateY(-10px) scale(1.035);
  z-index: 10 !important;
  box-shadow: 0 8px 24px rgba(90, 60, 40, 0.18);
}

.fan-card-3:hover {
  transform: translateX(-50%) rotate(28deg) translateY(-10px) scale(1.035);
  z-index: 10 !important;
  box-shadow: 0 8px 24px rgba(90, 60, 40, 0.18);
}

.fan-card-4:hover {
  transform: translateX(-50%) rotate(56deg) translateY(-10px) scale(1.035);
  z-index: 10 !important;
  box-shadow: 0 8px 24px rgba(90, 60, 40, 0.18);
}

.workflow-card.fan-card .workflow-icon {
  display: grid;
  place-items: center;
  width: 34px;
  height: 34px;
  font-size: 24px;
  color: #8b5e3c;
  opacity: 0.9;
  flex-shrink: 0;
}

.workflow-card.fan-card .workflow-index {
  width: 30px;
  height: 30px;
  font-size: 17px;
  background: rgba(180, 137, 84, 0.18);
  color: #8b5e3c;
  flex-shrink: 0;
}

.workflow-card.fan-card strong {
  display: block;
  min-height: auto;
  max-width: 110px;
  font-size: 20px;
  line-height: 1.18;
  font-weight: 800;
  color: #4a3020;
  text-align: center;
  word-break: keep-all;
}

.workflow-card.fan-card em {
  font-style: normal;
  max-width: 112px;
  font-size: 12px;
  line-height: 1.35;
  font-weight: 700;
  color: #8b5e3c;
  flex-shrink: 0;
}

.workflow-card.fan-card p {
  display: -webkit-box;
  overflow: hidden;
  margin: 0;
  max-width: 108px;
  min-height: auto;
  font-size: 11px;
  line-height: 1.55;
  color: #7a6048;
  text-align: center;
  -webkit-box-orient: vertical;
  -webkit-line-clamp: 3;
}

.fan-card-0 {
  transform: translateX(-50%) rotate(-56deg);
  z-index: 1;
}

.fan-card-1 {
  transform: translateX(-50%) rotate(-28deg);
  z-index: 2;
}

.fan-card-2 {
  transform: translateX(-50%) rotate(0deg);
  z-index: 3;
}

.fan-card-3 {
  transform: translateX(-50%) rotate(28deg);
  z-index: 2;
}

.fan-card-4 {
  transform: translateX(-50%) rotate(56deg);
  z-index: 1;
}

/* 扇骨 */
.fan-spine {
  position: absolute;
  bottom: 2px;
  left: 50%;
  width: 38px;
  height: 38px;
  margin-left: -19px;
  border-radius: 50%;
  background:
    radial-gradient(circle at 40% 38%, #f2d7a0 0 18%, #cfa462 42%, #9b6c38 100%);
  border: 3px solid rgba(130, 86, 43, 0.36);
  z-index: 12;
  box-shadow: 0 6px 14px rgba(90, 60, 40, 0.24);
}

.fan-rib {
  position: absolute;
  bottom: 28px;
  left: 50%;
  width: 8px;
  height: 180px;
  margin-left: -4px;
  border-radius: 999px;
  background: linear-gradient(to top, rgba(187, 143, 83, 0.92), rgba(187, 143, 83, 0.28));
  transform-origin: bottom center;
  z-index: 0;
  pointer-events: none;
  box-shadow: 0 2px 6px rgba(116, 79, 39, 0.14);
}

.fan-rib-0 {
  transform: rotate(-56deg);
}

.fan-rib-1 {
  transform: rotate(-28deg);
}

.fan-rib-2 {
  transform: rotate(0deg);
}

.fan-rib-3 {
  transform: rotate(28deg);
}

.fan-rib-4 {
  transform: rotate(56deg);
}

.workflow-icon {
  font-size: 28px;
  opacity: 0.95;
  flex-shrink: 0;
}

.workflow-index {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 38px;
  height: 38px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.18);
  font-size: 24px;
  font-weight: 700;
  flex-shrink: 0;
}

.workflow-card strong {
  font-size: 24px;
  line-height: 1.3;
  font-weight: 700;
  min-height: 32px;
  display: flex;
  align-items: flex-start;
}

.workflow-card em {
  font-style: normal;
  font-size: 14px;
  font-weight: 700;
  color: rgba(255, 245, 245, 0.9);
  flex-shrink: 0;
}

.workflow-card p {
  margin: 0;
  font-size: 13px;
  line-height: 1.65;
  color: rgba(255, 247, 237, 0.92);
  flex-grow: 1;
  min-height: 50px;
}

.embedded-lab {
  display: grid;
  gap: 16px;
}

.lab-toolbar {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  padding: 20px 22px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background:
    linear-gradient(180deg, rgba(255, 247, 237, 0.92) 0%, #ffffff 30%),
    linear-gradient(135deg, rgba(220, 38, 38, 0.05) 0%, rgba(249, 115, 22, 0.08) 100%);
}

.lab-platform span,
.site-note span {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  font-weight: 700;
  color: #94a3b8;
}

.lab-platform strong,
.site-note strong {
  display: block;
  font-size: 28px;
  line-height: 1.25;
  color: #1f2d3d;
}

.lab-platform p,
.site-note p {
  margin: 10px 0 0;
  color: #70819a;
  line-height: 1.7;
}

.site-shell {
  display: grid;
  gap: 14px;
}

.site-note {
  padding: 18px 20px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
}

.site-note strong {
  font-size: 16px;
  word-break: break-all;
}

.site-frame-wrap {
  min-height: 820px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  overflow: hidden;
  background: #fff;
  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.05);
}

.site-frame {
  width: 100%;
  height: 820px;
  background: #fff;
}

.site-empty {
  min-height: 820px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 12px;
  color: #94a3b8;
}

.site-empty i {
  font-size: 36px;
}

@media (max-width: 1200px) {
  .toolkit-launcher-inner {
    flex-direction: column;
    min-height: 0;
    gap: 20px;
  }

  .toolkit-header {
    flex: none;
    width: 100%;
  }

  .workflow-fan {
    width: 100%;
    min-width: 0;
    height: 270px;
  }

  .fan-card {
    width: 132px;
    height: 198px;
    margin-left: 0;
    transform-origin: center 278px;
  }

  .workflow-card.fan-card strong {
    font-size: 18px;
  }

  .lab-toolbar {
    flex-direction: column;
  }
}

@media (max-width: 768px) {
  .legal-training-toolkit.launcher {
    padding: 18px;
  }

  .toolkit-header h3 {
    font-size: 20px;
  }

  .workflow-fan {
    height: 230px;
  }

  .fan-card {
    width: 104px;
    height: 164px;
    margin-left: 0;
    padding: 22px 12px 12px;
    transform-origin: center 230px;
  }

  .workflow-card.fan-card strong {
    max-width: 82px;
    font-size: 15px;
  }

  .workflow-card.fan-card em {
    max-width: 84px;
    font-size: 10px;
  }

  .workflow-card.fan-card p {
    display: none;
  }

  .workflow-card.fan-card .workflow-icon {
    width: 28px;
    height: 28px;
    font-size: 20px;
  }

  .workflow-card.fan-card .workflow-index {
    width: 24px;
    height: 24px;
    font-size: 13px;
  }

  .fan-rib {
    height: 138px;
  }

  .fan-spine {
    bottom: 24px;
    width: 30px;
    height: 30px;
    margin-left: -15px;
  }

  .site-frame-wrap,
  .site-frame,
  .site-empty {
    min-height: 640px;
    height: 640px;
  }
}
</style>
