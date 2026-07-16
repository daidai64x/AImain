<template>
  <div class="law-detail-page">
    <div class="detail-hero safety">
      <div class="hero-inner">
        <el-button class="back-btn" icon="el-icon-arrow-left" @click="goBack">返回风险审查台</el-button>
        <div class="crumbs">
          <span>AI伦理与法律</span>
          <i class="el-icon-arrow-right"></i>
          <span>{{ current.title }}</span>
        </div>
      </div>
    </div>

    <div class="detail-wrap">
      <main class="detail-main">
        <section class="title-card">
          <span class="type-pill safety">
            <i class="el-icon-reading"></i>
            法律法规
          </span>
          <h1>{{ current.title }}</h1>
          <p>{{ current.subtitle }}</p>
        </section>

        <section class="content-card">
          <div class="section-title">
            <i class="el-icon-reading"></i>
            <h3>内容介绍</h3>
          </div>
          <div class="article-body">
            <h2>{{ current.title }}核心要点</h2>
            <p>{{ current.intro }}</p>
            <h3>安全伦理的判断框架</h3>
            <div class="compare-table">
              <div v-for="item in current.framework" :key="item.label">
                <strong><i class="el-icon-check"></i>{{ item.label }}</strong>
                <span>{{ item.value }}</span>
              </div>
            </div>
            <h3>学习重点</h3>
            <ul class="study-list">
              <li v-for="point in current.points" :key="point">{{ point }}</li>
            </ul>
          </div>
        </section>

      </main>

      <aside class="detail-side">
        <section class="side-card side-card-compact" @click="lawInfoDialogVisible = true">
          <div class="section-title">
            <i class="el-icon-info"></i>
            <h3>法律信息</h3>
            <i class="el-icon-arrow-right" style="margin-left:auto;color:#c0c4cc;font-size:14px;"></i>
          </div>
        </section>

        <section class="side-card side-card-compact" @click="resourceDialogVisible = true">
          <div class="section-title">
            <i class="el-icon-link"></i>
            <h3>AI法律学习资料</h3>
            <i class="el-icon-arrow-right" style="margin-left:auto;color:#c0c4cc;font-size:14px;"></i>
          </div>
        </section>

        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-s-order"></i>
            <h3>相关案例</h3>
          </div>
          <div class="case-list-body">
            <div
              v-for="(item, idx) in mergedCases"
              :key="idx"
              class="case-list-item"
              :class="{ clickable: item.url }"
              @click="item.url && openCase(item.url)"
            >
              <div class="case-list-index">{{ idx + 1 }}</div>
              <div class="case-list-content">
                <div class="case-list-title">{{ item.text }}</div>
              </div>
              <i v-if="item.url" class="el-icon-arrow-right" style="color:#c0c4cc;font-size:12px;"></i>
            </div>
            <div v-if="mergedCases.length === 0" class="case-list-empty">
              <i class="el-icon-document" style="font-size:24px;color:#c0c4cc;"></i>
              <p>暂无相关案例</p>
            </div>
          </div>
        </section>

        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-connection"></i>
            <h3>相关法律</h3>
          </div>
          <button v-for="item in relatedLaws" :key="item.key" class="related-item" @click="goToLaw(item.key)">
            <i :class="item.icon"></i>
            <span>{{ item.title }}</span>
          </button>
        </section>
      </aside>
    </div>

    <el-dialog title="法律信息" :visible.sync="lawInfoDialogVisible" width="520px">
      <div class="info-dialog-body">
        <div class="info-row">
          <span>法律类别</span>
          <el-tag size="small" type="danger">AI伦理与法律</el-tag>
        </div>
        <div class="info-row">
          <span>资源类型</span>
          <el-tag size="small">法律法规</el-tag>
        </div>
        <div class="info-row">
          <span>颁布机关</span>
          <strong>{{ current.issuer }}</strong>
        </div>
        <div class="info-row">
          <span>施行日期</span>
          <strong>{{ current.effectiveDate }}</strong>
        </div>
        <div class="info-row">
          <span>适用范围</span>
          <strong>{{ current.scope }}</strong>
        </div>
        <div class="info-row">
          <span>效力级别</span>
          <el-tag size="small" type="warning">法律</el-tag>
        </div>
      </div>
    </el-dialog>

    <el-dialog title="AI法律学习资料" :visible.sync="resourceDialogVisible" width="560px">
      <div class="resource-dialog-body">
        <button class="resource-card" @click="openSource">
          <i class="el-icon-document"></i>
          <div>
            <strong>查看AI法律学习资料</strong>
            <p>点击跳转至官方发布的完整法律文本页面</p>
          </div>
          <i class="el-icon-arrow-right"></i>
        </button>
        <button class="resource-card" @click="openPPT">
          <i class="el-icon-data-board"></i>
          <div>
            <strong>{{ current.name }} PPT</strong>
            <p>能力训练演示与课堂任务说明</p>
          </div>
          <i class="el-icon-arrow-right"></i>
        </button>
        <button class="resource-card" @click="openVideo">
          <i class="el-icon-video-play"></i>
          <div>
            <strong>{{ current.name }} 视频</strong>
            <p>场景案例、操作演示或讨论引导</p>
          </div>
          <i class="el-icon-arrow-right"></i>
        </button>
      </div>
    </el-dialog>

  </div>
