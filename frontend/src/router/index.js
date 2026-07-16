import Vue from 'vue'
import VueRouter from 'vue-router'
import MainLayout from '@/layouts/MainLayout.vue'
import Home from '@/views/Home.vue'
import KnowledgeGraph from '@/views/KnowledgeGraph.vue'
import Login from '@/views/Login.vue'
import Register from '@/views/Register.vue'
import ForgotPassword from '@/views/ForgotPassword.vue'
import BindEmailRequired from '@/views/BindEmailRequired.vue'
import KnowledgePage from '@/views/KnowledgePage.vue'
import CodeEditor from '@/views/CodeEditor.vue'
import AnnouncementList from '@/views/AnnouncementList.vue'
import AnnouncementDetail from '@/views/AnnouncementDetail.vue'
import ResourceList from '@/views/ResourceList.vue'
import QuizList from '@/views/QuizList.vue'
import QuizDetail from '@/views/QuizDetail.vue'
import Progress from '@/views/Progress.vue'
import Assessment from '@/views/Assessment.vue'
import TestPage from '@/views/TestPage.vue'
import ProfessionalAbility from '@/views/ProfessionalAbility.vue'
import AbilityKnowledgeDetail from '@/views/AbilityKnowledgeDetail.vue'
import ExperimentDetail from '@/views/ExperimentDetail.vue'
import ExperimentReview from '@/views/admin/ExperimentReview.vue'
import WechatAccounts from '@/views/WechatAccounts.vue'
import TechArticles from '@/views/TechArticles.vue'
import AITutor from '@/views/AITutor.vue'
import AIImage from '@/views/AIImage.vue'
import AIDocument from '@/views/AIDocument.vue'
import AITranslate from '@/views/AITranslate.vue'
import AICode from '@/views/AICode.vue'
import AIPPT from '@/views/AIPPT.vue'
import AILeShun from '@/views/AILeShun.vue'
import AICampus from '@/views/AICampus.vue'
import AIXinQing from '@/views/AIXinQing.vue'
import AIAIGC from '@/views/AIAIGC.vue'
import CompetitionList from '@/views/CompetitionList.vue'
import CompetitionDetail from '@/views/CompetitionDetail.vue'
import ShowcaseList from '@/views/ShowcaseList.vue'
import ShowcaseCategory from '@/views/ShowcaseCategory.vue'
import ShowcaseDetail from '@/views/ShowcaseDetail.vue'
import ResearchPaperDetail from '@/views/ResearchPaperDetail.vue'
import AbilityCluster from '@/views/AbilityCluster.vue'
import PersonalizedRecommendation from '@/views/PersonalizedRecommendation.vue'
import RoadmapPage from '@/views/RoadmapPage.vue'
import LawDetail from '@/views/LawDetail.vue'
import AdminLayout from '@/views/admin/Layout.vue'
import AdminDashboard from '@/views/admin/Dashboard.vue'
import AdminUsers from '@/views/admin/Users.vue'
import AdminKnowledge from '@/views/admin/Knowledge.vue'
import AdminResources from '@/views/admin/Resources.vue'
import AdminAnnouncements from '@/views/admin/Announcements.vue'
import TechReview from '@/views/admin/TechReview.vue'
import WechatReview from '@/views/admin/WechatReview.vue'
import ResourceReview from '@/views/admin/ResourceReview.vue'
import RoadmapAdmin from '@/views/admin/RoadmapAdmin.vue'
import AdminCompetition from '@/views/admin/AdminCompetition.vue'
import ShowcaseAdmin from '@/views/admin/ShowcaseAdmin.vue'
import ResearchPaperAdmin from '@/views/admin/ResearchPaperAdmin.vue'
import CaseReview from '@/views/admin/CaseReview.vue'
import { needBindEmail } from '@/utils/emailBinding'

Vue.use(VueRouter)

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location, onResolve, onReject) {
  if (onResolve || onReject) {
    return originalPush.call(this, location, onResolve, onReject)
  }

  return originalPush.call(this, location).catch(err => {
    if (err && err.name !== 'NavigationDuplicated') {
      throw err
    }
    return err
  })
}

