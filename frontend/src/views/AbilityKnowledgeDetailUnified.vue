<template>
  <div class="ability-knowledge-page">
    <div class="detail-hero" :class="current.module">
      <div class="hero-inner">
        <el-button class="back-btn" icon="el-icon-arrow-left" @click="goBack">{{ backLabel }}</el-button>
        <div class="crumbs">
          <span>{{ abilityMeta.course }}</span>
          <i class="el-icon-arrow-right"></i>
          <span>{{ abilityMeta.title }}</span>
          <i class="el-icon-arrow-right"></i>
          <span>{{ current.title }}</span>
        </div>
      </div>
    </div>

    <div class="detail-wrap" :class="{ 'visual-focus': isAlgorithmDetail && activeTab === 'visual' }">
      <main class="detail-main">
        <section class="title-card">
          <span class="type-pill" :class="current.module">
            <i :class="current.icon"></i>
            {{ current.type }}
          </span>
          <h1>{{ current.title }}</h1>
          <p>{{ current.subtitle }}</p>
          <!-- 复杂度 + 应用场景（仅算法建模能力下的 5 大模块显示） -->
          <div v-if="isAlgorithmDetail && algorithmDetail" class="algo-meta-row">
            <div class="algo-tags">
              <span class="algo-tag" v-if="algorithmDetail.complexity">
                <i class="el-icon-time"></i>
                <em>时间复杂度</em>
                <b>{{ algorithmDetail.complexity }}</b>
              </span>
              <span class="algo-tag" v-if="algorithmDetail.spaceComplexity">
                <i class="el-icon-coin"></i>
                <em>空间复杂度</em>
                <b>{{ algorithmDetail.spaceComplexity }}</b>
              </span>
              <span class="algo-tag" v-if="algorithmDetail.stability">
                <i class="el-icon-warning-outline"></i>
                <em>稳定性</em>
                <b>{{ algorithmDetail.stability }}</b>
              </span>
            </div>
            <div class="algo-scenarios" v-if="algorithmDetail.scenarios && algorithmDetail.scenarios.length">
              <span class="scenarios-label">典型应用场景：</span>
              <span v-for="s in algorithmDetail.scenarios" :key="s" class="scenario-chip">{{ s }}</span>
            </div>
          </div>
        </section>

        <!-- Tab 切换：算法讲解 / 算法可视化（仅算法建模能力显示） -->
        <div v-if="isAlgorithmDetail" class="detail-tabs">
          <button
            class="detail-tab"
            :class="{ active: activeTab === 'explain' }"
            @click="activeTab = 'explain'"
          >
            <i class="el-icon-reading"></i>
            算法讲解
          </button>
          <button
            class="detail-tab"
            :class="{ active: activeTab === 'visual' }"
            @click="activeTab = 'visual'"
          >
            <i class="el-icon-view"></i>
            算法可视化
          </button>
        </div>

        <section v-if="!isAlgorithmDetail || activeTab === 'explain'" class="content-card">
          <div class="section-title">
            <i class="el-icon-reading"></i>
            <h3>内容介绍</h3>
          </div>
          <div class="article-body">
            <h2>{{ current.question }}</h2>
            <p>{{ current.intro }}</p>
            <h3>{{ current.compareTitle }}</h3>
            <div class="compare-table">
              <div v-for="item in current.compare" :key="item.label">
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

        <!-- 算法可视化区域 -->
        <section v-if="isAlgorithmDetail && activeTab === 'visual'" class="content-card visual-card">
          <algorithm-visualizer
            v-if="algorithmDetail"
            :type="algorithmDetail.visualType"
            :config="algorithmDetail.visualConfig"
            :code="algorithmDetail.code"
            :code-lang="algorithmDetail.codeLang || 'Python'"
            :title="algorithmDetail.visualTitle || `以 ${current.title} 为例`"
            :description="algorithmDetail.visualDesc"
          />
          <div v-else class="visual-placeholder">
            <i class="el-icon-picture-outline"></i>
            <p>该知识点的算法可视化正在建设中</p>
          </div>
        </section>

        <section class="content-card">
          <div class="section-title">
            <i class="el-icon-link"></i>
            <h3>{{ current.resourceSectionTitle }}</h3>
          </div>
          <div class="resource-list">
            <button v-for="resource in current.resources" :key="resource.title" class="resource-card" @click="openResource(resource)">
              <i :class="resource.icon"></i>
              <div>
                <strong>{{ resource.title }}</strong>
                <p>{{ resource.desc }}</p>
              </div>
              <i class="el-icon-arrow-right"></i>
            </button>
          </div>
        </section>
      </main>

      <aside class="detail-side">
        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-info"></i>
            <h3>学习信息</h3>
          </div>
          <div class="info-row">
            <span>难度等级</span>
            <el-tag size="small" type="success">{{ current.level }}</el-tag>
          </div>
          <div class="info-row">
            <span>资源类型</span>
            <el-tag size="small">{{ current.type }}</el-tag>
          </div>
          <div class="info-row">
            <span>预计时长</span>
            <strong>{{ current.minutes }} 分钟</strong>
          </div>
          <div class="info-row">
            <span>学习状态</span>
            <el-tag size="small" :type="learned ? 'success' : 'info'">{{ learned ? '已学习' : '未学习' }}</el-tag>
          </div>
        </section>

        <section class="side-card action-card">
          <el-button type="primary" :icon="learned ? 'el-icon-check' : 'el-icon-edit'" @click="markLearned">
            {{ learned ? '已标记完成' : '标记为已学' }}
          </el-button>
          <el-button icon="el-icon-chat-dot-round" @click="openAiDialog">AI助教答疑</el-button>
          <el-button type="success" icon="el-icon-upload2" @click="openSubmitDialog">贡献资源</el-button>
        </section>

        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-connection"></i>
            <h3>{{ relatedTitle }}</h3>
          </div>
          <button v-for="item in relatedNodes" :key="item.key" class="related-item" @click="goToNode(item.key)">
            <i :class="item.icon"></i>
            <span>{{ item.title }}</span>
          </button>
        </section>
      </aside>
    </div>

    <el-dialog title="AI助教答疑" :visible.sync="aiDialogVisible" width="560px">
      <div class="ai-dialog">
        <div class="ai-question">
          <i class="el-icon-chat-dot-round"></i>
          <div>
            <strong>{{ current.title }} 可以怎么学？</strong>
            <p>{{ aiAnswer }}</p>
          </div>
        </div>
        <el-input v-model="aiQuestion" type="textarea" :rows="4" placeholder="输入你想问的问题，例如：这个知识点和机器学习有什么关系？" />
      </div>
      <span slot="footer">
        <el-button @click="aiDialogVisible = false">关闭</el-button>
        <el-button type="primary" @click="askAi">发送问题</el-button>
      </span>
    </el-dialog>

    <el-dialog title="贡献学习资源" :visible.sync="submitDialogVisible" width="620px">
      <el-form :model="submissionForm" label-width="86px">
        <el-form-item label="资源标题">
          <el-input v-model="submissionForm.title" placeholder="例如：半结构化数据案例讲义" />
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
  </div>
</template>

<script>
import AlgorithmVisualizer from '@/components/AlgorithmVisualizer.vue'