</template>

<script>
const LAW_DATA = {
  'cyber-security': {
    title: '中华人民共和国网络安全法',
    subtitle: '规范AI网络运行，明确AI平台主体安全责任，抵御算法攻击、网络造谣、违规引流风险',
    intro: '《网络安全法》是我国网络空间治理的基础性法律，确立了网络运行安全、网络信息安全、监测预警与应急处置等基本制度。在AI时代，该法对AI平台的主体安全责任、算法攻击防御、网络造谣治理和违规引流风险防控具有重要指导意义。',
    issuer: '全国人民代表大会常务委员会',
    effectiveDate: '2017年6月1日',
    scope: '网络运营者、网络产品及服务提供者',
    cases: [
      { text: '网络平台算法推荐侵权案（点击查看详情）', url: 'https://data.delilegal.com/caseDetail/20215AC2EE5854F16A622E5D39002??queryId=5b8fcbb36a31125d67f06c19468a1564&type=case' },
      { text: '网络用户数据泄露侵权案（点击查看详情）', url: 'https://data.delilegal.com/caseDetail/201936776C76C13CEE342E5D39002??queryId=5b8fcbb36a31125d67f06c19468a1564&type=case' },
      { text: '网络运营者未履行安全保护义务案（点击查看详情）', url: 'https://wenshu.court.gov.cn/website/wenshu/181107ANFZ0BXSK4/index.html?docId=szTkjP+JEGbeIHLrYvzVN1ZdNj0szTgVdsQzn+lrW/2HTWFymm/q+mI3IS1ZgB82QbJFRjRrHbi/zxfIGYBumgpsh24paT3aZne8/dKHiAQltbC6oxiwTJikA2s8dfzqM0smPnGSjWSkb8oB3rzBzv1I7cTmOR9R' }
    ],
    framework: [
      { label: '风险识别', value: '识别AI系统中的网络安全隐患，包括算法漏洞、数据泄露通道和恶意攻击向量。' },
      { label: '边界判断', value: '区分合法AI应用与违规网络行为，明确平台安全义务的合理边界。' },
      { label: '责任表达', value: '说明AI平台在网络安全事件中的法律责任和应急处置义务。' }
    ],
    points: [
      '理解网络运营者的安全保护义务',
      '掌握个人信息和重要数据的保护要求',
      '了解网络安全监测预警与应急处置机制',
      '明确AI平台在内容审核和安全管理中的责任'
    ],
    sourceUrl: 'https://www.cac.gov.cn/2025-12/29/c_1768735112911946.htm',
    pptUrl: '/ppt/网络安全.pptx',
    videoUrl: 'https://www.bilibili.com/video/BV1vg411S7YW/?spm_id_from=333.337.search-card.all.click&vd_source=1a08f95f43b951e85ce0acc998c33970'
  },
  'data-security': {
    title: '中华人民共和国数据安全法',
    subtitle: '分级管控AI数据，划定训练数据采集存储红线，严防重要数据泄露、非法跨境流转',
    intro: '《数据安全法》确立了数据分类分级保护制度，对重要数据、核心数据实行严格管理。在AI应用中，该法对训练数据的采集、存储、使用和跨境传输提出了明确要求，是AI数据合规的重要法律依据。',
    issuer: '全国人民代表大会常务委员会',
    effectiveDate: '2021年9月1日',
    scope: '数据处理者、关键信息基础设施运营者',
    cases: [
      { text: '数据安全保护检察监督案（点击查看详情）', url: 'https://www.12309.gov.cn/12309/aj100000/1979335841661513730.html' },
      { text: '数据安全行政公益诉讼案（点击查看详情）', url: 'https://wenshu.court.gov.cn/website/wenshu/181107ANFZ0BXSK4/index.html?docId=9F7s0sQN9hblsoTtCvhDCOO5X9z3wvqcm7yzpFjogOwTt+35vTVmTWI3IS1ZgB82QbJFRjRrHbi/zxfIGYBumgpsh24paT3aZne8/dKHiAQltbC6oxiwTJikA2s8dfzqM0smPnGSjWRCjdVcjCvd8nU1EIqbc9Ep' },
      { text: '数据安全刑事附带民事公益诉讼案（点击查看详情）', url: 'https://wenshu.court.gov.cn/website/wenshu/181107ANFZ0BXSK4/index.html?docId=6FkEWTGhxSj9HR2AySrTALBjTdrlsLEc0dfLo8GgDw8BI6PA587lJGI3IS1ZgB82QbJFRjRrHbi/zxfIGYBumgpsh24paT3aZne8/dKHiAQltbC6oxiwTJikA2s8dfzqM0smPnGSjWRi7GfZCHKuQiPXkwBlGn+x' }
    ],
    framework: [
      { label: '风险识别', value: '识别AI训练数据中的安全风险，包括敏感数据泄露、数据滥用和非法跨境传输。' },
      { label: '边界判断', value: '区分一般数据与重要数据、核心数据，明确不同级别数据的处理边界。' },
      { label: '责任表达', value: '说明数据处理者在数据安全保护中的法律责任和合规义务。' }
    ],
    points: [
      '掌握数据分类分级保护制度',
      '了解重要数据和核心数据的管理要求',
      '理解数据安全审查和出口管制制度',
      '明确AI训练数据合规采集和使用的边界'
    ],
    sourceUrl: 'http://www.npc.gov.cn/c2/c30834/202106/t20210610_311888.html',
    pptUrl: '/ppt/网络安全.pptx',
    videoUrl: 'https://www.bilibili.com/video/BV1qd4y1u7GL/?spm_id_from=333.337.search-card.all.click&vd_source=1a08f95f43b951e85ce0acc998c33970'
  },
  'privacy': {
    title: '中华人民共和国个人信息保护法',
    subtitle: '守护用户隐私权益，约束人脸采集、算法用户画像，禁止大数据杀熟，保障知情同意权',
    intro: '《个人信息保护法》是我国个人信息保护领域的基础性法律，确立了"告知-同意"核心原则，对敏感个人信息、自动化决策、算法推荐等作出了专门规定，为AI应用中的隐私保护提供了明确的法律框架。',
    issuer: '全国人民代表大会常务委员会',
    effectiveDate: '2021年11月1日',
    scope: '个人信息处理者、自动化决策服务提供者',
    cases: [
      { text: '个人信息保护检察监督案（点击查看详情）', url: 'https://www.12309.gov.cn/12309/aj100000/1979335842483597314.html' },
      { text: '公民个人信息保护公益诉讼案（点击查看详情）', url: 'https://www.12309.gov.cn/12309/aj100000/1979335841661513730.html' },
      { text: '侵犯公民个人信息刑事附带民事公益诉讼案（点击查看详情）', url: 'https://www.12309.gov.cn/12309/aj100000/1979335840126398465.html' }
    ],
    framework: [
      { label: '风险识别', value: '识别AI应用中涉及个人信息处理的风险点，包括人脸采集、用户画像和大数据杀熟。' },
      { label: '边界判断', value: '区分合法与非法的个人信息处理行为，明确敏感信息的特殊保护要求。' },
      { label: '责任表达', value: '说明个人信息处理者在信息收集、使用和共享中的法律责任。' }
    ],
    points: [
      '理解"告知-同意"原则和个人信息处理规则',
      '掌握敏感个人信息的特别保护要求',
      '了解自动化决策和算法推荐的规范要求',
      '明确个人信息跨境传输的合规条件'
    ],
    sourceUrl: 'http://www.npc.gov.cn/npc/c2/c30834/202108/t20210820_313088.html',
    pptUrl: '/ppt/网络安全.pptx',
    videoUrl: 'https://www.bilibili.com/video/BV1ZH4y1D7bb/?spm_id_from=333.337.search-card.all.click&vd_source=1a08f95f43b951e85ce0acc998c33970'
  },
  'copyright': {
    title: '中华人民共和国著作权法',
    subtitle: '界定AI创作权属，规范模型训练素材授权，明确AI图文、代码生成作品版权归属',
    intro: '《著作权法》保护文学、艺术和科学领域内的作品，明确了作品的定义、权利归属和使用规则。在AI时代，该法对AI生成内容的版权归属、模型训练素材的授权使用以及AI辅助创作的权益分配提供了重要的法律参考。',
    issuer: '全国人民代表大会常务委员会',
    effectiveDate: '2021年6月1日',
    scope: '作品创作者、AI服务提供者、使用者',
    cases: [
      { text: '侵害作品信息网络传播权纠纷案', url: 'https://data.delilegal.com/caseDetail/196a6e4770232c28dde1641677f171a7??queryId=abe2e340e7d77735adc890f932fa4ff9&type=case' },
      { text: '著作权权属、侵权纠纷案', url: 'https://data.delilegal.com/caseDetail/202092C159B9EAA06A9524803A231??queryId=5b8fcbb36a31125d67f06c19468a1564&type=case' },
      { text: '侵害计算机软件著作权纠纷案', url: 'https://data.delilegal.com/caseDetail/2020FEC67A1514E2E5C924803A27A??queryId=5b8fcbb36a31125d67f06c19468a1564&type=case' }
    ],
    framework: [
      { label: '风险识别', value: '识别AI创作和模型训练中的版权风险，包括素材侵权和生成内容权属争议。' },
      { label: '边界判断', value: '区分合理使用与侵权行为，明确AI生成内容的版权保护边界。' },
      { label: '责任表达', value: '说明AI服务提供者和使用者在版权保护中的法律责任。' }
    ],
    points: [
      '理解作品的定义和著作权的基本内容',
      '掌握AI生成内容的版权归属规则',
      '了解模型训练素材的授权使用要求',
      '明确合理使用与侵权行为的界限'
    ],
    sourceUrl: 'https://www.gov.cn/guoqing/2021-10/29/content_5647633.htm',
    pptUrl: '/ppt/网络安全.pptx',
    videoUrl: 'https://www.bilibili.com/video/BV1c94y1w7X2/?spm_id_from=333.337.search-card.all.click&vd_source=1a08f95f43b951e85ce0acc998c33970'
  }
}