const routes = [
  {
    path: '/login',
    component: Login,
    meta: { title: '登录' }
  },
  {
    path: '/register',
    component: Register,
    meta: { title: '注册' }
  },
  {
    path: '/forgot-password',
    component: ForgotPassword,
    meta: { title: '找回密码' }
  },
  {
    path: '/bind-email-required',
    component: BindEmailRequired,
    meta: { title: '绑定QQ邮箱', requireAuth: true, allowUnbound: true }
  },
  {
    path: '/',
    component: MainLayout,
    children: [
      {
        path: '',
        component: Home,
        meta: { title: '首页' }
      },
      {
        path: 'knowledge-graph',
        component: KnowledgeGraph,
        meta: { title: 'AI知识图谱' }
      },
      {
        path: 'knowledge/:id',
        component: KnowledgePage,
        meta: { title: '知识点详情' }
      },
      {
        path: 'code',
        component: CodeEditor,
        meta: { title: '在线代码运行器', requireAuth: true }
      },
      {
        path: 'announcements',
        component: AnnouncementList,
        meta: { title: '课程公告' }
      },
      {
        path: 'announcement/:id',
        component: AnnouncementDetail,
        meta: { title: '公告详情' }
      },
      {
        path: 'resources',
        component: ResourceList,
        meta: { title: '资源中心' }
      },
      {
        path: 'quizzes',
        component: QuizList,
        meta: { title: '在线测验', requireAuth: true }
      },
      {
        path: 'quiz/:id',
        component: QuizDetail,
        meta: { title: '测验详情', requireAuth: true }
      },
      {
        path: 'progress',
        component: Progress,
        meta: { title: '学习进度', requireAuth: true }
      },
      {
        path: 'assessment',
        component: Assessment,
        meta: { title: '能力评测', requireAuth: true }
      },
      {
        path: 'test',
        component: TestPage,
        meta: { title: '能力测试', requireAuth: true }
      },
      {
        path: 'ability/:id',
        component: ProfessionalAbility,
        meta: { title: '能力学习', requireAuth: true }
      },
      {
        path: 'ability/:id/knowledge/:key',
        component: AbilityKnowledgeDetail,
        meta: { title: '知识点详情', requireAuth: true }
      },
      {
        path: 'experiment/:id',
        component: ExperimentDetail,
        meta: { title: '实验详情', requireAuth: true }
      },

      {
        path: 'law/:key',
        component: LawDetail,
        meta: { title: '法律详情', requireAuth: true }
      },
      {
        path: 'wechat',
        component: WechatAccounts,
        meta: { title: 'AI公众号推荐' }
      },
      { path: 'tech',
        component: TechArticles,
        meta: { title: '前沿技术' }
      },
      {
        path: 'roadmap',
        component: RoadmapPage,
        meta: { title: '学习路线' }
      },
      {
        path: 'ai-tutor',
        component: AITutor,
        meta: { title: 'AI课程助教' }
      },
      {
        path: 'ai-image',
        component: AIImage,
        meta: { title: 'AI图像生成', requireAuth: true }
      },
      {
        path: 'ai-doc',
        component: AIDocument,
        meta: { title: 'AI文档助手', requireAuth: true }
      },
      {
        path: 'ai-translate',
        component: AITranslate,
        meta: { title: 'AI翻译助手', requireAuth: true }
      },
      {
        path: 'ai-code',
        component: AICode,
        meta: { title: 'AI代码助手', requireAuth: true }
      },
      {
        path: 'ai-ppt',
        component: AIPPT,
        meta: { title: 'AIPPT助手', requireAuth: true }
      },
      {
        path: 'ai-leshun',
        component: AILeShun,
        meta: { title: '乐瞬智能体', requireAuth: true }
      },
      {
        path: 'ai-campus',
        component: AICampus,
        meta: { title: '校园助手', requireAuth: true }
      },
      {
        path: 'ai-xinqing',
        component: AIXinQing,
        meta: { title: '心晴伙伴', requireAuth: true }
      },
      {
        path: 'ai-aigc',
        component: AIAIGC,
        meta: { title: '文痕优化助手', requireAuth: true }
      },
      {
        path: 'competition',
        component: CompetitionList,
        meta: { title: '学科竞赛' }
      },
      {
        path: 'competition/:id',
        component: CompetitionDetail,
        meta: { title: '竞赛详情' }
      },
      {
        path: 'showcase',
        component: ShowcaseList,
        meta: { title: '优秀作品展示' }
      },
      {
        path: 'showcase/:category',
        component: ShowcaseCategory,
        meta: { title: '作品分类' }
      },
      {
        path: 'showcase/detail/:id',
        component: ShowcaseDetail,
        meta: { title: '作品详情' }
      },
      {
        path: 'research-paper/:id',
        component: ResearchPaperDetail,
        meta: { title: '论文成果详情', requireAuth: true }
      },
      {
        path: 'ability-cluster',
        component: AbilityCluster,
        meta: { title: '能力聚类', requireAuth: true }
      },
      {
        path: 'recommendation',
        component: PersonalizedRecommendation,
        meta: { title: '个性化算法推荐', requireAuth: true }
      }
    ]
  },
  {
    path: '/admin',
    component: AdminLayout,
    meta: { title: '管理后台', requireAdmin: true },
    children: [
      { path: '', redirect: '/admin/dashboard' },
      { path: 'dashboard', component: AdminDashboard, meta: { title: '数据统计' } },
      { path: 'users', component: AdminUsers, meta: { title: '用户管理' } },
      { path: 'knowledge', component: AdminKnowledge, meta: { title: '知识图谱管理' } },
      { path: 'resources', component: AdminResources, meta: { title: '资源管理' } },
      { path: 'announcements', component: AdminAnnouncements, meta: { title: '公告管理' } },
      { path: 'tech-review', component: TechReview, meta: { title: '前沿技术审核' } },
      { path: 'wechat-review', component: WechatReview, meta: { title: '公众号审核' } },
      { path: 'resource-review', component: ResourceReview, meta: { title: '资源贡献审核' } },
      { path: 'roadmap', component: RoadmapAdmin, meta: { title: '学习路线管理' } },
      { path: 'competition', component: AdminCompetition, meta: { title: '竞赛管理' } },
      { path: 'showcase', component: ShowcaseAdmin, meta: { title: '优秀作品管理' } },
      { path: 'research-papers', component: ResearchPaperAdmin, meta: { title: '论文审核管理' } },
      { path: 'case-review', component: CaseReview, meta: { title: '真实案例审核' } },
      { path: 'experiment-review', component: ExperimentReview, meta: { title: '实验作业审核' } }
    ]
  }
]

const router = new VueRouter({
  mode: 'hash',
  base: process.env.BASE_URL,
  routes
})

router.beforeEach((to, from, next) => {
  document.title = to.meta.title ? `${to.meta.title} - AI智能体学习系统` : 'AI智能体学习系统'

  const token = localStorage.getItem('token')
  const userStr = localStorage.getItem('user')
  const user = userStr ? JSON.parse(userStr) : null
  const forceBindEmail = localStorage.getItem('needBindEmail') === '1' && user && user.needBindEmail === true
  const allowUnbound = to.meta.allowUnbound || ['/login', '/register', '/forgot-password'].includes(to.path)

  if (to.meta.requireAuth && !token) {
    next('/login?redirect=' + encodeURIComponent(to.fullPath))
    return
  }

  if (token && user && forceBindEmail && needBindEmail(user) && !allowUnbound) {
    next('/bind-email-required?redirect=' + encodeURIComponent(to.fullPath))
    return
  }

  if (token && user && !needBindEmail(user) && to.path === '/bind-email-required') {
    next('/')
    return
  }

  if (to.meta.requireAdmin && (!user || user.role !== 1)) {
    next('/')
    return
  }

  next()
})

export default router