// 算法建模能力 - 各知识点的复杂度、可视化配置、代码
const ALGORITHM_DETAIL = {
  // 智能搜索策略 - 启发式搜索（A*）
  heuristic: {
    complexity: 'O(b^d)',
    spaceComplexity: 'O(b^d)',
    stability: null,
    scenarios: ['路径规划', '游戏 AI 寻路', '地图导航', '机器人避障'],
    visualType: 'grid-search',
    visualTitle: '以 A* 搜索为例',
    visualDesc: '在 10×10 网格中，从绿色起点 S 搜索到红色终点 G，避开灰色障碍物。蓝色为当前扩展节点，黄色为 Open 列表，浅蓝为 Closed 列表，金色为最终路径。每格显示 g（已走代价）、h（启发估值）、f（总估值）。',
    visualConfig: {
      rows: 10,
      cols: 10,
      cellSize: 44,
      start: [0, 0],
      goal: [9, 9],
      algorithm: 'astar',
      obstacles: [
        [1, 2], [1, 3], [1, 4],
        [3, 5], [3, 6], [3, 7],
        [5, 1], [5, 2],
        [6, 4], [7, 4], [8, 4],
        [2, 7], [2, 8]
      ]
    },
    code: `import heapq

def astar(grid, start, goal):
    """
    A* 算法：在网格中寻找从 start 到 goal 的最短路径
    f(n) = g(n) + h(n)
    g(n): 从起点到 n 的实际代价
    h(n): 从 n 到终点的启发式估值（曼哈顿距离）
    """
    rows, cols = len(grid), len(grid[0])
    open_set = []
    heapq.heappush(open_set, (0, start))
    came_from = {}
    g_score = {start: 0}
    f_score = {start: heuristic(start, goal)}

    while open_set:
        # 取 f 值最小的节点
        _, current = heapq.heappop(open_set)

        if current == goal:
            return reconstruct_path(came_from, current)

        for neighbor in get_neighbors(current, rows, cols):
            # 跳过障碍物
            if grid[neighbor[0]][neighbor[1]] == 1:
                continue

            tentative_g = g_score[current] + 1
            if tentative_g < g_score.get(neighbor, float('inf')):
                came_from[neighbor] = current
                g_score[neighbor] = tentative_g
                f_score[neighbor] = tentative_g + heuristic(neighbor, goal)
                heapq.heappush(open_set, (f_score[neighbor], neighbor))

    return None  # 无路径

def heuristic(a, b):
    # 曼哈顿距离
    return abs(a[0] - b[0]) + abs(a[1] - b[1])

def get_neighbors(node, rows, cols):
    r, c = node
    dirs = [(-1,0),(1,0),(0,-1),(0,1)]
    return [(r+dr, c+dc) for dr, dc in dirs
            if 0 <= r+dr < rows and 0 <= c+dc < cols]

def reconstruct_path(came_from, current):
    path = [current]
    while current in came_from:
        current = came_from[current]
        path.append(current)
    return path[::-1]`
  },

  // 无信息搜索（BFS/DFS） - 同样使用 grid-search 渲染器
  uninformed: {
    complexity: 'O(b^d)',
    spaceComplexity: 'O(b^d)',
    stability: null,
    scenarios: ['树的遍历', '连通性判断', '最短步数（无权图）', '状态空间探索'],
    visualType: 'grid-search',
    visualTitle: '以 BFS 广度优先搜索为例',
    visualDesc: '在 10×10 网格中，从绿色起点 S 用 BFS 搜索到红色终点 G。BFS 不使用启发式信息，按层扩展，能保证无权图最短路径。',
    visualConfig: {
      rows: 10,
      cols: 10,
      cellSize: 44,
      start: [0, 0],
      goal: [9, 9],
      algorithm: 'bfs',
      obstacles: [
        [1, 2], [1, 3],
        [3, 5], [3, 6],
        [5, 1], [6, 1],
        [6, 4], [7, 4],
        [2, 8]
      ]
    },
    code: `from collections import deque

def bfs(grid, start, goal):
    """
    BFS 广度优先搜索
    使用队列按层扩展，保证无权图最短路径
    """
    rows, cols = len(grid), len(grid[0])
    queue = deque([start])
    visited = {start}
    came_from = {}

    while queue:
        current = queue.popleft()

        if current == goal:
            return reconstruct_path(came_from, current)

        for neighbor in get_neighbors(current, rows, cols):
            if grid[neighbor[0]][neighbor[1]] == 1:
                continue
            if neighbor not in visited:
                visited.add(neighbor)
                came_from[neighbor] = current
                queue.append(neighbor)

    return None

def get_neighbors(node, rows, cols):
    r, c = node
    dirs = [(-1,0),(1,0),(0,-1),(0,1)]
    return [(r+dr, c+dc) for dr, dc in dirs
            if 0 <= r+dr < rows and 0 <= c+dc < cols]

def reconstruct_path(came_from, current):
    path = [current]
    while current in came_from:
        current = came_from[current]
        path.append(current)
    return path[::-1]`
  },

  // 知识与不确定性推理 - 贝叶斯网络推理（概率与时序推理卡片）
  probabilistic: {
    complexity: 'O(V + E)',
    spaceComplexity: 'O(V + E)',
    stability: null,
    scenarios: ['医疗诊断', '故障诊断', '风险评估', '因果推断'],
    visualType: 'network',
    visualTitle: '以贝叶斯网络推理为例',
    visualDesc: '构建"下雨→草地湿润←洒水车→路滑"贝叶斯网络。黄色为证据节点（观察到下雨），蓝色为查询节点（路滑），红色边框为当前激活节点。消息沿网络边逐层传播，最终计算查询节点的后验概率。',
    visualConfig: {
      subType: 'bayesian',
      nodes: [
        { id: 'R', label: '下雨', x: 150, y: 140 },
        { id: 'S', label: '洒水车', x: 150, y: 380 },
        { id: 'W', label: '草地湿润', x: 390, y: 260 },
        { id: 'L', label: '路滑', x: 630, y: 260 }
      ],
      edges: [
        { from: 'R', to: 'W' },
        { from: 'S', to: 'W' },
        { from: 'W', to: 'L' }
      ],
      evidence: { R: true },
      query: 'L'
    },
    code: `import numpy as np

# 贝叶斯网络：下雨 → 草地湿润 ← 洒水车 → 路滑
# 先验概率
P_rain = 0.3           # P(下雨)
P_sprinkler = 0.5      # P(洒水车)

# 条件概率表（CPT）
# P(湿润 | 下雨, 洒水车)
P_wet = {
    (True, True): 0.99,
    (True, False): 0.80,
    (False, True): 0.90,
    (False, False): 0.10
}
# P(路滑 | 湿润)
P_slippery = {True: 0.70, False: 0.05}

def inference(evidence):
    """基于证据的精确推理（变量消元）"""
    rain = evidence.get('rain')
    # 边化洒水车：P(湿润|下雨) = Σ P(湿润|下雨,洒水)·P(洒水)
    if rain is True:
        p_wet = (P_wet[(True, True)] * P_sprinkler +
                 P_wet[(True, False)] * (1 - P_sprinkler))
    else:
        p_wet = (P_wet[(False, True)] * P_sprinkler +
                 P_wet[(False, False)] * (1 - P_sprinkler))
    # P(路滑) = P(路滑|湿)·P(湿) + P(路滑|不湿)·P(不湿)
    return P_slippery[True] * p_wet + P_slippery[False] * (1 - p_wet)

# 观察到下雨，推断路滑后验概率
posterior = inference({'rain': True})
print(f"P(路滑 | 下雨) = {posterior:.3f}")`
  },

  // 传统机器学习基础 - K-Means 聚类（无监督学习卡片）
  unsupervised: {
    complexity: 'O(n·k·I)',
    spaceComplexity: 'O(n + k)',
    stability: '不稳定（依赖初始中心）',
    scenarios: ['客户分群', '图像压缩', '异常检测', '模式识别'],
    visualType: 'scatter',
    visualTitle: '以 K-Means 聚类为例',
    visualDesc: '二维平面上 30 个数据点，使用 K=3 进行 K-Means 聚类。彩色圆点表示已分配簇，环形标记为聚类中心。每轮先分配点（E 步），再更新中心（M 步），直到中心不再变化。',
    visualConfig: {
      k: 3,
      maxIter: 8,
      points: [
        {x: 130, y: 380}, {x: 160, y: 410}, {x: 145, y: 400}, {x: 155, y: 390},
        {x: 150, y: 395}, {x: 120, y: 390}, {x: 170, y: 400}, {x: 140, y: 370},
        {x: 130, y: 420}, {x: 155, y: 395},
        {x: 490, y: 380}, {x: 520, y: 410}, {x: 505, y: 400}, {x: 515, y: 390},
        {x: 510, y: 395}, {x: 480, y: 390}, {x: 530, y: 400}, {x: 500, y: 370},
        {x: 490, y: 420}, {x: 515, y: 395},
        {x: 310, y: 120}, {x: 340, y: 150}, {x: 325, y: 140}, {x: 335, y: 130},
        {x: 330, y: 135}, {x: 300, y: 130}, {x: 350, y: 140}, {x: 320, y: 110},
        {x: 310, y: 160}, {x: 335, y: 135}
      ]
    },
    code: `import numpy as np

def kmeans(X, k, max_iter=100):
    """
    K-Means 聚类算法
    X: 数据点 (n_samples, n_features)
    k: 聚类数
    """
    # 1. 随机初始化 k 个聚类中心
    idx = np.random.choice(len(X), k, replace=False)
    centroids = X[idx].copy()

    for it in range(max_iter):
        # 2. 分配步骤（E 步）：每个点分配到最近中心
        dists = np.linalg.norm(X[:, None] - centroids, axis=2)
        labels = np.argmin(dists, axis=1)

        # 3. 更新步骤（M 步）：中心取簇内均值
        new_c = np.array([
            X[labels == i].mean(axis=0) if np.any(labels == i) else centroids[i]
            for i in range(k)
        ])

        # 4. 收敛判断
        if np.allclose(centroids, new_c):
            print(f"收敛于第 {it+1} 轮")
            break
        centroids = new_c

    return labels, centroids

# 生成 3 簇数据
np.random.seed(42)
X = np.vstack([
    np.random.randn(20, 2) + [2, 2],
    np.random.randn(20, 2) + [8, 2],
    np.random.randn(20, 2) + [5, 6]
])

labels, centroids = kmeans(X, k=3)
print("聚类中心：")
print(centroids)`
  },

  // 群智能与进化算法 - PSO 粒子群优化（群智能优化算法卡片）
  'swarm-opt': {
    complexity: 'O(N·D·T)',
    spaceComplexity: 'O(N·D)',
    stability: '稳定',
    scenarios: ['函数优化', '参数寻优', '路径规划', '神经网络训练'],
    visualType: 'particles',
    visualTitle: '以 PSO 粒子群优化为例',
    visualDesc: '25 个粒子在二维空间搜索目标点（红色十字）。每个粒子受个体最优 pBest 和全局最优 gBest 共同影响，绿色圆圈为当前全局最优。蓝色箭头表示粒子速度方向，迭代过程中粒子逐渐聚集到目标。',
    visualConfig: {
      numParticles: 25,
      maxIter: 30,
      target: [3, 3],
      bounds: { xMin: 0, xMax: 6, yMin: 0, yMax: 6 }
    },
    code: `import numpy as np

def pso(fitness_fn, bounds, n=30, max_iter=50,
        w=0.5, c1=1.5, c2=1.5):
    """
    粒子群优化（PSO）
    fitness_fn: 适应度函数（越小越好）
    bounds: {'xMin','xMax','yMin','yMax'}
    n: 粒子数
    """
    dim = 2
    # 初始化位置和速度
    pos = np.random.uniform(
        [bounds['xMin'], bounds['yMin']],
        [bounds['xMax'], bounds['yMax']],
        (n, dim))
    vel = np.random.uniform(-0.5, 0.5, (n, dim))

    # 个体最优
    pBest = pos.copy()
    pBest_fit = np.array([fitness_fn(p) for p in pos])
    # 全局最优
    g = np.argmin(pBest_fit)
    gBest = pos[g].copy()
    gBest_fit = pBest_fit[g]

    for it in range(max_iter):
        for i in range(n):
            r1, r2 = np.random.rand(dim), np.random.rand(dim)
            # 速度更新：惯性 + 认知 + 社会
            vel[i] = (w * vel[i]
                      + c1 * r1 * (pBest[i] - pos[i])
                      + c2 * r2 * (gBest - pos[i]))
            # 位置更新 + 边界约束
            pos[i] = np.clip(pos[i] + vel[i],
                             [bounds['xMin'], bounds['yMin']],
                             [bounds['xMax'], bounds['yMax']])
            # 更新最优
            fit = fitness_fn(pos[i])
            if fit < pBest_fit[i]:
                pBest[i] = pos[i].copy()
                pBest_fit[i] = fit
                if fit < gBest_fit:
                    gBest = pos[i].copy()
                    gBest_fit = fit
        if gBest_fit < 1e-4:
            print(f"收敛于第 {it+1} 轮")
            break
    return gBest, gBest_fit

# 目标：最小化 (x-3)² + (y-3)²
g, f = pso(lambda p: (p[0]-3)**2 + (p[1]-3)**2,
           {'xMin': 0, 'xMax': 6, 'yMin': 0, 'yMax': 6})
print(f"全局最优：{g}, 误差：{f:.6f}")`
  },

  // 神经网络与深度学习 - 前向传播（基础人工神经网络卡片）
  ann: {
    complexity: 'O(W)',
    spaceComplexity: 'O(W)',
    stability: '稳定',
    scenarios: ['模式识别', '分类回归', '特征学习', '函数逼近'],
    visualType: 'network',
    visualTitle: '以前向传播为例',
    visualDesc: '构建 2-3-1 全连接神经网络。输入层 2 个神经元接收特征，隐藏层 3 个神经元使用 sigmoid 激活，输出层 1 个神经元。节点填充深度表示激活值大小，连线粗细表示权重绝对值，绿色为正权重，红色为负权重。当前计算的神经元高亮显示。',
    visualConfig: {
      subType: 'neural',
      layers: [2, 3, 1],
      input: [0.5, 0.8]
    },
    code: `import numpy as np

def sigmoid(x):
    """Sigmoid 激活函数"""
    return 1 / (1 + np.exp(-x))

def forward(layers, weights, biases, x):
    """
    神经网络前向传播
    layers: 网络结构 [2, 3, 1]
    weights: 每层权重矩阵
    biases: 每层偏置向量
    x: 输入向量
    """
    a = x
    for l in range(len(layers) - 1):
        # z = W·a + b
        z = np.dot(weights[l], a) + biases[l]
        a = sigmoid(z)
        print(f"层 {l+1} 输出：{a}")
    return a

# 网络结构：2 → 3 → 1
layers = [2, 3, 1]
np.random.seed(42)
weights = [
    np.random.randn(3, 2) * 0.5,   # 输入层 → 隐藏层
    np.random.randn(1, 3) * 0.5    # 隐藏层 → 输出层
]
biases = [
    np.random.randn(3) * 0.2,
    np.random.randn(1) * 0.2
]

x = np.array([0.5, 0.8])
output = forward(layers, weights, biases, x)
print(f"最终输出：{output[0]:.4f}")`
  },

  // 监督学习 - 线性回归（梯度下降）
  supervised: {
    complexity: 'O(n·iter)',
    spaceComplexity: 'O(n)',
    stability: '稳定',
    scenarios: ['房价预测', '销量预测', '风险评估', '趋势分析'],
    visualType: 'scatter',
    visualTitle: '以线性回归为例',
    visualDesc: '15 个数据点围绕真实直线 y = 2x + 1 分布（带噪声）。红色直线为当前拟合模型，红色虚线为预测误差。梯度下降每步更新 w 和 b，MSE 损失逐步下降。',
    visualConfig: {
      subType: 'regression',
      lr: 0.01,
      maxIter: 60,
      points: [
        { x: 1, y: 3.2 }, { x: 1.5, y: 4.3 }, { x: 2, y: 4.8 },
        { x: 2.5, y: 6.2 }, { x: 3, y: 6.7 }, { x: 3.5, y: 8.3 },
        { x: 4, y: 8.8 }, { x: 4.5, y: 10.2 }, { x: 5, y: 10.7 },
        { x: 5.5, y: 12.3 }, { x: 6, y: 12.8 }, { x: 6.5, y: 14.2 },
        { x: 7, y: 14.7 }, { x: 7.5, y: 16.3 }, { x: 8, y: 16.8 }
      ]
    },
    code: `import numpy as np

def linear_regression(X, y, lr=0.01, epochs=1000):
    """
    线性回归：梯度下降拟合 y = w*x + b
    损失函数：MSE = (1/n) * Σ(pred - y)²
    """
    w, b = 0.0, 0.0
    n = len(X)
    for epoch in range(epochs):
        # 前向预测
        pred = w * X + b
        # 计算梯度
        dw = (2/n) * np.sum((pred - y) * X)
        db = (2/n) * np.sum(pred - y)
        # 参数更新
        w -= lr * dw
        b -= lr * db
        # 收敛判定
        if abs(dw) < 1e-6 and abs(db) < 1e-6:
            break
    return w, b

# 训练数据
X = np.array([1, 2, 3, 4, 5, 6, 7, 8])
y = np.array([3.2, 4.8, 6.7, 8.8, 10.7, 12.8, 14.7, 16.8])

w, b = linear_regression(X, y)
print(f"拟合结果：y = {w:.3f}x + {b:.3f}")`
  },

  // 强化学习基础 - Q-learning（网格世界）
  'rl-basic': {
    complexity: 'O(S·A·E)',
    spaceComplexity: 'O(S·A)',
    stability: '稳定',
    scenarios: ['游戏 AI', '机器人控制', '推荐系统', '资源调度'],
    visualType: 'grid-search',
    visualTitle: '以 Q-learning 为例',
    visualDesc: '智能体在 6×6 网格中学习从绿色起点到红色终点的最优策略。每格显示 4 个动作的 Q 值，红色箭头为最优动作。黄色为已访问状态，蓝色圆点为智能体。ε-贪心探索 + Bellman 更新。',
    visualConfig: {
      algorithm: 'qlearning',
      rows: 6,
      cols: 6,
      cellSize: 60,
      start: [0, 0],
      goal: [5, 5],
      obstacles: [[1, 2], [2, 2], [3, 2], [3, 3], [3, 4]],
      episodes: 40,
      lr: 0.2,
      gamma: 0.9,
      epsilon: 0.3
    },
    code: `import numpy as np

def q_learning(env, episodes=1000, lr=0.2, gamma=0.9, epsilon=0.3):
    """
    Q-learning：时序差分强化学习
    Q(s,a) ← Q(s,a) + α[r + γ·max_a' Q(s',a') - Q(s,a)]
    """
    n_states = env.n_states
    n_actions = env.n_actions
    Q = np.zeros((n_states, n_actions))

    for ep in range(episodes):
        s = env.reset()
        for step in range(100):
            # ε-贪心策略
            if np.random.random() < epsilon:
                a = np.random.randint(n_actions)
            else:
                a = np.argmax(Q[s])
            # 执行动作
            s_next, r, done = env.step(a)
            # Q 值更新（Bellman 方程）
            target = r + gamma * np.max(Q[s_next]) * (not done)
            Q[s, a] += lr * (target - Q[s, a])
            s = s_next
            if done:
                break
    return Q

# 训练后提取贪心策略
policy = np.argmax(Q, axis=1)`
  },

  // 进化算法 - 遗传算法（二进制编码）
  evolutionary: {
    complexity: 'O(P·L·G)',
    spaceComplexity: 'O(P·L)',
    stability: '随机性',
    scenarios: ['组合优化', '参数寻优', '调度问题', '神经网络架构搜索'],
    visualType: 'particles',
    visualTitle: '以遗传算法为例',
    visualDesc: '20 个个体用 10 位二进制染色体编码，目标值为 7。绿色散点为个体，颜色深浅表示适应度，黄色圆圈为当前最优个体。红色虚线为目标值。每代经历选择→交叉→变异。',
    visualConfig: {
      subType: 'ga',
      popSize: 20,
      chromosomeLen: 10,
      maxGen: 25,
      crossoverRate: 0.8,
      mutationRate: 0.05,
      target: 7
    },
    code: `import numpy as np

def genetic_algorithm(pop_size=20, chrom_len=10, generations=50,
                      crossover_rate=0.8, mutation_rate=0.05, target=7):
    """
    遗传算法：选择 → 交叉 → 变异
    适应度 = 1 / (1 + |decode(chrom) - target|)
    """
    # 初始化种群
    pop = np.random.randint(0, 2, (pop_size, chrom_len))

    def decode(chrom):
        return int(''.join(map(str, chrom)), 2)

    def fitness(ind):
        return 1 / (1 + abs(decode(ind) - target))

    for gen in range(generations):
        # 计算适应度
        fits = np.array([fitness(ind) for ind in pop])
        # 锦标赛选择
        new_pop = []
        for _ in range(pop_size):
            i, j = np.random.randint(0, pop_size, 2)
            new_pop.append(pop[i] if fits[i] > fits[j] else pop[j])
        pop = np.array(new_pop)
        # 单点交叉
        for i in range(0, pop_size, 2):
            if np.random.random() < crossover_rate:
                pt = np.random.randint(1, chrom_len)
                pop[i, pt:], pop[i+1, pt:] = pop[i+1, pt:].copy(), pop[i, pt:].copy()
        # 位变异
        for ind in pop:
            for j in range(chrom_len):
                if np.random.random() < mutation_rate:
                    ind[j] = 1 - ind[j]
        # 最优个体
        best = pop[np.argmax([fitness(ind) for ind in pop])]
        if decode(best) == target:
            break
    return best`
  },

  // 循环神经网络与注意力 - RNN 时序展开
  'rnn-attention': {
    complexity: 'O(T·H²)',
    spaceComplexity: 'O(T·H)',
    stability: '稳定',
    scenarios: ['机器翻译', '语音识别', '文本生成', '时间序列预测'],
    visualType: 'network',
    visualTitle: '以 RNN 时序展开为例',
    visualDesc: 'RNN 处理输入序列 [1,0,1,0,1]。每个时步接收输入 xt，更新隐藏状态 ht（4 个神经元），输出 yt。红色横向连线 Wh 为循环权重，在时步间传递历史信息。黄色框为当前时步，红色神经元表示激活。',
    visualConfig: {
      subType: 'rnn',
      sequence: [1, 0, 1, 0, 1],
      hiddenSize: 4
    },
    code: `import numpy as np

def rnn_forward(sequence, hidden_size=4):
    """
    RNN 前向传播（时序展开）
    h_t = tanh(Wx · x_t + Wh · h_{t-1} + b_h)
    y_t = sigmoid(Wy · h_t + b_y)
    """
    # 初始化权重
    Wx = np.random.randn(hidden_size, 1) * 0.5
    Wh = np.random.randn(hidden_size, hidden_size) * 0.5
    Wy = np.random.randn(1, hidden_size) * 0.5
    bh = np.zeros((hidden_size, 1))
    by = np.zeros((1, 1))

    h = np.zeros((hidden_size, 1))  # 初始隐藏状态
    outputs = []

    for t, x in enumerate(sequence):
        # 前向计算
        h = np.tanh(Wx * x + Wh @ h + bh)
        y = 1 / (1 + np.exp(-(Wy @ h + by)))  # sigmoid
        outputs.append(y[0, 0])
        print(f"t={t+1}: x={x}, h={h.flatten().round(3)}, y={y[0,0]:.3f}")

    return outputs

# 处理序列
seq = [1, 0, 1, 0, 1]
outputs = rnn_forward(seq)`
  },

  // 卷积神经网络 - 卷积运算
  cnn: {
    complexity: 'O(K²·C·H·W)',
    spaceComplexity: 'O(C·H·W)',
    stability: '稳定',
    scenarios: ['图像分类', '目标检测', '人脸识别', '医学影像分析'],
    visualType: 'convolution',
    visualTitle: '以卷积运算为例',
    visualDesc: '5×5 输入矩阵与 2×2 卷积核做卷积，步长 1，输出 4×4 特征图。蓝色框为当前卷积窗口，黄色为正在相乘的元素，绿色为已写入的输出。',
    visualConfig: {
      input: [
        [1, 2, 0, 1, 2],
        [0, 1, 2, 1, 0],
        [2, 0, 1, 2, 1],
        [1, 2, 0, 1, 0],
        [0, 1, 2, 0, 1]
      ],
      kernel: [
        [1, 0],
        [0, -1]
      ],
      stride: 1
    },
    code: `import numpy as np

def conv2d(input_mat, kernel, stride=1):
    """
    二维卷积运算
    output[i,j] = Σ input[i*stride+ki, j*stride+kj] * kernel[ki, kj]
    """
    in_h, in_w = input_mat.shape
    k_h, k_w = kernel.shape
    out_h = (in_h - k_h) // stride + 1
    out_w = (in_w - k_w) // stride + 1
    output = np.zeros((out_h, out_w))

    for i in range(out_h):
        for j in range(out_w):
            # 提取当前窗口
            window = input_mat[i*stride:i*stride+k_h,
                               j*stride:j*stride+k_w]
            # 点积求和
            output[i, j] = np.sum(window * kernel)

    return output

# 边缘检测卷积核
kernel = np.array([[1, 0],
                   [0, -1]])
input_mat = np.array([[1, 2, 0, 1, 2],
                      [0, 1, 2, 1, 0],
                      [2, 0, 1, 2, 1],
                      [1, 2, 0, 1, 0],
                      [0, 1, 2, 0, 1]])
feature_map = conv2d(input_mat, kernel)
print(feature_map)`
  },

  // 博弈搜索 - Minimax + Alpha-Beta 剪枝
  game: {
    complexity: 'O(b^d)',
    spaceComplexity: 'O(b·d)',
    stability: '稳定',
    scenarios: ['棋类 AI', '游戏决策', '对抗博弈', '资源分配'],
    visualType: 'tree',
    visualTitle: '以 Minimax + α-β 剪枝为例',
    visualDesc: '深度 3、分支 3 的博弈树，27 个叶子节点。MAX 层（蓝）取最大值，MIN 层（粉）取最小值。黄色为当前评估节点，灰色虚线为被 α-β 剪枝的节点。',
    visualConfig: {
      depth: 3,
      branching: 3,
      leafValues: [3, 5, 2, 9, 1, 7, 4, 6, 8, 0, 5, 3, 7, 2, 8, 4, 1, 9, 6, 0, 2, 5, 8, 3, 1, 7, 4]
    },
    code: `def minimax(node, depth, is_max, alpha=-inf, beta=inf):
    """
    Minimax + Alpha-Beta 剪枝
    is_max: 当前层是否为 MAX 层
    alpha: MAX 已知最优下界
    beta:  MIN 已知最优上界
    """
    if depth == 0 or is_terminal(node):
        return evaluate(node)

    if is_max:
        best = -inf
        for child in children(node):
            val = minimax(child, depth-1, False, alpha, beta)
            best = max(best, val)
            alpha = max(alpha, best)
            if beta <= alpha:
                break  # β 剪枝：MIN 不会选这条分支
        return best
    else:
        best = inf
        for child in children(node):
            val = minimax(child, depth-1, True, alpha, beta)
            best = min(best, val)
            beta = min(beta, best)
            if beta <= alpha:
                break  # α 剪枝：MAX 不会选这条分支
        return best

# 在井字棋/五子棋中：
# 估值函数 evaluate() 评估当前局面对我方有利程度
# 搜索深度 depth 越大，AI 棋力越强但计算量指数增长`
  },

  // 知识表示与逻辑推理 - 命题逻辑归结反演
  logic: {
    complexity: 'O(2^n)',
    spaceComplexity: 'O(子句数)',
    stability: '完备',
    scenarios: ['自动定理证明', '知识图谱推理', '专家系统', '形式验证'],
    visualType: 'logic',
    visualTitle: '以命题逻辑归结反演为例',
    visualDesc: '证明：若 P→Q 且 Q→R 且 P，则 R 成立。将目标否定 ¬R 加入子句集，反复归结（消去互补对），推出空子句 □ 即证明成功。黄色为父辈子句，绿色为新归结式。',
    visualConfig: {
      clauses: [['¬P', 'Q'], ['¬Q', 'R'], ['P'], ['¬R']],
      goal: 'R',
      knowledge: '若 P→Q 且 Q→R 且 P',
      resolutionSteps: [
        { parent1: 0, parent2: 2, literal: 'P', result: ['Q'], desc: 'C1(¬P∨Q) 与 C3(P) 归结：消去互补对 P/¬P，得新子句 Q' },
        { parent1: 1, parent2: 4, literal: 'Q', result: ['R'], desc: 'C2(¬Q∨R) 与 C5(Q) 归结：消去互补对 Q/¬Q，得新子句 R' },
        { parent1: 5, parent2: 3, literal: 'R', result: [], desc: 'C6(R) 与 C4(¬R) 归结：消去互补对 R/¬R，得空子句 □' }
      ]
    },
    code: `def resolve(clause1, clause2):
    """
    命题逻辑归结：从两个子句中消去互补对
    返回所有可能的归结式
    """
    resolvents = []
    for lit1 in clause1:
        # 寻找互补文字
        complement = neg(lit1)  # P ↔ ¬P
        if complement in clause2:
            # 归结：移除互补对，合并剩余文字
            new_clause = (clause1 - {lit1}) | (clause2 - {complement})
            resolvents.append(frozenset(new_clause))
    return resolvents

def resolution_proof(kb, goal):
    """
    归结反演：证明 kb ⊢ goal
    1. 将目标取反 ¬goal 加入知识库
    2. 转换为合取范式（CNF）子句集
    3. 反复归结，直到推出空子句 □ 或无新子句
    """
    clauses = to_cnf(kb) | to_cnf(f"¬({goal})")
    while True:
        new = set()
        for c1, c2 in pairs(clauses):
            resolvents = resolve(c1, c2)
            if frozenset() in resolvents:
                return True  # 推出空子句，证明成功
            new |= resolvents
        if new <= clauses:
            return False  # 无新子句，证明失败
        clauses |= new

# 证明：P→Q, Q→R, P ⊢ R
kb = ["P→Q", "Q→R", "P"]
assert resolution_proof(kb, "R")  # True`
  }
}