export default {
  name: 'LawDetail',
  data() {
    return {
      lawInfoDialogVisible: false,
      resourceDialogVisible: false,
      approvedCases: []
    }
  },
  computed: {
    lawKey() {
      return this.$route.params.key
    },
    current() {
      return LAW_DATA[this.lawKey] || LAW_DATA['cyber-security']
    },
    relatedLaws() {
      const icons = {
        'cyber-security': 'el-icon-s-flag',
        'data-security': 'el-icon-coin',
        'privacy': 'el-icon-user',
        'copyright': 'el-icon-document'
      }
      return Object.keys(LAW_DATA)
        .filter(key => key !== this.lawKey)
        .map(key => ({
          key,
          title: LAW_DATA[key].title,
          icon: icons[key] || 'el-icon-document'
        }))
    },
    mergedCases() {
      const staticCases = (this.current.cases || []).map(c => ({
        text: c.text,
        url: c.url || ''
      }))
      const dynamicCases = this.approvedCases.map(c => ({
        text: `[用户分享] ${c.title}`,
        url: c.url || ''
      }))
      return [...staticCases, ...dynamicCases]
    }
  },
  watch: {
    lawKey() {
      this.fetchApprovedCases()
    }
  },
  mounted() {
    this.fetchApprovedCases()
  },
  methods: {
    goBack() {
      this.$router.push('/ability/6')
    },
    goToLaw(key) {
      this.$router.push(`/law/${key}`)
    },
    openSource() {
      window.open(this.current.sourceUrl, '_blank', 'noopener,noreferrer')
    },
    openPPT() {
      if (this.current.pptUrl) {
        window.open(this.current.pptUrl, '_blank', 'noopener,noreferrer')
      } else {
        this.$message.info('PPT资源暂未上传')
      }
    },
    openVideo() {
      if (this.current.videoUrl) {
        window.open(this.current.videoUrl, '_blank', 'noopener,noreferrer')
      } else {
        this.$message.info('视频资源暂未上传')
      }
    },
    openCase(url) {
      window.open(url, '_blank', 'noopener,noreferrer')
    },
    async fetchApprovedCases() {
      try {
        const res = await this.$http.lawCase.getApprovedCases(this.lawKey)
        if (res.data && res.data.code === 200) {
          this.approvedCases = res.data.data || []
        }
      } catch (e) {
        this.approvedCases = []
      }
    }
  }
}
</script>