const NODE_DATA = {
  'structured-data': ['结构化数据', '数据表、字段、主键、关系模型与 SQL 查询。'],
  'unstructured-data': ['非结构化数据', '文本、图像、音频、视频等没有固定表结构的数据。'],
  'semi-structured-data': ['半结构化数据', 'JSON、XML、日志等带有弱结构的数据组织形式。'],
  'data-source': ['数据获取', '从业务系统、开放数据集、传感器和网络平台采集样本。'],
  'data-labeling': ['数据标注', '为样本添加分类、边界框、实体、语义等监督信号。'],
  'data-cleaning': ['数据清洗', '处理缺失、重复、异常和噪声数据。'],
  'feature-engineering': ['特征工程', '将原始数据转换为模型更容易学习的表达。'],
  'machine-learning': ['机器学习', '让计算机从数据中学习规律并进行预测、分类或决策。'],
  'deep-learning': ['深度学习', '利用多层神经网络学习复杂特征表达。'],
  'generative-ai': ['生成式 AI', '通过大模型生成文本、图像、代码和多模态内容。'],
  'overfitting': ['过拟合泛化', '理解模型在训练集和新样本之间表现差异的原因。'],
  metrics: ['评价指标', '使用准确率、召回率、F1、AUC 等指标衡量模型效果。'],
  gpu: ['GPU 算力', '利用图形处理器进行大规模并行计算。'],
  tpu: ['TPU 芯片', '面向张量计算优化的人工智能专用芯片。'],
  'cloud-computing': ['云端计算', '使用云平台提供弹性训练、部署和服务能力。'],
  'edge-computing': ['边缘计算', '把模型部署到靠近数据产生的位置降低延迟。'],
  compression: ['模型压缩', '通过剪枝、量化、蒸馏等方法降低模型成本。'],
  parallel: ['并行推理', '通过批处理、流水线和多设备并行提升推理效率。'],
  'modeling-abstraction': ['建模问题定义', '把真实场景转化为分类、回归、聚类或推荐等可计算任务。'],
  'modeling-feature': ['数据与特征处理', '完成数据清洗、特征选择、样本划分和特征表达。'],
  'modeling-algorithm': ['模型选择与训练', '根据数据类型、任务目标和评价要求选择合适算法并完成训练。'],
  'modeling-evaluation': ['效果评估与优化', '使用准确率、召回率、误差和可解释性指标分析模型效果。'],
  'practice-case-analysis': ['AI案例拆解', '从问题、数据、模型、部署和评价五个角度分析一个智能应用案例。'],
  'practice-experiment': ['课程实验复现', '按照课程实验步骤复现模型流程，观察参数和指标变化。'],
  'practice-project': ['小项目开发', '把课程知识转化为可以展示、可以说明、可以评价的小型 AI 项目。'],
  'practice-debug': ['问题定位与改进', '分析实验失败、数据异常、模型效果不佳等问题并提出改进方案。'],
  'innovation-question': ['创新问题识别', '从专业学习、校园生活和行业场景中发现适合 AI 改进的问题。'],
  'innovation-design': ['智能方案构思', '围绕数据、模型、交互和评价设计一个可落地的智能方案。'],
  'innovation-research': ['技术趋势研读', '理解前沿技术与人工智能导论课程基础知识之间的联系。'],
  'innovation-pitch': ['创新方案路演', '清晰表达方案价值、技术路径、应用边界和潜在风险。'],
  'literacy-information': ['资料检索与判断', '判断 AI 学习资料的来源、可信度、时效性和课程相关性。'],
  'literacy-teamwork': ['小组分工协作', '在课题组任务中完成分工、协同、整合和成果共创。'],
  'literacy-critical': ['AI结果反思', '识别 AI 输出中的错误、偏见、不确定性和使用边界。'],
  'literacy-communication': ['学习成果表达', '用图表、文字和演示清楚表达 AI 学习成果。'],
  'application-prompt': ['提示词设计', '通过角色、任务、约束、示例和输出格式提升 AI 生成质量。'],
  'application-tool': ['AI工具匹配', '根据写作、编程、绘图、翻译和学习任务选择合适工具。'],
  'application-evaluation': ['AI输出校验', '从事实、逻辑、引用和适用性角度检查 AI 输出。'],
  'application-workflow': ['AI辅助学习流程', '把 AI 工具融入预习、练习、复盘和项目制作流程。'],
  'safety-privacy': ['数据隐私与授权', '理解个人信息、敏感数据和训练数据使用边界。'],
  'safety-bias': ['算法偏见识别', '分析数据来源和模型输出中可能存在的偏见风险。'],
  'safety-copyright': ['生成内容版权', '理解 AI 生成内容的引用、署名、版权和二次使用风险。'],
  'safety-integrity': ['AI辅助边界', '明确课程作业中 AI 辅助、个人原创和学术诚信的边界。'],
  // ===== 算法建模能力 - 5 大模块下的 13 个二级知识点 =====
  // 智能搜索策略
  uninformed: ['无信息搜索', '盲目搜索：广度优先、深度优先、一致代价搜索。'],
  heuristic: ['启发式搜索', 'A* 算法、贪婪最佳优先搜索等智能搜索策略。'],
  game: ['博弈对抗搜索', 'Minimax、Alpha-Beta 剪枝等博弈树搜索。'],
  // 知识与不确定性推理
  logic: ['逻辑推理', '命题逻辑、一阶逻辑、归结原理等确定性推理。'],
  probabilistic: ['概率与时序推理', '贝叶斯网络、隐马尔可夫、动态贝叶斯网络。'],
  // 传统机器学习基础
  supervised: ['监督学习', '分类与回归：KNN、决策树、SVM、朴素贝叶斯。'],
  unsupervised: ['无监督学习', '聚类与降维：K-Means、层次聚类、PCA。'],
  'rl-basic': ['基础强化学习', 'MDP、Q-Learning、策略迭代与值迭代。'],
  // 群智能与进化算法
  evolutionary: ['进化优化算法', '遗传算法、进化策略、差分进化。'],
  'swarm-opt': ['群智能优化算法', '粒子群优化、蚁群算法、人工蜂群。'],
  // 神经网络与深度学习
  ann: ['基础人工神经网络', '感知机、多层前馈网络、反向传播算法。'],
  cnn: ['卷积神经网络', 'CNN 在视觉任务中的应用：LeNet、AlexNet、ResNet。'],
  'rnn-attention': ['循环与注意力网络', 'RNN、LSTM、Transformer 与注意力机制。']
}

const MODULES = {
  data: { name: '数据', icon: 'el-icon-coin', color: 'data' },
  model: { name: '模型', icon: 'el-icon-cpu', color: 'model' },
  compute: { name: '算力', icon: 'el-icon-monitor', color: 'compute' },
  practice: { name: '实践应用能力', icon: 'el-icon-s-tools', color: 'practice' },
  innovation: { name: '高阶创新能力', icon: 'el-icon-s-promotion', color: 'innovation' },
  literacy: { name: '算法建模能力', icon: 'el-icon-data-analysis', color: 'literacy' },
  application: { name: 'AI应用能力', icon: 'el-icon-cpu', color: 'application' },
  safety: { name: 'AI安全与伦理', icon: 'el-icon-warning', color: 'safety' },
  // 算法建模能力 - 5 大算法模块
  search: { name: '智能搜索策略', icon: 'el-icon-search', color: 'search' },
  reasoning: { name: '知识与不确定性推理', icon: 'el-icon-cpu', color: 'reasoning' },
  ml: { name: '传统机器学习基础', icon: 'el-icon-data-analysis', color: 'ml' },
  swarm: { name: '群智能与进化算法', icon: 'el-icon-share', color: 'swarm' },
  dl: { name: '神经网络与深度学习', icon: 'el-icon-connection', color: 'dl' }
}