<style scoped>
.law-detail-page {
  min-height: calc(100vh - 60px);
  background: #eef3f8;
}

.detail-hero {
  padding: 16px 24px;
  background: linear-gradient(135deg, #b91c1c 0%, #f59e0b 100%);
}

.hero-inner {
  display: flex;
  align-items: center;
  gap: 20px;
  max-width: 1280px;
  margin: 0 auto;
}

.back-btn {
  border: 0;
  background: rgba(255, 255, 255, 0.18);
  color: #fff;
}

.crumbs {
  display: flex;
  align-items: center;
  gap: 8px;
  color: rgba(255, 255, 255, 0.9);
}

.detail-wrap {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 300px;
  gap: 24px;
  max-width: 1180px;
  margin: 0 auto;
  padding: 26px 24px 42px;
}

.detail-main,
.detail-side {
  display: grid;
  gap: 18px;
}

.title-card,
.content-card,
.side-card {
  border-radius: 8px;
  background: #fff;
  box-shadow: 0 10px 28px rgba(31, 45, 61, 0.08);
}

.title-card {
  padding: 34px 36px;
}

.type-pill {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 16px;
  padding: 6px 12px;
  border-radius: 999px;
  color: #fff;
  font-size: 12px;
}

.type-pill.safety {
  background: #b91c1c;
}

.title-card h1 {
  margin: 0 0 12px;
  color: #1f2d3d;
  font-size: 30px;
}

.title-card p {
  margin: 0;
  color: #6b7a8c;
}

.content-card,
.side-card {
  padding: 20px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 18px;
  padding-bottom: 12px;
  border-bottom: 1px solid #e8eef5;
}

.section-title i {
  color: #409eff;
}

.section-title h3 {
  margin: 0;
  color: #1f2d3d;
}

.article-body {
  color: #334155;
  line-height: 1.85;
}

.article-body h2 {
  margin: 0 0 14px;
  color: #1f2d3d;
  font-size: 24px;
}

.article-body h3 {
  margin: 24px 0 12px;
  color: #1f2d3d;
  font-size: 18px;
}

.article-body p {
  margin: 0;
}

.compare-table {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
}

.compare-table div {
  min-height: 112px;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: linear-gradient(180deg, #f8fbff 0%, #fff 100%);
}

.compare-table strong,
.compare-table span {
  display: block;
}

.compare-table strong {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #1f2d3d;
  font-size: 15px;
}

.compare-table strong i {
  color: #409eff;
}

.compare-table span {
  margin-top: 8px;
  color: #64748b;
}

.study-list {
  display: grid;
  gap: 8px;
  margin: 0;
  padding: 0;
  list-style: none;
}

.study-list li {
  position: relative;
  padding-left: 20px;
  color: #334155;
}

.study-list li::before {
  content: "";
  position: absolute;
  left: 0;
  top: 0.72em;
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: #409eff;
}

.resource-list {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.resource-card {
  display: flex;
  align-items: center;
  gap: 12px;
  min-height: 94px;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  color: inherit;
  text-align: left;
  cursor: pointer;
  transition: transform 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease, background 0.18s ease;
}

.resource-card:hover {
  transform: translateY(-2px);
  border-color: #409eff;
  background: #f7fbff;
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.1);
}

.resource-card > i:first-child {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 8px;
  background: #eef6ff;
  color: #409eff;
  font-size: 22px;
}

.resource-card strong,
.resource-card p {
  display: block;
  margin: 0;
}

.resource-card p {
  margin-top: 6px;
  color: #7b8794;
  font-size: 12px;
}

.info-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid #eef2f7;
  color: #7b8794;
}

.info-row:last-child {
  border-bottom: 0;
}

.info-row strong {
  color: #1f2d3d;
}

.action-card {
  display: grid;
  gap: 12px;
}

.action-card .el-button {
  width: 100%;
  height: 42px;
  margin-left: 0;
}

.related-item {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
  margin-bottom: 8px;
  padding: 12px;
  border: 0;
  border-radius: 6px;
  background: #f8fafc;
  color: #475569;
  text-align: left;
  cursor: pointer;
}

.case-item {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  padding: 12px;
  border-radius: 6px;
  background: #f8fafc;
  color: #475569;
  font-size: 14px;
  line-height: 1.6;
  margin-bottom: 8px;
}

.case-item i {
  margin-top: 2px;
  color: #409eff;
  font-size: 16px;
}

.case-item span {
  flex: 1;
}

.case-item.clickable {
  cursor: pointer;
  transition: background 0.2s ease;
}

.case-item.clickable:hover {
  background: #e6f2ff;
}

.case-link-icon {
  margin-left: auto;
  color: #c0c4cc;
  font-size: 14px;
}

.case-action-btn {
  width: 100%;
  height: 40px;
  margin: 8px 0 0;
}

.related-item {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
  margin-bottom: 8px;
  padding: 12px;
  border: 0;
  border-radius: 6px;
  background: #f8fafc;
  color: #475569;
  text-align: left;
  cursor: pointer;
}

.related-item:hover {
  color: #409eff;
  background: #ecf5ff;
}

.case-dialog-body {
  max-height: 480px;
  overflow-y: auto;
  padding: 4px 0;
}

.case-dialog-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 14px 16px;
  border-radius: 8px;
  margin-bottom: 8px;
  background: #f8fafc;
  transition: background 0.2s ease;
}