const ABILITY_META = {
  1: {
    title: '专业知识能力',
    course: '人工智能知识树',
    back: '返回知识树',
    related: '相关知识点'
  },
  2: {
    title: '实践应用能力',
    course: '项目工坊',
    back: '返回实践工坊',
    related: '同类实践任务',
    resourceTitle: '实践资料',
    intro: '这个页面用于支撑课程实验、案例复现和小项目开发，重点不是背概念，而是把人工智能导论里的知识落到一个可以运行、可以展示、可以复盘的实践任务里。',
    compareTitle: '实践应用的任务拆解',
    compare: [
      { label: '任务目标', value: '明确要解决的问题、输入数据和最终展示成果。' },
      { label: '过程证据', value: '保留实验步骤、参数变化、结果截图和问题记录。' },
      { label: '反思改进', value: '说明失败原因、优化思路和下一次实践计划。' }
    ],
    points: ['能把课程概念转化为实验步骤', '能记录并解释实践过程', '能根据结果提出改进方向', '能完成小组项目展示']
  },
  3: {
    title: '高阶创新能力',
    course: '创新孵化画布',
    back: '返回创新画布',
    related: '相关创新模块',
    resourceTitle: '创新支撑材料',
    intro: '这个页面服务于创新选题和竞赛方案构思，重点是从真实问题出发，结合人工智能技术形成有价值、有边界、可说明的智能方案。',
    compareTitle: '创新能力的形成路径',
    compare: [
      { label: '问题洞察', value: '发现值得用 AI 改进的学习、专业或社会场景。' },
      { label: '方案构思', value: '组织数据、模型、交互、评价和风险说明。' },
      { label: '价值表达', value: '讲清楚方案为什么有用、怎样落地、哪里需要谨慎。' }
    ],
    points: ['能提出清晰的问题假设', '能设计 AI 解决方案结构', '能结合前沿技术说明依据', '能完成创新方案路演']
  },
  4: {
    title: '算法建模能力',
    course: '算法建模工坊',
    back: '返回建模工坊',
    related: '同模块知识点',
    resourceTitle: '建模训练材料',
    intro: '这个页面围绕人工智能导论核心算法体系，覆盖智能搜索、知识推理、机器学习、群智能进化与神经网络五大板块，帮助学生从概念理解到算法实现建立完整建模思维。',
    compareTitle: '算法建模的核心维度',
    compare: [
      { label: '概念理解', value: '掌握算法原理、适用场景和关键参数，理解它在算法体系中的位置。' },
      { label: '算法实现', value: '通过代码或工具复现算法流程，观察参数对结果的影响。' },
      { label: '效果评价', value: '使用准确率、收敛性、鲁棒性等指标分析算法表现并提出改进。' }
    ],
    points: ['能说清算法原理与适用场景', '能完成算法实现与参数调试', '能解释运行结果与评价指标', '能结合案例提出优化思路']
  },
  5: {
    title: 'AI应用能力',
    course: 'AI工具工作台',
    back: '返回工具工作台',
    related: '相关工具流程',
    resourceTitle: '工具使用材料',
    intro: '这个页面用于训练学生合理使用 AI 工具辅助课程学习和项目制作，强调任务定义、工具选择、提示词设计、人工校验和结果应用。',
    compareTitle: 'AI 应用的工作流',
    compare: [
      { label: '输入任务', value: '先明确学习目标、输出要求和限制条件。' },
      { label: '工具协作', value: '选择合适工具，通过提示词引导生成初稿或方案。' },
      { label: '人工校验', value: '检查事实、逻辑、引用和适用边界后再使用。' }
    ],
    points: ['能设计有效提示词', '能为不同任务匹配 AI 工具', '能校验 AI 输出质量', '能把 AI 融入学习流程']
  },
  6: {
    title: 'AI安全与伦理',
    course: '风险审查台',
    back: '返回风险审查台',
    related: '相关风险议题',
    resourceTitle: '伦理案例材料',
    intro: '这个页面用于训练学生在使用 AI 时识别风险、判断边界和承担责任，关注隐私、偏见、版权、学术诚信与社会影响。',
    compareTitle: '安全伦理的判断框架',
    compare: [
      { label: '风险识别', value: '判断是否涉及个人信息、偏见、误导、版权或不当使用。' },
      { label: '边界判断', value: '区分 AI 辅助、个人原创、引用标注和禁止行为。' },
      { label: '责任表达', value: '说明选择某种 AI 使用方式的理由和可能后果。' }
    ],
    points: ['能识别 AI 使用风险', '能说明隐私和版权边界', '能判断算法偏见问题', '能遵守课程学术诚信要求']
  }
}

const KEY_MODULE = {
  'structured-data': 'data',
  'unstructured-data': 'data',
  'semi-structured-data': 'data',
  'data-source': 'data',
  'data-labeling': 'data',
  'data-cleaning': 'data',
  'feature-engineering': 'data',
  'machine-learning': 'model',
  'deep-learning': 'model',
  'generative-ai': 'model',
  'overfitting': 'model',
  metrics: 'model',
  gpu: 'compute',
  tpu: 'compute',
  'cloud-computing': 'compute',
  'edge-computing': 'compute',
  compression: 'compute',
  parallel: 'compute',
  'modeling-abstraction': 'literacy',
  'modeling-feature': 'literacy',
  'modeling-algorithm': 'literacy',
  'modeling-evaluation': 'literacy',
  'practice-case-analysis': 'practice',
  'practice-experiment': 'practice',
  'practice-project': 'practice',
  'practice-debug': 'practice',
  'innovation-question': 'innovation',
  'innovation-design': 'innovation',
  'innovation-research': 'innovation',
  'innovation-pitch': 'innovation',
  'literacy-information': 'literacy',
  'literacy-teamwork': 'literacy',
  'literacy-critical': 'literacy',
  'literacy-communication': 'literacy',
  'application-prompt': 'application',
  'application-tool': 'application',
  'application-evaluation': 'application',
  'application-workflow': 'application',
  'safety-privacy': 'safety',
  'safety-bias': 'safety',
  'safety-copyright': 'safety',
  'safety-integrity': 'safety',
  // 算法建模能力 - 13 个新知识点到 5 大模块的映射
  uninformed: 'search',
  heuristic: 'search',
  game: 'search',
  logic: 'reasoning',
  probabilistic: 'reasoning',
  supervised: 'ml',
  unsupervised: 'ml',
  'rl-basic': 'ml',
  evolutionary: 'swarm',
  'swarm-opt': 'swarm',
  ann: 'dl',
  cnn: 'dl',
  'rnn-attention': 'dl'
}