.case-dialog-item.clickable {
  cursor: pointer;
}

.case-dialog-item.clickable:hover {
  background: #e6f2ff;
}

.case-dialog-index {
  display: grid;
  place-items: center;
  width: 28px;
  height: 28px;
  border-radius: 50%;
  background: #409eff;
  color: #fff;
  font-size: 13px;
  font-weight: 600;
  flex-shrink: 0;
}

.case-dialog-content {
  flex: 1;
  min-width: 0;
}

.case-dialog-title {
  color: #1f2d3d;
  font-size: 15px;
  font-weight: 500;
  line-height: 1.5;
}

.case-dialog-url {
  margin-top: 4px;
  color: #909399;
  font-size: 12px;
  line-height: 1.4;
  word-break: break-all;
}

.case-dialog-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 0;
  color: #909399;
  gap: 12px;
}

.case-list-body {
  max-height: 320px;
  overflow-y: auto;
  padding: 4px 0;
}

.case-list-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 12px;
  border-radius: 6px;
  margin-bottom: 6px;
  background: #f8fafc;
  transition: background 0.2s ease;
}

.case-list-item.clickable {
  cursor: pointer;
}

.case-list-item.clickable:hover {
  background: #e6f2ff;
}

.case-list-index {
  display: grid;
  place-items: center;
  width: 22px;
  height: 22px;
  border-radius: 50%;
  background: #409eff;
  color: #fff;
  font-size: 11px;
  font-weight: 600;
  flex-shrink: 0;
}

.case-list-content {
  flex: 1;
  min-width: 0;
}

.case-list-title {
  color: #1f2d3d;
  font-size: 13px;
  font-weight: 500;
  line-height: 1.5;
}

.case-list-url {
  margin-top: 2px;
  color: #909399;
  font-size: 11px;
  line-height: 1.4;
  word-break: break-all;
}

.case-list-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 30px 0;
  color: #909399;
  gap: 8px;
}

.side-card-compact {
  padding: 14px 18px;
  cursor: pointer;
  transition: transform 0.18s ease, box-shadow 0.18s ease;
}

.side-card-compact:hover {
  transform: translateY(-1px);
  box-shadow: 0 12px 32px rgba(31, 45, 61, 0.12);
}

.side-card-compact .section-title {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: 0;
}

.info-dialog-body {
  padding: 4px 0;
}

.info-dialog-body .info-row {
  padding: 14px 0;
}

.resource-dialog-body {
  display: grid;
  gap: 12px;
  padding: 4px 0;
}

.resource-dialog-body .resource-card {
  width: 100%;
}

@media (max-width: 1000px) {
  .detail-wrap {
    grid-template-columns: 1fr;
  }

  .resource-list,
  .compare-table {
    grid-template-columns: 1fr;
  }
}
</style>