export default {
  name: 'AbilityKnowledgeDetail',
  components: { AlgorithmVisualizer },
  data() {
    return {
      learned: false,
      aiDialogVisible: false,
      submitDialogVisible: false,
      aiQuestion: '',
      aiAnswer: '',
      activeTab: 'explain',
      submissionForm: {
        title: '',
        url: '',
        desc: ''
      }
    }
  },
  computed: {
    categoryId() {
      return Number(this.$route.params.id || 1)
    },
    abilityMeta() {
      return ABILITY_META[this.categoryId] || ABILITY_META[1]
    },
    backLabel() {
      return this.abilityMeta.back
    },
    relatedTitle() {
      return this.abilityMeta.related
    },
    isProfessionalDetail() {
      return this.categoryId === 1
    },
    // 算法建模能力下的 5 大新模块（search/reasoning/ml/swarm/dl）
    isAlgorithmDetail() {
      return this.categoryId === 4 && ['search', 'reasoning', 'ml', 'swarm', 'dl'].includes(this.moduleKey)
    },
    // 算法建模能力：当前知识点的复杂度、可视化配置、代码
    algorithmDetail() {
      return ALGORITHM_DETAIL[this.nodeKey] || null
    },
    nodeKey() {
      return this.$route.params.key
    },
    moduleKey() {
      return KEY_MODULE[this.nodeKey] || 'model'
    },
    moduleName() {
      return MODULES[this.moduleKey].name
    },
    current() {
      const fallback = ['机器学习', '理解人工智能核心知识点。']
      const [title, desc] = NODE_DATA[this.nodeKey] || fallback
      const typeMap = {
        data: '技术文档',
        model: '技术文档',
        compute: '实践资源',
        practice: '实践任务',
        innovation: '创新训练',
        literacy: '建模任务',
        application: '工具实践',
        safety: '伦理案例',
        search: '算法讲义',
        reasoning: '算法讲义',
        ml: '算法讲义',
        swarm: '算法讲义',
        dl: '算法讲义'
      }
      const levelMap = {
        data: '入门',
        model: '基础',
        compute: '基础',
        practice: '进阶',
        innovation: '进阶',
        literacy: '基础',
        application: '基础',
        safety: '基础',
        search: '进阶',
        reasoning: '进阶',
        ml: '入门',
        swarm: '进阶',
        dl: '高级'
      }
      const minuteMap = {
        data: 30,
        model: 30,
        compute: 25,
        practice: 35,
        innovation: 35,
        literacy: 25,
        application: 30,
        safety: 25,
        search: 35,
        reasoning: 40,
        ml: 40,
        swarm: 40,
        dl: 50
      }
      return {
        key: this.nodeKey,
        module: this.moduleKey,
        icon: MODULES[this.moduleKey].icon,
        title,
        subtitle: desc,
        type: typeMap[this.moduleKey] || '学习资源',
        level: levelMap[this.moduleKey] || '基础',
        minutes: minuteMap[this.moduleKey] || 30,
        question: this.isProfessionalDetail ? `什么是${title}` : `${title}学习要点`,
        intro: this.isProfessionalDetail
          ? `${title}是人工智能学习体系中的重要知识点。学习时要先理解概念边界，再结合课程案例、实验任务和真实应用场景，把抽象知识转化为可操作的方法。`
          : this.isAlgorithmDetail
            ? `${title}是人工智能导论核心算法体系中的一个重要知识点。${desc}建议先理解算法原理，再通过课程案例和实验任务完成代码实现与参数调试。`
            : `${this.abilityMeta.intro} 当前模块聚焦"${title}"：${desc}`,
        compareTitle: this.isProfessionalDetail ? `${title}的核心理解` : this.abilityMeta.compareTitle,
        compare: this.isProfessionalDetail
          ? [
              { label: '概念', value: desc },
              { label: '应用', value: '服务于模型训练、系统部署、智能应用或工程实践。' },
              { label: '学习方式', value: '建议结合 PPT、文档、案例和视频进行分层学习。' }
            ]
          : this.isAlgorithmDetail
            ? [
                { label: '算法原理', value: desc },
                { label: '适用场景', value: this.getAlgorithmScenario(this.moduleKey) },
                { label: '评价指标', value: this.getAlgorithmMetric(this.moduleKey) }
              ]
            : this.abilityMeta.compare,
        points: this.isProfessionalDetail
          ? [
              `掌握${title}的基本概念和典型应用场景`,
              '理解它在"数据 + 模型 + 算力"体系中的位置',
              '能结合课程案例说明它解决什么问题',
              '完成对应资料学习后进行能力测试巩固'
            ]
          : this.isAlgorithmDetail
            ? [
                `理解${title}的核心思想和算法流程`,
                `掌握${title}的典型应用场景和适用边界`,
                '能完成算法的代码实现与参数调试',
                '能使用合适指标评价算法效果并提出优化'
              ]
            : this.abilityMeta.points,
        resourceSectionTitle: this.abilityMeta.resourceTitle || '学习资源',
        resources: [
          { title: `${title} PPT`, desc: this.isProfessionalDetail ? '课程配套演示资料' : (this.isAlgorithmDetail ? '算法原理讲解与课堂演示' : '能力训练演示与课堂任务说明'), icon: 'el-icon-data-board', kind: 'ppt', url: '#/resources' },
          { title: `${title} DOCX`, desc: this.isProfessionalDetail ? '知识点讲义与阅读材料' : (this.isAlgorithmDetail ? '算法推导步骤与公式说明' : '能力训练记录表与评价说明'), icon: 'el-icon-document', kind: 'docx', url: '#/resources' },
          { title: `${title} 视频`, desc: this.isProfessionalDetail ? '推荐学习视频与案例讲解' : (this.isAlgorithmDetail ? '算法可视化演示与案例讲解' : '场景案例、操作演示或讨论引导'), icon: 'el-icon-video-play', kind: 'video', url: 'https://www.elementsofai.com/' }
        ]
      }
    },
    relatedNodes() {
      return Object.keys(KEY_MODULE)
        .filter(key => key !== this.nodeKey && KEY_MODULE[key] === this.moduleKey)
        .slice(0, 5)
        .map(key => ({
          key,
          title: NODE_DATA[key][0],
          icon: MODULES[KEY_MODULE[key]].icon
        }))
    }
  },
  watch: {
    nodeKey() {
      this.learned = localStorage.getItem(`ability_leaf_learned_${this.nodeKey}`) === '1'
      // 切换知识点时回到讲解 Tab
      this.activeTab = 'explain'
    }
  },
  mounted() {
    this.learned = localStorage.getItem(`ability_leaf_learned_${this.nodeKey}`) === '1'
  },
  methods: {
    // 算法建模能力：返回各模块的典型应用场景
    getAlgorithmScenario(moduleKey) {
      const map = {
        search: '路径规划、迷宫求解、博弈对弈、推荐系统中的搜索召回。',
        reasoning: '专家系统、医疗诊断、风险评估、自然语言理解中的不确定性建模。',
        ml: '分类预测（垃圾邮件、图像识别）、回归预测（房价、销量）、客户聚类与异常检测。',
        swarm: '组合优化（TSP、调度）、参数寻优、神经网络超参数搜索、工程优化问题。',
        dl: '图像分类与目标检测、语音识别、机器翻译、推荐系统、生成式 AI。'
      }
      return map[moduleKey] || '人工智能导论课程的典型应用场景。'
    },
    // 算法建模能力：返回各模块的典型评价指标
    getAlgorithmMetric(moduleKey) {
      const map = {
        search: '搜索 completeness、optimality、时间复杂度、空间复杂度、分支因子。',
        reasoning: '推理正确性、推理效率、不确定性度量的对数似然、推理可解释性。',
        ml: '准确率、精确率、召回率、F1、AUC、MSE、RMSE、轮廓系数。',
        swarm: '收敛速度、全局最优性、稳定性、种群多样性、迭代次数。',
        dl: 'Top-1/Top-5 准确率、BLEU、Perplexity、mAP、IoU、推理延迟。'
      }
      return map[moduleKey] || '算法效果评价指标。'
    },
    goBack() {
      this.$router.push(`/ability/${this.$route.params.id || 1}`)
    },
    goToNode(key) {
      this.$router.push(`/ability/${this.$route.params.id || 1}/knowledge/${key}`)
    },
    markLearned() {
      this.learned = true
      localStorage.setItem(`ability_leaf_learned_${this.nodeKey}`, '1')
      this.$message.success('已标记为已学')
    },
    openResource(resource) {
      if (resource.kind === 'video') {
        window.open(resource.url, '_blank', 'noopener,noreferrer')
        return
      }
      this.$router.push('/resources')
    },
    openAiDialog() {
      this.aiAnswer = `建议先看 ${this.current.title} 的概念，再对照课程 PPT 和案例理解它在实际系统中的作用，最后通过测试题检查是否真正掌握。`
      this.aiQuestion = ''
      this.aiDialogVisible = true
    },
    askAi() {
      if (!this.aiQuestion.trim()) {
        this.$message.warning('先输入一个问题')
        return
      }
      this.aiAnswer = `关于“${this.aiQuestion.trim()}”，可以从定义、应用场景、与其他知识点的关系三个角度理解。当前知识点是 ${this.current.title}，重点是：${this.current.points[0]}。`
      this.$message.success('AI助教已回复')
    },
    openSubmitDialog() {
      this.submissionForm = {
        title: `${this.current.title} 学习资料`,
        url: '',
        desc: ''
      }
      this.submitDialogVisible = true
    },
    submitResource() {
      if (!this.submissionForm.title.trim()) {
        this.$message.warning('请填写资源标题')
        return
      }
      this.submitDialogVisible = false
      this.$message.success('资源已提交，等待管理员审核')
    }
  }
}
</script>

<style scoped>
.ability-knowledge-page {
  min-height: calc(100vh - 60px);
  background: #eef3f8;
}

.detail-hero {
  padding: 16px 24px;
  background: linear-gradient(135deg, #ee0979 0%, #ff6a00 100%);
}

.detail-hero.data { background: linear-gradient(135deg, #1685d9 0%, #42a5f5 100%); }
.detail-hero.model { background: linear-gradient(135deg, #ee0979 0%, #ff6a00 100%); }
.detail-hero.compute { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
.detail-hero.practice { background: linear-gradient(135deg, #2563eb 0%, #16a34a 100%); }
.detail-hero.innovation { background: linear-gradient(135deg, #7c3aed 0%, #f97316 100%); }
.detail-hero.literacy { background: linear-gradient(135deg, #334155 0%, #38bdf8 100%); }
.detail-hero.application { background: linear-gradient(135deg, #0f766e 0%, #22c55e 100%); }
.detail-hero.safety { background: linear-gradient(135deg, #b91c1c 0%, #f59e0b 100%); }
/* 算法建模能力 - 5 大新模块配色（与顶部知识图谱保持一致） */
.detail-hero.search { background: linear-gradient(135deg, #1e3a5f 0%, #3b82f6 100%); }
.detail-hero.reasoning { background: linear-gradient(135deg, #5b21b6 0%, #8b5cf6 100%); }
.detail-hero.ml { background: linear-gradient(135deg, #065f46 0%, #10b981 100%); }
.detail-hero.swarm { background: linear-gradient(135deg, #92400e 0%, #f59e0b 100%); }
.detail-hero.dl { background: linear-gradient(135deg, #831843 0%, #ec4899 100%); }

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

/* 算法可视化 Tab：隐藏侧边栏，主内容占满全宽 */
.detail-wrap.visual-focus {
  grid-template-columns: 1fr;
  max-width: 1260px;
}

.detail-wrap.visual-focus .detail-side {
  display: none;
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

.type-pill.data { background: #1685d9; }
.type-pill.model { background: #ee6b00; }
.type-pill.compute { background: #14914a; }
.type-pill.practice { background: #2563eb; }
.type-pill.innovation { background: #7c3aed; }
.type-pill.literacy { background: #334155; }
.type-pill.application { background: #0f766e; }
.type-pill.safety { background: #b91c1c; }
/* 算法建模能力 - 5 大新模块胶囊配色 */
.type-pill.search { background: #3b82f6; }
.type-pill.reasoning { background: #8b5cf6; }
.type-pill.ml { background: #10b981; }
.type-pill.swarm { background: #f59e0b; }
.type-pill.dl { background: #ec4899; }

.title-card h1 {
  margin: 0 0 12px;
  color: #1f2d3d;
  font-size: 30px;
}

.title-card p {
  margin: 0;
  color: #6b7a8c;
}

/* ===== 算法详情：复杂度标签 + 应用场景 ===== */
.algo-meta-row {
  margin-top: 18px;
  padding-top: 18px;
  border-top: 1px solid #eef2f7;
}

.algo-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 14px;
}

.algo-tag {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 6px 12px;
  background: #f1f5f9;
  border-radius: 8px;
  font-size: 12px;
}

.algo-tag i {
  color: #64748b;
}

.algo-tag em {
  color: #64748b;
  font-style: normal;
}

.algo-tag b {
  color: #1e293b;
  font-weight: 600;
  font-family: 'Consolas', monospace;
}

.algo-scenarios {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
}

.scenarios-label {
  font-size: 12px;
  color: #64748b;
}

.scenario-chip {
  padding: 3px 10px;
  background: #ecfdf5;
  color: #047857;
  border-radius: 999px;
  font-size: 12px;
}

/* ===== Tab 切换 ===== */
.detail-tabs {
  display: flex;
  gap: 8px;
  padding: 0 20px;
  background: #fff;
  border-radius: 8px 8px 0 0;
  border-bottom: 1px solid #eef2f7;
}

.detail-tab {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 14px 20px;
  border: 0;
  background: transparent;
  color: #64748b;
  font-size: 14px;
  cursor: pointer;
  border-bottom: 2px solid transparent;
  transition: all 0.2s;
}

.detail-tab:hover {
  color: #3b82f6;
}

.detail-tab.active {
  color: #3b82f6;
  border-bottom-color: #3b82f6;
  font-weight: 600;
}

/* ===== 可视化卡片 ===== */
.visual-card {
  padding: 0;
  overflow: hidden;
}

.visual-placeholder {
  padding: 60px 20px;
  text-align: center;
  color: #94a3b8;
}

.visual-placeholder i {
  font-size: 48px;
  margin-bottom: 12px;
}

.visual-placeholder p {
  margin: 0;
  font-size: 14px;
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

.related-item:hover {
  color: #409eff;
  background: #ecf5ff;
}

.ai-dialog {
  display: grid;
  gap: 16px;
}

.ai-question {
  display: flex;
  gap: 12px;
  padding: 16px;
  border-radius: 8px;
  background: #f5f9ff;
  color: #334155;
  line-height: 1.7;
}

.ai-question > i {
  color: #409eff;
  font-size: 22px;
}

.ai-question strong,
.ai-question p {
  display: block;
  margin: 0;
}

.ai-question p {
  margin-top: 6px;
  color: #64748b;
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


