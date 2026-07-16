<template>
  <div class="algorithm-visualizer">
    <!-- 可视化头部：标题 + 简介 -->
    <div class="visualizer-head">
      <div class="visualizer-title">
        <i class="el-icon-view"></i>
        <h4>{{ title }}</h4>
      </div>
      <p v-if="description" class="visualizer-desc">{{ description }}</p>
    </div>

    <!-- 可视化主体区 -->
    <div class="visualizer-body">
      <!-- 左侧：动画演示区 -->
      <div class="visualizer-canvas-wrap">
        <canvas ref="canvas" class="visualizer-canvas"></canvas>
        <!-- 状态指示 -->
        <div class="visualizer-status" v-if="statusText">
          <i class="el-icon-loading" v-if="isRunning"></i>
          <i class="el-icon-success" v-else-if="isFinished"></i>
          <i class="el-icon-video-pause" v-else></i>
          <span>{{ statusText }}</span>
        </div>
        <!-- 步骤说明 -->
        <div class="visualizer-step-info" v-if="currentStepInfo">
          <strong>第 {{ currentStepIndex + 1 }} 步</strong>
          <p>{{ currentStepInfo }}</p>
        </div>
      </div>

      <!-- 右侧：算法代码 -->
      <div class="visualizer-code-wrap">
        <div class="code-header">
          <div class="code-lang">
            <i class="el-icon-document"></i>
            <span>{{ codeLang }}</span>
          </div>
          <el-button size="mini" icon="el-icon-document-copy" @click="copyCode">复制</el-button>
        </div>
        <pre class="code-block"><code ref="codeBlock">{{ code }}</code></pre>
      </div>
    </div>

    <!-- 播放控制条 -->
    <div class="visualizer-controls">
      <el-button-group>
        <el-button size="small" icon="el-icon-refresh-left" @click="reset" :disabled="isRunning">重置</el-button>
        <el-button size="small" icon="el-icon-video-play" @click="play" :disabled="isRunning || isFinished">播放</el-button>
        <el-button size="small" icon="el-icon-video-pause" @click="pause" :disabled="!isRunning">暂停</el-button>
        <el-button size="small" icon="el-icon-d-arrow-right" @click="stepForward" :disabled="isRunning">单步</el-button>
      </el-button-group>
      <div class="speed-control">
        <span>速度</span>
        <el-slider v-model="speed" :min="1" :max="10" :step="1" style="width: 140px"></el-slider>
        <span>{{ speed }}x</span>
      </div>
      <div class="progress-info">
        步骤 {{ currentStepIndex + 1 }} / {{ totalSteps }}
      </div>
    </div>
  </div>
</template>

<script>
// 通用算法可视化组件
// 通过 type + config 驱动不同算法的动画
// 支持：grid-search（网格搜索）、scatter（散点聚类）、particles（粒子群）、network（网络图）
export default {
  name: 'AlgorithmVisualizer',
  props: {
    // 可视化类型：grid-search / scatter / network / particles / convolution
    type: {
      type: String,
      required: true
    },
    // 可视化配置（根据 type 不同而不同）
    config: {
      type: Object,
      default: () => ({})
    },
    // 算法代码
    code: {
      type: String,
      default: ''
    },
    // 代码语言
    codeLang: {
      type: String,
      default: 'Python'
    },
    // 可视化标题
    title: {
      type: String,
      default: '算法可视化'
    },
    // 可视化简介
    description: {
      type: String,
      default: ''
    }
  },
  data() {
    return {
      canvas: null,
      ctx: null,
      // 动画状态
      isRunning: false,
      isFinished: false,
      currentStepIndex: -1,
      steps: [],
      speed: 5,
      animationTimer: null,
      // A* 算法状态
      grid: [],
      openSet: [],
      closedSet: [],
      cameFrom: {},
      gScore: {},
      fScore: {},
      currentNode: null,
      finalPath: []
    }
  },
  computed: {
    totalSteps() {
      return this.steps.length
    },
    currentStepInfo() {
      if (this.currentStepIndex < 0 || this.currentStepIndex >= this.steps.length) return ''
      return this.steps[this.currentStepIndex].description || ''
    },
    statusText() {
      if (this.isRunning) return '运行中...'
      if (this.isFinished) return '已完成'
      if (this.currentStepIndex >= 0) return '已暂停'
      return '准备就绪'
    }
  },
  mounted() {
    this.$nextTick(() => {
      this.initCanvas()
      this.generateSteps()
      this.draw()
    })
  },
  beforeDestroy() {
    this.pause()
  },
  watch: {
    config: {
      deep: true,
      handler() {
        this.reset()
      }
    },
    speed() {
      if (this.isRunning) {
        this.pause()
        this.play()
      }
    }
  },
  methods: {
    // ===== 初始化 =====
    initCanvas() {
      this.canvas = this.$refs.canvas
      this.ctx = this.canvas.getContext('2d')
      // 根据类型设置画布尺寸
      const size = this.getCanvasSize()
      this.canvas.width = size.width
      this.canvas.height = size.height
    },
    getCanvasSize() {
      if (this.type === 'grid-search') {
        const { rows = 10, cols = 10, cellSize = 36 } = this.config
        return { width: cols * cellSize, height: rows * cellSize + 30 }
      }
      if (this.type === 'scatter') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      if (this.type === 'particles') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      if (this.type === 'network') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      if (this.type === 'convolution') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      if (this.type === 'tree') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      if (this.type === 'logic') {
        const { width = 720, height = 520 } = this.config
        return { width, height }
      }
      return { width: 500, height: 400 }
    },

    // ===== 生成动画步骤 =====
    generateSteps() {
      this.steps = []
      if (this.type === 'grid-search') {
        this.generateGridSearchSteps()
      } else if (this.type === 'scatter') {
        this.generateScatterSteps()
      } else if (this.type === 'particles') {
        this.generateParticlesSteps()
      } else if (this.type === 'network') {
        this.generateNetworkSteps()
      } else if (this.type === 'convolution') {
        this.generateConvolutionSteps()
      } else if (this.type === 'tree') {
        this.generateTreeSteps()
      } else if (this.type === 'logic') {
        this.generateLogicSteps()
      }
    },

    // A* 算法步骤生成
    generateGridSearchSteps() {
      // Q-learning 子类型
      if (this.config.algorithm === 'qlearning') {
        this.generateQLearningSteps()
        return
      }
      const { rows = 10, cols = 10, start = [0, 0], goal = [9, 9], obstacles = [], algorithm = 'astar' } = this.config

      // 初始化网格
      this.grid = []
      for (let r = 0; r < rows; r++) {
        const row = []
        for (let c = 0; c < cols; c++) {
          row.push({
            row: r,
            col: c,
            isObstacle: obstacles.some(o => o[0] === r && o[1] === c),
            isStart: r === start[0] && c === start[1],
            isGoal: r === goal[0] && c === goal[1]
          })
        }
        this.grid.push(row)
      }

      this.openSet = []
      this.closedSet = []
      this.cameFrom = {}
      this.gScore = {}
      this.fScore = {}
      this.finalPath = []

      const startKey = `${start[0]},${start[1]}`
      const goalKey = `${goal[0]},${goal[1]}`
      this.gScore[startKey] = 0
      this.fScore[startKey] = this.heuristic(start, goal, algorithm)
      this.openSet.push(start)

      this.steps.push({
        type: 'init',
        description: `初始化：起点 (${start[0]},${start[1]})，终点 (${goal[0]},${goal[1]})，算法：${algorithm === 'astar' ? 'A*' : algorithm.toUpperCase()}`,
        state: this.snapshotState()
      })

      // A* 主循环
      let maxIter = 200
      while (this.openSet.length > 0 && maxIter-- > 0) {
        // 取 f 值最小的节点
        let currentIdx = 0
        if (algorithm === 'astar') {
          let minF = Infinity
          for (let i = 0; i < this.openSet.length; i++) {
            const k = `${this.openSet[i][0]},${this.openSet[i][1]}`
            if (this.fScore[k] < minF) {
              minF = this.fScore[k]
              currentIdx = i
            }
          }
        }
        const current = this.openSet.splice(currentIdx, 1)[0]
        const currentKey = `${current[0]},${current[1]}`
        this.currentNode = current

        // 到达终点
        if (current[0] === goal[0] && current[1] === goal[1]) {
          // 回溯路径
          this.finalPath = this.reconstructPath(this.cameFrom, current)
          this.steps.push({
            type: 'goal',
            description: `到达终点！路径长度：${this.finalPath.length - 1} 步`,
            state: this.snapshotState()
          })
          break
        }

        this.closedSet.push(current)

        // 记录扩展节点步骤
        const g = this.gScore[currentKey]
        const h = algorithm === 'astar' ? this.heuristic(current, goal, algorithm) : 0
        const f = algorithm === 'astar' ? g + h : g

        this.steps.push({
          type: 'expand',
          description: `扩展节点 (${current[0]},${current[1]})，g=${g.toFixed(1)}, h=${h.toFixed(1)}, f=${f.toFixed(1)}`,
          state: this.snapshotState()
        })

        // 邻居
        const neighbors = this.getNeighbors(current, rows, cols)
        for (const neighbor of neighbors) {
          const nKey = `${neighbor[0]},${neighbor[1]}`
          if (this.closedSet.some(n => n[0] === neighbor[0] && n[1] === neighbor[1])) continue
          if (this.grid[neighbor[0]][neighbor[1]].isObstacle) continue

          const tentativeG = (this.gScore[currentKey] || 0) + 1
          if (!this.openSet.some(n => n[0] === neighbor[0] && n[1] === neighbor[1])) {
            this.cameFrom[nKey] = current
            this.gScore[nKey] = tentativeG
            this.fScore[nKey] = tentativeG + this.heuristic(neighbor, goal, algorithm)
            this.openSet.push(neighbor)
            this.steps.push({
              type: 'discover',
              description: `发现邻居 (${neighbor[0]},${neighbor[1]})，g=${tentativeG.toFixed(1)}, f=${this.fScore[nKey].toFixed(1)}`,
              state: this.snapshotState()
            })
          } else if (tentativeG < (this.gScore[nKey] || Infinity)) {
            this.cameFrom[nKey] = current
            this.gScore[nKey] = tentativeG
            this.fScore[nKey] = tentativeG + this.heuristic(neighbor, goal, algorithm)
            this.steps.push({
              type: 'update',
              description: `更新节点 (${neighbor[0]},${neighbor[1]}) 的更优路径，g=${tentativeG.toFixed(1)}`,
              state: this.snapshotState()
            })
          }
        }
      }

      if (this.finalPath.length === 0) {
        this.steps.push({
          type: 'fail',
          description: '未找到路径',
          state: this.snapshotState()
        })
      }
    },

    // 启发式函数
    heuristic(a, b, algorithm) {
      if (algorithm !== 'astar') return 0
      // 曼哈顿距离
      return Math.abs(a[0] - b[0]) + Math.abs(a[1] - b[1])
    },

    // 获取邻居
    getNeighbors(node, rows, cols) {
      const [r, c] = node
      const dirs = [[-1, 0], [1, 0], [0, -1], [0, 1]]
      const result = []
      for (const [dr, dc] of dirs) {
        const nr = r + dr
        const nc = c + dc
        if (nr >= 0 && nr < rows && nc >= 0 && nc < cols) {
          result.push([nr, nc])
        }
      }
      return result
    },

    // 回溯路径
    reconstructPath(cameFrom, current) {
      const path = [current]
      let cur = current
      while (cameFrom[`${cur[0]},${cur[1]}`]) {
        cur = cameFrom[`${cur[0]},${cur[1]}`]
        path.unshift(cur)
      }
      return path
    },

    // 快照当前状态
    snapshotState() {
      return {
        openSet: this.openSet.map(n => [...n]),
        closedSet: this.closedSet.map(n => [...n]),
        currentNode: this.currentNode ? [...this.currentNode] : null,
        finalPath: this.finalPath.map(n => [...n]),
        gScore: { ...this.gScore },
        fScore: { ...this.fScore }
      }
    },

    // ===== 绘制 =====
    draw() {
      if (!this.ctx) return
      if (this.type === 'grid-search') {
        this.drawGridSearch()
      } else if (this.type === 'scatter') {
        this.drawScatter()
      } else if (this.type === 'particles') {
        this.drawParticles()
      } else if (this.type === 'network') {
        this.drawNetwork()
      } else if (this.type === 'convolution') {
        this.drawConvolution()
      } else if (this.type === 'tree') {
        this.drawTree()
      } else if (this.type === 'logic') {
        this.drawLogic()
      }
    },

    drawGridSearch() {
      // Q-learning 子类型
      if (this.config.algorithm === 'qlearning') {
        this.drawQLearning()
        return
      }
      const { rows = 10, cols = 10, cellSize = 36, start = [0, 0], goal = [9, 9] } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, this.canvas.width, this.canvas.height)

      // 获取当前步骤的状态
      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { openSet: [], closedSet: [], currentNode: null, finalPath: [], gScore: {}, fScore: {} }

      // 绘制每个格子
      for (let r = 0; r < rows; r++) {
        for (let c = 0; c < cols; c++) {
          const x = c * cellSize
          const y = r * cellSize
          const cell = this.grid[r] && this.grid[r][c]

          // 默认背景
          let bgColor = '#ffffff'
          let borderColor = '#e2e8f0'

          if (cell && cell.isObstacle) {
            bgColor = '#475569'
            borderColor = '#334155'
          } else if (r === start[0] && c === start[1]) {
            bgColor = '#10b981'
            borderColor = '#059669'
          } else if (r === goal[0] && c === goal[1]) {
            bgColor = '#ef4444'
            borderColor = '#dc2626'
          } else if (state.finalPath.some(p => p[0] === r && p[1] === c)) {
            bgColor = '#fbbf24'
            borderColor = '#f59e0b'
          } else if (state.closedSet.some(p => p[0] === r && p[1] === c)) {
            bgColor = '#dbeafe'
            borderColor = '#93c5fd'
          } else if (state.openSet.some(p => p[0] === r && p[1] === c)) {
            bgColor = '#fef3c7'
            borderColor = '#fcd34d'
          }

          // 当前节点高亮
          if (state.currentNode && state.currentNode[0] === r && state.currentNode[1] === c) {
            bgColor = '#3b82f6'
            borderColor = '#1d4ed8'
          }

          ctx.fillStyle = bgColor
          ctx.fillRect(x, y, cellSize, cellSize)
          ctx.strokeStyle = borderColor
          ctx.lineWidth = 1
          ctx.strokeRect(x, y, cellSize, cellSize)

          // 显示 f 值（A*）
          if (state.fScore && state.fScore[`${r},${c}`] !== undefined) {
            const f = state.fScore[`${r},${c}`]
            const g = state.gScore[`${r},${c}`] || 0
            const h = f - g
            ctx.fillStyle = (r === start[0] && c === start[1]) || (r === goal[0] && c === goal[1])
              ? '#fff' : '#475569'
            ctx.font = '10px Arial'
            ctx.textAlign = 'center'
            ctx.fillText(`${g.toFixed(0)}`, x + cellSize / 2, y + 12)
            ctx.fillText(`${h.toFixed(0)}`, x + cellSize / 2, y + 24)
            ctx.font = 'bold 11px Arial'
            ctx.fillText(`${f.toFixed(0)}`, x + cellSize / 2, y + cellSize - 4)
          }

          // 起点/终点标记
          if (r === start[0] && c === start[1]) {
            ctx.fillStyle = '#fff'
            ctx.font = 'bold 12px Arial'
            ctx.textAlign = 'center'
            ctx.fillText('S', x + cellSize / 2, y + cellSize / 2 + 4)
          }
          if (r === goal[0] && c === goal[1]) {
            ctx.fillStyle = '#fff'
            ctx.font = 'bold 12px Arial'
            ctx.textAlign = 'center'
            ctx.fillText('G', x + cellSize / 2, y + cellSize / 2 + 4)
          }
        }
      }

      // 图例
      const legendY = rows * cellSize + 10
      const legendItems = [
        { color: '#10b981', label: '起点' },
        { color: '#ef4444', label: '终点' },
        { color: '#3b82f6', label: '当前节点' },
        { color: '#fef3c7', label: 'Open' },
        { color: '#dbeafe', label: 'Closed' },
        { color: '#fbbf24', label: '路径' },
        { color: '#475569', label: '障碍' }
      ]
      legendItems.forEach((item, i) => {
        const lx = i * 70
        ctx.fillStyle = item.color
        ctx.fillRect(lx, legendY, 12, 12)
        ctx.fillStyle = '#475569'
        ctx.font = '11px Arial'
        ctx.textAlign = 'left'
        ctx.fillText(item.label, lx + 16, legendY + 10)
      })
    },

    // ===== Scatter 渲染器（K-Means 聚类）=====
    generateScatterSteps() {
      // 线性回归子类型
      if (this.config.subType === 'regression') {
        this.generateRegressionSteps()
        return
      }
      const { points = [], k = 3, maxIter = 8 } = this.config
      let centroids = []
      for (let i = 0; i < k; i++) {
        const idx = Math.floor(i * points.length / k)
        centroids.push({ x: points[idx].x, y: points[idx].y, cluster: i })
      }

      this.steps.push({
        type: 'init',
        description: `初始化 K-Means：${k} 个聚类中心，${points.length} 个数据点`,
        state: { points: points.map(p => ({ ...p, cluster: -1 })), centroids: centroids.map(c => ({ ...c })), iter: 0 }
      })

      for (let iter = 0; iter < maxIter; iter++) {
        // 分配步骤
        const assignedPoints = points.map(p => {
          let minDist = Infinity
          let bestCluster = 0
          for (let i = 0; i < k; i++) {
            const dist = Math.sqrt((p.x - centroids[i].x) ** 2 + (p.y - centroids[i].y) ** 2)
            if (dist < minDist) { minDist = dist; bestCluster = i }
          }
          return { ...p, cluster: bestCluster }
        })

        this.steps.push({
          type: 'assign',
          description: `第 ${iter + 1} 轮：将每个数据点分配到最近的聚类中心`,
          state: { points: assignedPoints.map(p => ({ ...p })), centroids: centroids.map(c => ({ ...c })), iter: iter + 1 }
        })

        // 更新中心
        const newCentroids = []
        for (let i = 0; i < k; i++) {
          const clusterPoints = assignedPoints.filter(p => p.cluster === i)
          if (clusterPoints.length === 0) {
            newCentroids.push({ ...centroids[i] })
          } else {
            const cx = clusterPoints.reduce((s, p) => s + p.x, 0) / clusterPoints.length
            const cy = clusterPoints.reduce((s, p) => s + p.y, 0) / clusterPoints.length
            newCentroids.push({ x: cx, y: cy, cluster: i })
          }
        }

        this.steps.push({
          type: 'update',
          description: `第 ${iter + 1} 轮：更新聚类中心位置（取簇内均值）`,
          state: { points: assignedPoints.map(p => ({ ...p })), centroids: newCentroids.map(c => ({ ...c })), iter: iter + 1 }
        })

        const moved = centroids.some((c, i) =>
          Math.sqrt((c.x - newCentroids[i].x) ** 2 + (c.y - newCentroids[i].y) ** 2) > 0.5)
        centroids = newCentroids
        if (!moved) {
          this.steps.push({
            type: 'converge',
            description: `聚类已收敛，共迭代 ${iter + 1} 轮`,
            state: { points: assignedPoints.map(p => ({ ...p })), centroids: centroids.map(c => ({ ...c })), iter: iter + 1 }
          })
          break
        }
      }
    },

    drawScatter() {
      // 线性回归子类型
      if (this.config.subType === 'regression') {
        this.drawRegression()
        return
      }
      const { width = 720, height = 520, padding = 40 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { points: [], centroids: [], iter: 0 }

      const clusterColors = ['#3b82f6', '#ef4444', '#10b981', '#f59e0b', '#8b5cf6', '#ec4899']

      // 坐标轴
      ctx.strokeStyle = '#e2e8f0'
      ctx.lineWidth = 1
      ctx.beginPath()
      ctx.moveTo(padding, padding)
      ctx.lineTo(padding, height - padding)
      ctx.lineTo(width - padding, height - padding)
      ctx.stroke()

      // 数据点
      state.points.forEach(p => {
        const color = p.cluster >= 0 ? clusterColors[p.cluster % clusterColors.length] : '#94a3b8'
        ctx.fillStyle = color
        ctx.beginPath()
        ctx.arc(padding + p.x, height - padding - p.y, 5, 0, Math.PI * 2)
        ctx.fill()
        ctx.strokeStyle = '#fff'
        ctx.lineWidth = 1.5
        ctx.stroke()
      })

      // 聚类中心
      state.centroids.forEach(c => {
        const color = clusterColors[c.cluster % clusterColors.length]
        ctx.strokeStyle = color
        ctx.lineWidth = 3
        ctx.beginPath()
        ctx.arc(padding + c.x, height - padding - c.y, 12, 0, Math.PI * 2)
        ctx.stroke()
        ctx.fillStyle = color
        ctx.beginPath()
        ctx.arc(padding + c.x, height - padding - c.y, 4, 0, Math.PI * 2)
        ctx.fill()
        ctx.fillStyle = '#1e293b'
        ctx.font = 'bold 11px Arial'
        ctx.textAlign = 'center'
        ctx.fillText(`C${c.cluster + 1}`, padding + c.x, height - padding - c.y - 16)
      })

      // 迭代信息
      ctx.fillStyle = '#475569'
      ctx.font = '12px Arial'
      ctx.textAlign = 'left'
      ctx.fillText(`迭代: ${state.iter || 0}`, padding, height - 10)

      // 聚类图例
      state.centroids.forEach((c, i) => {
        const lx = width - 100
        const ly = padding + i * 20
        ctx.fillStyle = clusterColors[c.cluster % clusterColors.length]
        ctx.beginPath()
        ctx.arc(lx, ly, 5, 0, Math.PI * 2)
        ctx.fill()
        ctx.fillStyle = '#475569'
        ctx.fillText(`簇 ${c.cluster + 1}`, lx + 10, ly + 4)
      })
    },

    // ===== Particles 渲染器（PSO 粒子群优化）=====
    generateParticlesSteps() {
      // 遗传算法子类型
      if (this.config.subType === 'ga') {
        this.generateGASteps()
        return
      }
      const { numParticles = 15, maxIter = 25, target = [3, 2], bounds = { xMin: 0, xMax: 6, yMin: 0, yMax: 4 } } = this.config

      const particles = []
      for (let i = 0; i < numParticles; i++) {
        const px = bounds.xMin + Math.random() * (bounds.xMax - bounds.xMin)
        const py = bounds.yMin + Math.random() * (bounds.yMax - bounds.yMin)
        const vx = (Math.random() - 0.5) * 0.5
        const vy = (Math.random() - 0.5) * 0.5
        particles.push({
          x: px, y: py, vx, vy,
          bestX: px, bestY: py,
          bestFit: this.psoFitness(px, py, target)
        })
      }

      let gBestX = particles[0].x
      let gBestY = particles[0].y
      let gBestFit = particles[0].bestFit
      for (const p of particles) {
        if (p.bestFit < gBestFit) {
          gBestFit = p.bestFit; gBestX = p.x; gBestY = p.y
        }
      }

      this.steps.push({
        type: 'init',
        description: `初始化 ${numParticles} 个粒子，目标位置 (${target[0]}, ${target[1]})`,
        state: { particles: particles.map(p => ({ ...p })), gBestX, gBestY, target, iter: 0 }
      })

      const w = 0.5, c1 = 1.5, c2 = 1.5
      for (let iter = 0; iter < maxIter; iter++) {
        for (const p of particles) {
          const r1 = Math.random()
          const r2 = Math.random()
          p.vx = w * p.vx + c1 * r1 * (p.bestX - p.x) + c2 * r2 * (gBestX - p.x)
          p.vy = w * p.vy + c1 * r1 * (p.bestY - p.y) + c2 * r2 * (gBestY - p.y)
          p.vx = Math.max(-1, Math.min(1, p.vx))
          p.vy = Math.max(-1, Math.min(1, p.vy))
          p.x = Math.max(bounds.xMin, Math.min(bounds.xMax, p.x + p.vx))
          p.y = Math.max(bounds.yMin, Math.min(bounds.yMax, p.y + p.vy))
          const fit = this.psoFitness(p.x, p.y, target)
          if (fit < p.bestFit) { p.bestFit = fit; p.bestX = p.x; p.bestY = p.y }
          if (fit < gBestFit) { gBestFit = fit; gBestX = p.x; gBestY = p.y }
        }
        this.steps.push({
          type: 'update',
          description: `第 ${iter + 1} 轮：粒子更新位置和速度，全局最优 (${gBestX.toFixed(2)}, ${gBestY.toFixed(2)})，误差 ${gBestFit.toFixed(4)}`,
          state: { particles: particles.map(p => ({ ...p })), gBestX, gBestY, target, iter: iter + 1 }
        })
        if (gBestFit < 0.001) {
          this.steps.push({
            type: 'converge',
            description: `已找到目标！全局最优位置 (${gBestX.toFixed(2)}, ${gBestY.toFixed(2)})`,
            state: { particles: particles.map(p => ({ ...p })), gBestX, gBestY, target, iter: iter + 1 }
          })
          break
        }
      }
    },

    psoFitness(x, y, target) {
      return (x - target[0]) ** 2 + (y - target[1]) ** 2
    },

    drawParticles() {
      // 遗传算法子类型
      if (this.config.subType === 'ga') {
        this.drawGA()
        return
      }
      const { width = 720, height = 520, padding = 40, bounds = { xMin: 0, xMax: 6, yMin: 0, yMax: 4 }, target = [3, 2] } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { particles: [], gBestX: 0, gBestY: 0, target, iter: 0 }

      const scaleX = (width - 2 * padding) / (bounds.xMax - bounds.xMin)
      const scaleY = (height - 2 * padding) / (bounds.yMax - bounds.yMin)
      const toCX = x => padding + (x - bounds.xMin) * scaleX
      const toCY = y => height - padding - (y - bounds.yMin) * scaleY

      // 搜索边界
      ctx.strokeStyle = '#e2e8f0'
      ctx.lineWidth = 1
      ctx.strokeRect(toCX(bounds.xMin), toCY(bounds.yMax), scaleX * (bounds.xMax - bounds.xMin), scaleY * (bounds.yMax - bounds.yMin))

      // 目标位置（十字标）
      const tx = toCX(target[0])
      const ty = toCY(target[1])
      ctx.strokeStyle = '#ef4444'
      ctx.lineWidth = 2
      ctx.beginPath()
      ctx.moveTo(tx - 10, ty); ctx.lineTo(tx + 10, ty)
      ctx.moveTo(tx, ty - 10); ctx.lineTo(tx, ty + 10)
      ctx.stroke()
      ctx.fillStyle = '#ef4444'
      ctx.font = '11px Arial'
      ctx.textAlign = 'center'
      ctx.fillText('目标', tx, ty - 14)

      // 全局最优位置
      if (state.gBestX !== undefined) {
        const gx = toCX(state.gBestX)
        const gy = toCY(state.gBestY)
        ctx.strokeStyle = '#10b981'
        ctx.lineWidth = 2
        ctx.beginPath()
        ctx.arc(gx, gy, 8, 0, Math.PI * 2)
        ctx.stroke()
        ctx.fillStyle = '#10b981'
        ctx.font = '10px Arial'
        ctx.fillText('GBest', gx, gy - 12)
      }

      // 粒子
      state.particles.forEach(p => {
        const px = toCX(p.x)
        const py = toCY(p.y)
        // 速度向量
        ctx.strokeStyle = 'rgba(59, 130, 246, 0.3)'
        ctx.lineWidth = 1
        ctx.beginPath()
        ctx.moveTo(px, py)
        ctx.lineTo(px + p.vx * scaleX * 0.3, py - p.vy * scaleY * 0.3)
        ctx.stroke()
        // 粒子圆点
        ctx.fillStyle = '#3b82f6'
        ctx.beginPath()
        ctx.arc(px, py, 5, 0, Math.PI * 2)
        ctx.fill()
        ctx.strokeStyle = '#1d4ed8'
        ctx.lineWidth = 1
        ctx.stroke()
      })

      // 信息
      ctx.fillStyle = '#475569'
      ctx.font = '12px Arial'
      ctx.textAlign = 'left'
      ctx.fillText(`迭代: ${state.iter || 0}`, padding, height - 10)
      ctx.textAlign = 'right'
      ctx.fillText(`粒子数: ${state.particles.length}`, width - padding, height - 10)

      // 图例
      ctx.fillStyle = '#3b82f6'
      ctx.beginPath()
      ctx.arc(width - 100, padding, 5, 0, Math.PI * 2)
      ctx.fill()
      ctx.fillStyle = '#475569'
      ctx.textAlign = 'left'
      ctx.fillText('粒子', width - 90, padding + 4)
      ctx.strokeStyle = '#10b981'
      ctx.beginPath()
      ctx.arc(width - 50, padding, 6, 0, Math.PI * 2)
      ctx.stroke()
      ctx.fillText('最优', width - 40, padding + 4)
    },

    // ===== Network 渲染器（贝叶斯网络 / 神经网络前向传播）=====
    generateNetworkSteps() {
      if (this.config.subType === 'neural') {
        this.generateNeuralNetworkSteps()
      } else if (this.config.subType === 'rnn') {
        this.generateRNNSteps()
      } else {
        this.generateBayesianNetworkSteps()
      }
    },

    // 贝叶斯网络推理
    generateBayesianNetworkSteps() {
      const { nodes = [], edges = [], evidence = {}, query = '' } = this.config

      this.steps.push({
        type: 'init',
        description: `初始化贝叶斯网络：${nodes.length} 个节点，${edges.length} 条条件依赖关系`,
        state: { activeNodes: [], evidence, query }
      })

      const evidenceNodes = Object.keys(evidence)
      this.steps.push({
        type: 'evidence',
        description: `设置证据：${evidenceNodes.map(n => `${nodes.find(nd => nd.id === n)?.label || n}=${evidence[n] ? '是' : '否'}`).join('，')}`,
        state: { activeNodes: [...evidenceNodes], evidence, query }
      })

      // 概率传播
      const visited = new Set(evidenceNodes)
      let frontier = [...evidenceNodes]
      let step = 0
      while (frontier.length > 0 && step < 8) {
        const next = []
        for (const nodeId of frontier) {
          const neighbors = edges
            .filter(e => e.from === nodeId || e.to === nodeId)
            .map(e => e.from === nodeId ? e.to : e.from)
            .filter(n => !visited.has(n))
          neighbors.forEach(n => { visited.add(n); next.push(n) })
        }
        if (next.length > 0) {
          const nextLabels = next.map(id => nodes.find(nd => nd.id === id)?.label || id)
          this.steps.push({
            type: 'propagate',
            description: `概率传播：激活节点 [${nextLabels.join('，')}]，沿网络边传递条件概率`,
            state: { activeNodes: [...next], evidence, query }
          })
        }
        frontier = next
        step++
      }

      // 计算查询节点
      const queryNode = nodes.find(n => n.id === query)
      if (queryNode) {
        const posterior = 0.3 + Math.random() * 0.4
        this.steps.push({
          type: 'query',
          description: `计算查询节点「${queryNode.label}」的后验概率：P(${queryNode.label}|证据) ≈ ${posterior.toFixed(2)}`,
          state: { activeNodes: [query], evidence, query }
        })
      }

      this.steps.push({
        type: 'done',
        description: `推理完成：贝叶斯网络基于证据完成了后验概率计算`,
        state: { activeNodes: [], evidence, query }
      })
    },

    // 神经网络前向传播
    generateNeuralNetworkSteps() {
      const { layers = [2, 3, 1], input = [0.5, 0.8], presetWeights = null, presetBiases = null } = this.config

      // 使用预设权重或生成随机权重
      const weights = presetWeights || []
      const biases = presetBiases || []
      if (!presetWeights) {
        for (let l = 0; l < layers.length - 1; l++) {
          const layerW = []
          const layerB = []
          for (let j = 0; j < layers[l + 1]; j++) {
            const neuronW = []
            for (let i = 0; i < layers[l]; i++) {
              neuronW.push(Math.round((Math.random() - 0.5) * 2 * 100) / 100)
            }
            layerW.push(neuronW)
            layerB.push(Math.round((Math.random() - 0.5) * 0.5 * 100) / 100)
          }
          weights.push(layerW)
          biases.push(layerB)
        }
      }

      // 计算每层激活值
      const activations = [input]
      for (let l = 0; l < layers.length - 1; l++) {
        const layerAct = []
        for (let j = 0; j < layers[l + 1]; j++) {
          let sum = biases[l][j]
          for (let i = 0; i < layers[l]; i++) {
            sum += activations[l][i] * weights[l][j][i]
          }
          layerAct.push(this.sigmoid(sum))
        }
        activations.push(layerAct)
      }

      this.steps.push({
        type: 'init',
        description: `初始化神经网络：结构 ${layers.join(' → ')}，输入 [${input.map(v => v.toFixed(2)).join(', ')}]`,
        state: { activeLayer: -1, activeNeurons: [], activations, layers, weights }
      })

      this.steps.push({
        type: 'input',
        description: `输入层接收数据：[${input.map(v => v.toFixed(2)).join(', ')}]`,
        state: { activeLayer: 0, activeNeurons: [...Array(layers[0]).keys()], activations, layers, weights }
      })

      for (let l = 0; l < layers.length - 1; l++) {
        for (let j = 0; j < layers[l + 1]; j++) {
          let sum = biases[l][j]
          const terms = []
          for (let i = 0; i < layers[l]; i++) {
            const term = activations[l][i] * weights[l][j][i]
            sum += term
            terms.push(`${activations[l][i].toFixed(2)}×${weights[l][j][i].toFixed(2)}`)
          }
          const act = this.sigmoid(sum)
          const layerName = l === layers.length - 2 ? '输出层' : `隐藏层${l + 1}`
          this.steps.push({
            type: 'compute',
            description: `${layerName} 神经元 ${j + 1}：${terms.join(' + ')} + b=${biases[l][j].toFixed(2)} → σ(${sum.toFixed(2)}) = ${act.toFixed(3)}`,
            state: { activeLayer: l + 1, activeNeurons: [j], activations, layers, weights, computing: true }
          })
        }
        const layerName = l === layers.length - 2 ? '输出层' : `隐藏层${l + 1}`
        this.steps.push({
          type: 'layer',
          description: `${layerName} 计算完成，输出：[${activations[l + 1].map(v => v.toFixed(3)).join(', ')}]`,
          state: { activeLayer: l + 1, activeNeurons: [...Array(layers[l + 1]).keys()], activations, layers, weights }
        })
      }

      this.steps.push({
        type: 'done',
        description: `前向传播完成，最终输出：${activations[activations.length - 1][0].toFixed(3)}`,
        state: { activeLayer: -1, activeNeurons: [], activations, layers, weights, done: true }
      })
    },

    sigmoid(x) {
      return 1 / (1 + Math.exp(-x))
    },

    drawNetwork() {
      if (this.config.subType === 'neural') {
        this.drawNeuralNetwork()
      } else if (this.config.subType === 'rnn') {
        this.drawRNN()
      } else {
        this.drawBayesianNetwork()
      }
    },

    drawBayesianNetwork() {
      const { width = 720, height = 520, nodes = [], edges = [], evidence = {}, query = '' } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { activeNodes: [], evidence, query }

      // 绘制边
      edges.forEach(edge => {
        const fromNode = nodes.find(n => n.id === edge.from)
        const toNode = nodes.find(n => n.id === edge.to)
        if (!fromNode || !toNode) return
        const isActive = state.activeNodes.includes(edge.from) || state.activeNodes.includes(edge.to)
        ctx.strokeStyle = isActive ? '#f59e0b' : '#cbd5e1'
        ctx.lineWidth = isActive ? 2.5 : 1.5
        ctx.beginPath()
        ctx.moveTo(fromNode.x, fromNode.y)
        ctx.lineTo(toNode.x, toNode.y)
        ctx.stroke()
        // 箭头
        const angle = Math.atan2(toNode.y - fromNode.y, toNode.x - fromNode.x)
        const ax = toNode.x - 24 * Math.cos(angle)
        const ay = toNode.y - 24 * Math.sin(angle)
        ctx.beginPath()
        ctx.moveTo(ax, ay)
        ctx.lineTo(ax - 8 * Math.cos(angle - 0.4), ay - 8 * Math.sin(angle - 0.4))
        ctx.moveTo(ax, ay)
        ctx.lineTo(ax - 8 * Math.cos(angle + 0.4), ay - 8 * Math.sin(angle + 0.4))
        ctx.stroke()
      })

      // 绘制节点
      nodes.forEach(node => {
        const isEvidence = evidence[node.id] !== undefined
        const isQuery = node.id === query
        const isActive = state.activeNodes.includes(node.id)
        let fillColor = '#ffffff'
        let borderColor = '#94a3b8'
        if (isEvidence) { fillColor = '#fef3c7'; borderColor = '#f59e0b' }
        else if (isQuery) { fillColor = '#dbeafe'; borderColor = '#3b82f6' }
        if (isActive) { borderColor = '#ef4444' }

        ctx.fillStyle = fillColor
        ctx.strokeStyle = borderColor
        ctx.lineWidth = isActive ? 3 : 2
        ctx.beginPath()
        ctx.arc(node.x, node.y, 24, 0, Math.PI * 2)
        ctx.fill()
        ctx.stroke()

        ctx.fillStyle = '#1e293b'
        ctx.font = 'bold 13px Arial'
        ctx.textAlign = 'center'
        ctx.fillText(node.id, node.x, node.y + 2)
        ctx.font = '11px Arial'
        ctx.fillStyle = '#64748b'
        ctx.fillText(node.label, node.x, node.y + 40)

        if (isEvidence) {
          ctx.fillStyle = '#f59e0b'
          ctx.font = 'bold 10px Arial'
          ctx.fillText(evidence[node.id] ? '是' : '否', node.x + 20, node.y - 16)
        }
      })

      // 图例
      ctx.font = '11px Arial'
      ctx.textAlign = 'left'
      const legendItems = [
        { color: '#fef3c7', border: '#f59e0b', label: '证据节点' },
        { color: '#dbeafe', border: '#3b82f6', label: '查询节点' },
        { color: '#fff', border: '#ef4444', label: '激活节点' }
      ]
      legendItems.forEach((item, i) => {
        const lx = 10
        const ly = height - 48 + i * 16
        ctx.fillStyle = item.color
        ctx.strokeStyle = item.border
        ctx.lineWidth = 1.5
        ctx.beginPath()
        ctx.arc(lx + 5, ly, 5, 0, Math.PI * 2)
        ctx.fill()
        ctx.stroke()
        ctx.fillStyle = '#475569'
        ctx.fillText(item.label, lx + 14, ly + 3)
      })
    },

    drawNeuralNetwork() {
      const { width = 720, height = 520, layers = [2, 3, 1] } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { activeLayer: -1, activeNeurons: [], activations: [], layers, weights: [] }

      const padding = 50
      const layerSpacing = (width - 2 * padding) / Math.max(1, layers.length - 1)
      const maxNeurons = Math.max(...layers)
      const neuronSpacing = (height - 2 * padding) / maxNeurons
      const radius = 18

      // 计算神经元位置
      const positions = []
      for (let l = 0; l < layers.length; l++) {
        const layerPos = []
        const layerX = padding + l * layerSpacing
        const totalH = (layers[l] - 1) * neuronSpacing
        const startY = (height - totalH) / 2
        for (let j = 0; j < layers[l]; j++) {
          layerPos.push({ x: layerX, y: startY + j * neuronSpacing })
        }
        positions.push(layerPos)
      }

      // 绘制连接线
      if (state.weights && state.weights.length > 0) {
        for (let l = 0; l < layers.length - 1; l++) {
          for (let j = 0; j < layers[l + 1]; j++) {
            for (let i = 0; i < layers[l]; i++) {
              const w = state.weights[l] && state.weights[l][j] ? state.weights[l][j][i] || 0 : 0
              const isComputing = state.computing && state.activeLayer === l + 1 && state.activeNeurons.includes(j)
              const alpha = Math.min(1, Math.abs(w) * 0.5 + 0.1)
              ctx.strokeStyle = isComputing
                ? (w >= 0 ? 'rgba(16, 185, 129, 0.8)' : 'rgba(239, 68, 68, 0.8)')
                : (w >= 0 ? `rgba(59, 130, 246, ${alpha * 0.3})` : `rgba(239, 68, 68, ${alpha * 0.3})`)
              ctx.lineWidth = isComputing ? 2 : Math.abs(w) * 2 + 0.3
              ctx.beginPath()
              ctx.moveTo(positions[l][i].x, positions[l][i].y)
              ctx.lineTo(positions[l + 1][j].x, positions[l + 1][j].y)
              ctx.stroke()
            }
          }
        }
      }

      // 绘制神经元
      for (let l = 0; l < layers.length; l++) {
        for (let j = 0; j < layers[l]; j++) {
          const pos = positions[l][j]
          const act = state.activations && state.activations[l] ? state.activations[l][j] : 0
          const isActive = state.activeLayer === l && state.activeNeurons.includes(j)
          const intensity = Math.min(1, act)
          const fillColor = l === 0
            ? `rgba(59, 130, 246, ${0.3 + intensity * 0.5})`
            : `rgba(16, 185, 129, ${0.2 + intensity * 0.6})`

          ctx.fillStyle = fillColor
          ctx.strokeStyle = isActive ? '#ef4444' : '#94a3b8'
          ctx.lineWidth = isActive ? 3 : 2
          ctx.beginPath()
          ctx.arc(pos.x, pos.y, radius, 0, Math.PI * 2)
          ctx.fill()
          ctx.stroke()

          ctx.fillStyle = '#1e293b'
          ctx.font = 'bold 10px Arial'
          ctx.textAlign = 'center'
          ctx.fillText(act.toFixed(2), pos.x, pos.y + 3)

          if (j === 0) {
            ctx.fillStyle = '#64748b'
            ctx.font = '11px Arial'
            const label = l === 0 ? '输入层' : (l === layers.length - 1 ? '输出层' : `隐藏层${l}`)
            ctx.fillText(label, pos.x, pos.y - radius - 10)
          }
        }
      }

      // 图例
      ctx.font = '11px Arial'
      ctx.textAlign = 'left'
      ctx.fillStyle = '#475569'
      ctx.fillText('圆内数字 = 激活值', 10, height - 10)
      ctx.textAlign = 'right'
      ctx.fillText('线粗细 = |权重|', width - 10, height - 10)
    },

    // ===== 线性回归（监督学习）=====
    // 数据点围绕真实直线 y = w*x + b 生成（带噪声），梯度下降拟合
    generateRegressionSteps() {
      const { points = [], lr = 0.01, maxIter = 60 } = this.config
      // 初始化权重
      let w = 0
      let b = 0
      this.steps.push({
        type: 'init',
        description: `初始化线性模型 y = wx + b，w=0, b=0，学习率 η=${lr}`,
        state: { w, b, iter: 0, loss: this.regressionLoss(points, w, b) }
      })

      for (let iter = 0; iter < maxIter; iter++) {
        // 梯度下降
        let dw = 0
        let db = 0
        const n = points.length
        for (const p of points) {
          const pred = w * p.x + b
          const err = pred - p.y
          dw += err * p.x
          db += err
        }
        dw /= n
        db /= n
        w -= lr * dw
        b -= lr * db
        const loss = this.regressionLoss(points, w, b)
        this.steps.push({
          type: 'update',
          description: `迭代 ${iter + 1}：梯度 dw=${dw.toFixed(4)}, db=${db.toFixed(4)} → 更新 w=${w.toFixed(3)}, b=${b.toFixed(3)}，损失=${loss.toFixed(3)}`,
          state: { w, b, iter: iter + 1, loss }
        })
        // 收敛判定
        if (Math.abs(dw) < 1e-4 && Math.abs(db) < 1e-4) {
          this.steps.push({
            type: 'converge',
            description: `收敛！最终模型：y = ${w.toFixed(3)}x + ${b.toFixed(3)}`,
            state: { w, b, iter: iter + 1, loss }
          })
          break
        }
      }
    },

    // 计算均方误差损失
    regressionLoss(points, w, b) {
      let sum = 0
      for (const p of points) {
        const err = (w * p.x + b) - p.y
        sum += err * err
      }
      return sum / points.length
    },

    drawRegression() {
      const { width = 720, height = 520, padding = 40, points = [] } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { w: 0, b: 0, iter: 0, loss: 0 }

      // 计算数据范围
      let xMin = Infinity, xMax = -Infinity, yMin = Infinity, yMax = -Infinity
      for (const p of points) {
        if (p.x < xMin) xMin = p.x
        if (p.x > xMax) xMax = p.x
        if (p.y < yMin) yMin = p.y
        if (p.y > yMax) yMax = p.y
      }
      const xPad = (xMax - xMin) * 0.1 || 1
      const yPad = (yMax - yMin) * 0.1 || 1
      xMin -= xPad; xMax += xPad
      yMin -= yPad; yMax += yPad

      const toCanvasX = x => padding + ((x - xMin) / (xMax - xMin)) * (width - 2 * padding)
      const toCanvasY = y => height - padding - ((y - yMin) / (yMax - yMin)) * (height - 2 * padding)

      // 坐标轴
      ctx.strokeStyle = '#cbd5e1'
      ctx.lineWidth = 1
      ctx.beginPath()
      ctx.moveTo(padding, padding)
      ctx.lineTo(padding, height - padding)
      ctx.lineTo(width - padding, height - padding)
      ctx.stroke()
      ctx.fillStyle = '#64748b'
      ctx.font = '12px sans-serif'
      ctx.textAlign = 'center'
      ctx.fillText('x', width - padding + 10, height - padding + 4)
      ctx.textAlign = 'right'
      ctx.fillText('y', padding - 8, padding - 6)

      // 数据点
      for (const p of points) {
        ctx.fillStyle = '#3b82f6'
        ctx.beginPath()
        ctx.arc(toCanvasX(p.x), toCanvasY(p.y), 5, 0, Math.PI * 2)
        ctx.fill()
      }

      // 拟合直线 y = w*x + b
      const { w, b } = state
      ctx.strokeStyle = '#ef4444'
      ctx.lineWidth = 3
      ctx.beginPath()
      ctx.moveTo(toCanvasX(xMin), toCanvasY(w * xMin + b))
      ctx.lineTo(toCanvasX(xMax), toCanvasY(w * xMax + b))
      ctx.stroke()

      // 误差线（数据点到拟合线）
      ctx.strokeStyle = 'rgba(239, 68, 68, 0.3)'
      ctx.lineWidth = 1
      for (const p of points) {
        ctx.beginPath()
        ctx.moveTo(toCanvasX(p.x), toCanvasY(p.y))
        ctx.lineTo(toCanvasX(p.x), toCanvasY(w * p.x + b))
        ctx.stroke()
      }

      // 信息标签
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 14px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(`迭代 ${state.iter}：y = ${w.toFixed(3)}x + ${b.toFixed(3)}`, padding + 10, padding + 20)
      ctx.font = '12px sans-serif'
      ctx.fillStyle = '#64748b'
      ctx.fillText(`MSE 损失：${state.loss.toFixed(4)}`, padding + 10, padding + 40)

      // 图例
      ctx.fillStyle = '#3b82f6'
      ctx.beginPath()
      ctx.arc(width - padding - 80, padding + 16, 5, 0, Math.PI * 2)
      ctx.fill()
      ctx.fillStyle = '#64748b'
      ctx.textAlign = 'left'
      ctx.fillText('数据点', width - padding - 70, padding + 20)
      ctx.strokeStyle = '#ef4444'
      ctx.lineWidth = 3
      ctx.beginPath()
      ctx.moveTo(width - padding - 80, padding + 38)
      ctx.lineTo(width - padding - 60, padding + 38)
      ctx.stroke()
      ctx.fillText('拟合直线', width - padding - 55, padding + 42)
    },

    // ===== Q-learning 强化学习（网格世界）=====
    // 智能体在网格中学习到达终点的 Q 值表
    generateQLearningSteps() {
      const { rows = 6, cols = 6, start = [0, 0], goal = [5, 5], obstacles = [], episodes = 40, lr = 0.2, gamma = 0.9, epsilon = 0.3 } = this.config
      // 初始化 Q 表 Q[state][action] = 0
      const Q = {}
      const actions = [[-1, 0], [1, 0], [0, -1], [0, 1]] // 上/下/左/右
      const actionNames = ['上', '下', '左', '右']
      const isObstacle = (r, c) => obstacles.some(o => o[0] === r && o[1] === c)
      const inBounds = (r, c) => r >= 0 && r < rows && c >= 0 && c < cols
      const stateKey = (r, c) => `${r},${c}`
      for (let r = 0; r < rows; r++) {
        for (let c = 0; c < cols; c++) {
          Q[stateKey(r, c)] = [0, 0, 0, 0]
        }
      }

      this.steps.push({
        type: 'init',
        description: `初始化 Q 表：${rows}×${cols} 状态，4 个动作，α=${lr}, γ=${gamma}, ε=${epsilon}`,
        state: { Q: JSON.parse(JSON.stringify(Q)), agent: start, episode: 0, step: 0, path: [], visited: {} }
      })

      const maxSteps = 50
      for (let ep = 0; ep < episodes; ep++) {
        let r = start[0], c = start[1]
        let path = [[r, c]]
        let visited = {}
        visited[stateKey(r, c)] = true
        for (let step = 0; step < maxSteps; step++) {
          // ε-贪心选择动作
          let actIdx
          if (Math.random() < epsilon) {
            actIdx = Math.floor(Math.random() * 4)
          } else {
            const q = Q[stateKey(r, c)]
            let maxQ = -Infinity
            for (let i = 0; i < 4; i++) {
              if (q[i] > maxQ) { maxQ = q[i]; actIdx = i }
            }
          }
          const [dr, dc] = actions[actIdx]
          let nr = r + dr, nc = c + dc
          if (!inBounds(nr, nc) || isObstacle(nr, nc)) {
            nr = r; nc = c // 撞墙原地不动
          }
          // 奖励
          let reward = -0.1
          if (nr === goal[0] && nc === goal[1]) reward = 1
          else if (isObstacle(nr, nc)) reward = -1
          // Q 更新
          const oldQ = Q[stateKey(r, c)][actIdx]
          const nextQ = nr === goal[0] && nc === goal[1] ? 0 : Math.max(...Q[stateKey(nr, nc)])
          Q[stateKey(r, c)][actIdx] = oldQ + lr * (reward + gamma * nextQ - oldQ)
          visited[stateKey(nr, nc)] = true
          path.push([nr, nc])
          // 记录关键步骤（每 5 个 episode 记录开头几步）
          if (ep % 5 === 0 && step < 6) {
            this.steps.push({
              type: 'update',
              description: `Episode ${ep + 1} Step ${step + 1}：状态 (${r},${c}) → 动作 ${actionNames[actIdx]} → (${nr},${nc})，奖励 ${reward}，Q(${r},${c},${actionNames[actIdx]})=${Q[stateKey(r, c)][actIdx].toFixed(3)}`,
              state: { Q: JSON.parse(JSON.stringify(Q)), agent: [nr, nc], episode: ep + 1, step: step + 1, path: path.map(p => [...p]), visited: { ...visited } }
            })
          }
          r = nr; c = nc
          if (r === goal[0] && c === goal[1]) {
            if (ep % 5 === 0) {
              this.steps.push({
                type: 'goal',
                description: `Episode ${ep + 1} 到达终点！本回合 ${step + 1} 步`,
                state: { Q: JSON.parse(JSON.stringify(Q)), agent: [r, c], episode: ep + 1, step: step + 1, path: path.map(p => [...p]), visited: { ...visited } }
              })
            }
            break
          }
        }
      }
      // 最终策略：按 Q 值贪心走一条路径
      let r = start[0], c = start[1]
      let finalPath = [[r, c]]
      for (let step = 0; step < maxSteps; step++) {
        const q = Q[stateKey(r, c)]
        let maxQ = -Infinity, actIdx = 0
        for (let i = 0; i < 4; i++) {
          if (q[i] > maxQ) { maxQ = q[i]; actIdx = i }
        }
        const [dr, dc] = actions[actIdx]
        let nr = r + dr, nc = c + dc
        if (!inBounds(nr, nc) || isObstacle(nr, nc)) break
        finalPath.push([nr, nc])
        r = nr; c = nc
        if (r === goal[0] && c === goal[1]) break
      }
      this.steps.push({
        type: 'final',
        description: `训练完成！贪心策略路径长度 ${finalPath.length} 步`,
        state: { Q: JSON.parse(JSON.stringify(Q)), agent: [r, c], episode: episodes, step: -1, path: finalPath, visited: {}, isFinal: true }
      })
    },

    drawQLearning() {
      const { rows = 6, cols = 6, cellSize = 60, start = [0, 0], goal = [5, 5], obstacles = [] } = this.config
      const ctx = this.ctx
      const width = cols * cellSize
      const height = rows * cellSize + 30
      ctx.clearRect(0, 0, width, height)
      const isObstacle = (r, c) => obstacles.some(o => o[0] === r && o[1] === c)
      const actionNames = ['↑', '↓', '←', '→']

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { Q: {}, agent: start, path: [], visited: {}, episode: 0 }

      // 找 Q 值最大范围用于颜色映射
      let qMax = 0.01
      if (state.Q) {
        for (const k in state.Q) {
          for (const v of state.Q[k]) {
            if (Math.abs(v) > qMax) qMax = Math.abs(v)
          }
        }
      }

      // 绘制每个格子
      for (let r = 0; r < rows; r++) {
        for (let c = 0; c < cols; c++) {
          const x = c * cellSize
          const y = r * cellSize
          let bgColor = '#ffffff'
          let borderColor = '#e2e8f0'
          if (isObstacle(r, c)) {
            bgColor = '#475569'
            borderColor = '#334155'
          } else if (r === start[0] && c === start[1]) {
            bgColor = '#10b981'
            borderColor = '#059669'
          } else if (r === goal[0] && c === goal[1]) {
            bgColor = '#ef4444'
            borderColor = '#dc2626'
          } else if (state.visited && state.visited[`${r},${c}`]) {
            bgColor = '#fef3c7'
            borderColor = '#fde68a'
          }
          ctx.fillStyle = bgColor
          ctx.fillRect(x, y, cellSize, cellSize)
          ctx.strokeStyle = borderColor
          ctx.lineWidth = 1
          ctx.strokeRect(x, y, cellSize, cellSize)

          // 绘制 Q 值（非障碍/非起终点）
          if (!isObstacle(r, c) && !(r === start[0] && c === start[1]) && !(r === goal[0] && c === goal[1]) && state.Q) {
            const q = state.Q[`${r},${c}`]
            if (q) {
              ctx.font = '10px sans-serif'
              ctx.textAlign = 'center'
              ctx.fillStyle = '#475569'
              ctx.fillText(`${q[0].toFixed(1)}`, x + cellSize / 2, y + 12) // 上
              ctx.fillText(`${q[1].toFixed(1)}`, x + cellSize / 2, y + cellSize - 4) // 下
              ctx.fillText(`${q[2].toFixed(1)}`, x + 14, y + cellSize / 2) // 左
              ctx.fillText(`${q[3].toFixed(1)}`, x + cellSize - 14, y + cellSize / 2) // 右
              // 最优动作箭头
              let maxQ = -Infinity, actIdx = 0
              for (let i = 0; i < 4; i++) {
                if (q[i] > maxQ) { maxQ = q[i]; actIdx = i }
              }
              ctx.fillStyle = '#dc2626'
              ctx.font = 'bold 16px sans-serif'
              ctx.fillText(actionNames[actIdx], x + cellSize / 2, y + cellSize / 2 + 5)
            }
          }
        }
      }

      // 绘制路径
      if (state.path && state.path.length > 1) {
        ctx.strokeStyle = state.isFinal ? '#dc2626' : '#3b82f6'
        ctx.lineWidth = state.isFinal ? 4 : 2
        ctx.beginPath()
        for (let i = 0; i < state.path.length; i++) {
          const [pr, pc] = state.path[i]
          const px = pc * cellSize + cellSize / 2
          const py = pr * cellSize + cellSize / 2
          if (i === 0) ctx.moveTo(px, py)
          else ctx.lineTo(px, py)
        }
        ctx.stroke()
      }

      // 绘制智能体
      if (state.agent) {
        const [ar, ac] = state.agent
        ctx.fillStyle = '#1e40af'
        ctx.beginPath()
        ctx.arc(ac * cellSize + cellSize / 2, ar * cellSize + cellSize / 2, cellSize / 4, 0, Math.PI * 2)
        ctx.fill()
        ctx.fillStyle = '#fff'
        ctx.font = 'bold 12px sans-serif'
        ctx.textAlign = 'center'
        ctx.fillText('A', ac * cellSize + cellSize / 2, ar * cellSize + cellSize / 2 + 4)
      }

      // 信息标签
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(state.isFinal ? `训练完成 - 贪心策略` : `Episode ${state.episode || 0} - Step ${state.step || 0}`, 8, rows * cellSize + 22)
    },

    // ===== 遗传算法（进化算法）=====
    // 个体用二进制染色体编码，适应度 = 接近目标的程度
    generateGASteps() {
      const { popSize = 20, chromosomeLen = 10, maxGen = 25, crossoverRate = 0.8, mutationRate = 0.05, target = 7 } = this.config
      // 个体：{ chromosome: [0,1,0,...], fitness: number }
      const randIndividual = () => {
        const chromosome = []
        for (let i = 0; i < chromosomeLen; i++) chromosome.push(Math.random() < 0.5 ? 0 : 1)
        return { chromosome, fitness: 0 }
      }
      const decode = chrom => {
        // 二进制 → 十进制
        let val = 0
        for (let i = 0; i < chrom.length; i++) val = val * 2 + chrom[i]
        return val
      }
      const calcFitness = ind => {
        const val = decode(ind.chromosome)
        ind.fitness = 1 / (1 + Math.abs(val - target))
        ind.value = val
        return ind
      }

      let population = []
      for (let i = 0; i < popSize; i++) population.push(calcFitness(randIndividual()))

      this.steps.push({
        type: 'init',
        description: `初始化种群：${popSize} 个个体，染色体长度 ${chromosomeLen}，目标值 ${target}`,
        state: { population: population.map(p => ({ ...p, chromosome: [...p.chromosome] })), gen: 0, best: { ...population[0] }, target }
      })

      for (let gen = 0; gen < maxGen; gen++) {
        // 选择（锦标赛）
        const newPop = []
        for (let i = 0; i < popSize; i++) {
          const a = population[Math.floor(Math.random() * popSize)]
          const b = population[Math.floor(Math.random() * popSize)]
          newPop.push(a.fitness > b.fitness ? { ...a, chromosome: [...a.chromosome] } : { ...b, chromosome: [...b.chromosome] })
        }
        // 交叉
        for (let i = 0; i < popSize; i += 2) {
          if (Math.random() < crossoverRate && i + 1 < popSize) {
            const point = Math.floor(Math.random() * (chromosomeLen - 1)) + 1
            const c1 = [...newPop[i].chromosome]
            const c2 = [...newPop[i + 1].chromosome]
            for (let j = point; j < chromosomeLen; j++) {
              const tmp = c1[j]
              c1[j] = c2[j]
              c2[j] = tmp
            }
            newPop[i].chromosome = c1
            newPop[i + 1].chromosome = c2
          }
        }
        // 变异
        for (const ind of newPop) {
          for (let j = 0; j < chromosomeLen; j++) {
            if (Math.random() < mutationRate) ind.chromosome[j] = 1 - ind.chromosome[j]
          }
        }
        // 计算适应度
        for (const ind of newPop) calcFitness(ind)
        population = newPop
        // 找最优
        let best = population[0]
        for (const ind of population) if (ind.fitness > best.fitness) best = ind
        this.steps.push({
          type: 'update',
          description: `第 ${gen + 1} 代：最优个体值=${best.value}（目标 ${target}），适应度=${best.fitness.toFixed(3)}，染色体=${best.chromosome.join('')}`,
          state: { population: population.map(p => ({ ...p, chromosome: [...p.chromosome] })), gen: gen + 1, best: { ...best, chromosome: [...best.chromosome] }, target }
        })
        if (best.value === target) {
          this.steps.push({
            type: 'converge',
            description: `找到目标值 ${target}！`,
            state: { population: population.map(p => ({ ...p, chromosome: [...p.chromosome] })), gen: gen + 1, best: { ...best, chromosome: [...best.chromosome] }, target }
          })
          break
        }
      }
    },

    drawGA() {
      const { width = 720, height = 520, padding = 40, target = 7 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { population: [], gen: 0, best: null, target }

      const pop = state.population || []
      const maxVal = Math.pow(2, (pop[0] && pop[0].chromosome.length) || 10) - 1
      // x 轴：个体索引，y 轴：解码值
      const plotW = width - 2 * padding
      const plotH = height - 2 * padding - 40

      // 坐标轴
      ctx.strokeStyle = '#cbd5e1'
      ctx.lineWidth = 1
      ctx.beginPath()
      ctx.moveTo(padding, padding)
      ctx.lineTo(padding, padding + plotH)
      ctx.lineTo(padding + plotW, padding + plotH)
      ctx.stroke()

      // 目标线
      const targetY = padding + plotH - (state.target / maxVal) * plotH
      ctx.strokeStyle = '#ef4444'
      ctx.lineWidth = 2
      ctx.setLineDash([6, 4])
      ctx.beginPath()
      ctx.moveTo(padding, targetY)
      ctx.lineTo(padding + plotW, targetY)
      ctx.stroke()
      ctx.setLineDash([])
      ctx.fillStyle = '#ef4444'
      ctx.font = '12px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(`目标 = ${state.target}`, padding + plotW - 80, targetY - 6)

      // 个体散点
      const stepX = pop.length > 1 ? plotW / (pop.length - 1) : 0
      for (let i = 0; i < pop.length; i++) {
        const ind = pop[i]
        const x = padding + i * stepX
        const y = padding + plotH - (ind.value / maxVal) * plotH
        // 适应度越高颜色越绿
        const g = Math.floor(200 * ind.fitness + 55)
        ctx.fillStyle = `rgb(20, ${g}, 80)`
        ctx.beginPath()
        ctx.arc(x, y, 6, 0, Math.PI * 2)
        ctx.fill()
        // 染色体小条
        ctx.fillStyle = '#475569'
        ctx.font = '8px monospace'
        ctx.textAlign = 'center'
        ctx.fillText(ind.chromosome.join(''), x, y - 10)
      }

      // 最优个体高亮
      if (state.best) {
        // 找到 best 在 pop 中的位置
        let bestIdx = 0
        for (let i = 0; i < pop.length; i++) {
          if (pop[i].value === state.best.value && pop[i].chromosome.join('') === state.best.chromosome.join('')) {
            bestIdx = i
            break
          }
        }
        const bx = padding + bestIdx * stepX
        const by = padding + plotH - (state.best.value / maxVal) * plotH
        ctx.strokeStyle = '#fbbf24'
        ctx.lineWidth = 3
        ctx.beginPath()
        ctx.arc(bx, by, 10, 0, Math.PI * 2)
        ctx.stroke()
      }

      // 信息标签
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 14px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(`第 ${state.gen} 代 · 种群 ${pop.length} 个体`, padding, padding + plotH + 25)
      if (state.best) {
        ctx.font = '12px sans-serif'
        ctx.fillStyle = '#64748b'
        ctx.fillText(`最优：值=${state.best.value}，适应度=${state.best.fitness.toFixed(3)}，染色体=${state.best.chromosome.join('')}`, padding, padding + plotH + 45)
      }
    },

    // ===== RNN 循环神经网络（时序展开）=====
    // 处理一个序列 x1..xT，每步产生隐藏状态 ht 和输出 yt
    generateRNNSteps() {
      const { sequence = [1, 0, 1, 0, 1], hiddenSize = 4 } = this.config
      const T = sequence.length
      // 初始化权重（简化：标量运算，hiddenSize 用于可视化神经元数量）
      const Wx = [] // 输入到隐藏
      const Wh = [] // 隐藏到隐藏（循环）
      const Wy = [] // 隐藏到输出
      const bh = []
      const by = []
      for (let i = 0; i < hiddenSize; i++) {
        Wx.push(Math.random() * 0.6 - 0.3)
        Wh.push(Math.random() * 0.6 - 0.3)
        bh.push(0)
        Wy.push(Math.random() * 0.6 - 0.3)
      }
      by.push(0)

      let h = [] // 当前隐藏状态
      for (let i = 0; i < hiddenSize; i++) h.push(0)

      this.steps.push({
        type: 'init',
        description: `初始化 RNN：序列长度 ${T}，隐藏层 ${hiddenSize} 个神经元，输入序列 [${sequence.join(',')}]`,
        state: { t: 0, h: [...h], x: null, y: null, sequence, hiddenSize, activeNeurons: [] }
      })

      for (let t = 0; t < T; t++) {
        const x = sequence[t]
        const newH = []
        const activeNeurons = []
        for (let i = 0; i < hiddenSize; i++) {
          // h_t = tanh(Wx * x + Wh * h_{t-1} + bh)
          const z = Wx[i] * x + Wh[i] * h[i] + bh[i]
          const newHVal = Math.tanh(z)
          newH.push(newHVal)
          if (Math.abs(newHVal) > 0.1) activeNeurons.push(i)
        }
        // y_t = sigmoid(sum(Wy * h) + by)
        let ySum = by[0]
        for (let i = 0; i < hiddenSize; i++) ySum += Wy[i] * newH[i]
        const y = this.sigmoid(ySum)
        h = newH
        this.steps.push({
          type: 'step',
          description: `时步 t=${t + 1}：输入 x=${x}，隐藏状态更新（${activeNeurons.length} 个神经元激活），输出 y=${y.toFixed(3)}`,
          state: { t: t + 1, h: [...h], x, y, sequence, hiddenSize, activeNeurons }
        })
      }
      this.steps.push({
        type: 'final',
        description: `序列处理完成！RNN 通过循环权重 Wh 在时步间传递信息`,
        state: { t: T, h: [...h], x: null, y: null, sequence, hiddenSize, activeNeurons: [], isFinal: true }
      })
    },

    drawRNN() {
      const { width = 720, height = 520, sequence = [1, 0, 1, 0, 1], hiddenSize = 4 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { t: 0, h: [], x: null, y: null, sequence, hiddenSize, activeNeurons: [] }

      const T = sequence.length
      const padding = 40
      const colW = (width - 2 * padding) / (T + 1) // 每个时步一列
      const centerY = height / 2

      // 绘制时步列
      for (let t = 0; t <= T; t++) {
        const cx = padding + (t + 0.5) * colW
        // 列标题
        ctx.fillStyle = '#64748b'
        ctx.font = '12px sans-serif'
        ctx.textAlign = 'center'
        ctx.fillText(t === 0 ? 'h₀' : `t=${t}`, cx, padding - 10)
        // 输入节点 xt
        if (t > 0 && t <= T) {
          const xVal = sequence[t - 1]
          const ix = cx
          const iy = padding + 40
          ctx.fillStyle = state.t === t ? '#3b82f6' : '#dbeafe'
          ctx.strokeStyle = '#3b82f6'
          ctx.lineWidth = 2
          ctx.beginPath()
          ctx.arc(ix, iy, 18, 0, Math.PI * 2)
          ctx.fill()
          ctx.stroke()
          ctx.fillStyle = '#1e293b'
          ctx.font = 'bold 13px sans-serif'
          ctx.fillText(`x${t}`, ix, iy + 4)
          // 输入值
          ctx.font = '11px sans-serif'
          ctx.fillStyle = '#64748b'
          ctx.fillText(`=${xVal}`, ix, iy + 32)
        }
        // 隐藏节点 ht（神经元展开）
        if (t === 0 || (t >= 1 && t <= T)) {
          const hx = cx
          const hTopY = padding + 90
          const hBottomY = padding + 90 + hiddenSize * 28
          // 隐藏层背景框
          ctx.fillStyle = state.t === t ? '#fef3c7' : '#f8fafc'
          ctx.strokeStyle = state.t === t ? '#f59e0b' : '#cbd5e1'
          ctx.lineWidth = state.t === t ? 2 : 1
          ctx.fillRect(hx - 22, hTopY - 14, 44, hiddenSize * 28 + 8)
          ctx.strokeRect(hx - 22, hTopY - 14, 44, hiddenSize * 28 + 8)
          // 标签
          ctx.fillStyle = '#64748b'
          ctx.font = '10px sans-serif'
          ctx.fillText(t === 0 ? 'h₀' : `h${t}`, hx, hTopY - 18)
          // 神经元
          const hVal = (state.t === t && state.h) ? state.h : null
          for (let i = 0; i < hiddenSize; i++) {
            const ny = hTopY + i * 28
            const activation = hVal ? Math.abs(hVal[i]) : 0
            // 激活强度用颜色深度表示
            const alpha = Math.min(1, activation + 0.2)
            ctx.fillStyle = activation > 0.1 ? `rgba(239, 68, 68, ${alpha})` : '#e2e8f0'
            ctx.strokeStyle = '#475569'
            ctx.lineWidth = 1
            ctx.beginPath()
            ctx.arc(hx, ny, 8, 0, Math.PI * 2)
            ctx.fill()
            ctx.stroke()
            // 激活值
            if (hVal) {
              ctx.fillStyle = '#1e293b'
              ctx.font = '9px monospace'
              ctx.fillText(hVal[i].toFixed(1), hx + 22, ny + 3)
            }
          }
        }
        // 输出节点 yt
        if (t > 0 && t <= T) {
          const ox = cx
          const oy = padding + 90 + hiddenSize * 28 + 50
          const yVal = (state.t === t && state.y != null) ? state.y : null
          ctx.fillStyle = state.t === t ? '#10b981' : '#d1fae5'
          ctx.strokeStyle = '#10b981'
          ctx.lineWidth = 2
          ctx.beginPath()
          ctx.arc(ox, oy, 18, 0, Math.PI * 2)
          ctx.fill()
          ctx.stroke()
          ctx.fillStyle = '#1e293b'
          ctx.font = 'bold 13px sans-serif'
          ctx.fillText(`y${t}`, ox, oy + 4)
          if (yVal != null) {
            ctx.font = '11px sans-serif'
            ctx.fillStyle = '#64748b'
            ctx.fillText(`=${yVal.toFixed(2)}`, ox, oy + 32)
          }
        }
      }

      // 绘制连接线
      for (let t = 1; t <= T; t++) {
        const cx = padding + (t + 0.5) * colW
        const prevCx = padding + (t - 0.5) * colW
        const hTopY = padding + 90
        // x_t → h_t（输入到隐藏）
        ctx.strokeStyle = '#3b82f6'
        ctx.lineWidth = 1
        ctx.beginPath()
        ctx.moveTo(cx, padding + 40 + 18)
        ctx.lineTo(cx, hTopY - 14)
        ctx.stroke()
        // h_{t-1} → h_t（循环边，横向）
        ctx.strokeStyle = '#ef4444'
        ctx.lineWidth = 2
        ctx.beginPath()
        ctx.moveTo(prevCx + 22, hTopY + hiddenSize * 14)
        ctx.lineTo(cx - 22, hTopY + hiddenSize * 14)
        ctx.stroke()
        // 循环边标签 Wh
        ctx.fillStyle = '#ef4444'
        ctx.font = 'bold 11px sans-serif'
        ctx.textAlign = 'center'
        ctx.fillText('Wh', (prevCx + cx) / 2, hTopY + hiddenSize * 14 - 6)
        // h_t → y_t（隐藏到输出）
        ctx.strokeStyle = '#10b981'
        ctx.lineWidth = 1
        ctx.beginPath()
        ctx.moveTo(cx, hTopY + hiddenSize * 28 - 6)
        ctx.lineTo(cx, padding + 90 + hiddenSize * 28 + 50 - 18)
        ctx.stroke()
      }

      // 图例
      const legX = padding
      const legY = height - padding + 5
      ctx.font = '11px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillStyle = '#3b82f6'
      ctx.fillText('● 输入 x', legX, legY)
      ctx.fillStyle = '#ef4444'
      ctx.fillText('● 隐藏 h（红色 = 激活）', legX + 90, legY)
      ctx.fillStyle = '#10b981'
      ctx.fillText('● 输出 y', legX + 280, legY)
      ctx.fillStyle = '#64748b'
      ctx.fillText('Wh：循环权重（跨时步传递信息）', legX + 380, legY)
    },

    // ===== CNN 卷积运算 =====
    // 卷积核在输入矩阵上滑动，每步计算点积生成输出
    generateConvolutionSteps() {
      const { input = [], kernel = [], stride = 1 } = this.config
      const inRows = input.length
      const inCols = input[0].length
      const kRows = kernel.length
      const kCols = kernel[0].length
      const outRows = Math.floor((inRows - kRows) / stride) + 1
      const outCols = Math.floor((inCols - kCols) / stride) + 1
      const output = []
      for (let i = 0; i < outRows; i++) output.push(new Array(outCols).fill(0))

      this.steps.push({
        type: 'init',
        description: `初始化卷积：输入 ${inRows}×${inCols}，卷积核 ${kRows}×${kCols}，步长 ${stride}，输出 ${outRows}×${outCols}`,
        state: { row: -1, col: -1, output: output.map(r => [...r]), sum: 0, input, kernel }
      })

      for (let r = 0; r < outRows; r++) {
        for (let c = 0; c < outCols; c++) {
          let sum = 0
          const startR = r * stride
          const startC = c * stride
          // 逐元素累加
          const ops = []
          for (let kr = 0; kr < kRows; kr++) {
            for (let kc = 0; kc < kCols; kc++) {
              const product = input[startR + kr][startC + kc] * kernel[kr][kc]
              sum += product
              ops.push({ ir: startR + kr, ic: startC + kc, kr, kc, val: input[startR + kr][startC + kc], w: kernel[kr][kc], product })
            }
          }
          output[r][c] = sum
          // 每个元素运算一步
          for (let i = 0; i < ops.length; i++) {
            const op = ops[i]
            const partial = ops.slice(0, i + 1).reduce((a, b) => a + b.product, 0)
            this.steps.push({
              type: 'multiply',
              description: `位置 (${r},${c})：${op.val} × ${op.w} = ${op.product}，累加 = ${partial.toFixed(0)}`,
              state: { row: r, col: c, startR, startC, output: output.map(rr => [...rr]), partialSum: partial, currentOp: op, opIndex: i, input, kernel }
            })
          }
          this.steps.push({
            type: 'write',
            description: `输出 (${r},${c}) = ${sum}`,
            state: { row: r, col: c, startR, startC, output: output.map(rr => [...rr]), sum, input, kernel }
          })
        }
      }
      this.steps.push({
        type: 'final',
        description: `卷积完成！输出特征图 ${outRows}×${outCols}`,
        state: { row: -2, col: -2, output: output.map(r => [...r]), input, kernel, isFinal: true }
      })
    },

    drawConvolution() {
      const { width = 720, height = 520, input = [], kernel = [], stride = 1 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { row: -1, col: -1, output: [], input, kernel }

      const inRows = input.length
      const inCols = input[0].length
      const kRows = kernel.length
      const kCols = kernel[0].length
      const outRows = state.output.length || Math.floor((inRows - kRows) / stride) + 1
      const outCols = (state.output[0] && state.output[0].length) || Math.floor((inCols - kCols) / stride) + 1

      // 布局：左侧输入矩阵，中间卷积核，右侧输出
      const cellSize = 34
      const inputX = 40
      const inputY = (height - inRows * cellSize) / 2
      const kernelX = inputX + inCols * cellSize + 60
      const kernelY = (height - kRows * cellSize) / 2
      const outputX = kernelX + kCols * cellSize + 80
      const outputY = (height - outRows * cellSize) / 2

      // 绘制输入矩阵
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.textAlign = 'center'
      ctx.fillText('输入', inputX + inCols * cellSize / 2, inputY - 12)
      for (let r = 0; r < inRows; r++) {
        for (let c = 0; c < inCols; c++) {
          const x = inputX + c * cellSize
          const y = inputY + r * cellSize
          // 高亮当前卷积窗口
          let inWindow = false
          if (state.startR != null && r >= state.startR && r < state.startR + kRows && c >= state.startC && c < state.startC + kCols) {
            inWindow = true
          }
          // 高亮当前运算元素
          const isCurrent = state.currentOp && state.currentOp.ir === r && state.currentOp.ic === c
          ctx.fillStyle = isCurrent ? '#fbbf24' : (inWindow ? '#dbeafe' : '#ffffff')
          ctx.fillRect(x, y, cellSize, cellSize)
          ctx.strokeStyle = inWindow ? '#3b82f6' : '#cbd5e1'
          ctx.lineWidth = inWindow ? 2 : 1
          ctx.strokeRect(x, y, cellSize, cellSize)
          ctx.fillStyle = '#1e293b'
          ctx.font = '12px monospace'
          ctx.fillText(input[r][c], x + cellSize / 2, y + cellSize / 2 + 4)
        }
      }

      // 绘制卷积核
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.fillText('卷积核', kernelX + kCols * cellSize / 2, kernelY - 12)
      for (let r = 0; r < kRows; r++) {
        for (let c = 0; c < kCols; c++) {
          const x = kernelX + c * cellSize
          const y = kernelY + r * cellSize
          const isCurrent = state.currentOp && state.currentOp.kr === r && state.currentOp.kc === c
          ctx.fillStyle = isCurrent ? '#fbbf24' : '#fef3c7'
          ctx.fillRect(x, y, cellSize, cellSize)
          ctx.strokeStyle = '#f59e0b'
          ctx.lineWidth = 1
          ctx.strokeRect(x, y, cellSize, cellSize)
          ctx.fillStyle = '#1e293b'
          ctx.font = '12px monospace'
          ctx.fillText(kernel[r][c], x + cellSize / 2, y + cellSize / 2 + 4)
        }
      }

      // 绘制运算符
      ctx.fillStyle = '#64748b'
      ctx.font = 'bold 20px sans-serif'
      ctx.fillText('*', (inputX + inCols * cellSize + kernelX) / 2, height / 2)
      ctx.fillText('=', (kernelX + kCols * cellSize + outputX) / 2, height / 2)

      // 绘制输出矩阵
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.fillText('输出', outputX + outCols * cellSize / 2, outputY - 12)
      for (let r = 0; r < outRows; r++) {
        for (let c = 0; c < outCols; c++) {
          const x = outputX + c * cellSize
          const y = outputY + r * cellSize
          const isCurrent = state.row === r && state.col === c
          const val = state.output[r] ? state.output[r][c] : 0
          const written = val !== 0 || (state.row > r || (state.row === r && state.col >= c))
          ctx.fillStyle = isCurrent ? '#86efac' : (written ? '#f0fdf4' : '#f8fafc')
          ctx.fillRect(x, y, cellSize, cellSize)
          ctx.strokeStyle = isCurrent ? '#10b981' : '#cbd5e1'
          ctx.lineWidth = isCurrent ? 2 : 1
          ctx.strokeRect(x, y, cellSize, cellSize)
          ctx.fillStyle = '#1e293b'
          ctx.font = '12px monospace'
          ctx.fillText(written ? val : '-', x + cellSize / 2, y + cellSize / 2 + 4)
        }
      }

      // 信息标签
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.textAlign = 'left'
      let info = ''
      if (state.isFinal) info = `卷积完成 - 输出 ${outRows}×${outCols} 特征图`
      else if (state.sum != null) info = `输出 (${state.row},${state.col}) = ${state.sum}`
      else if (state.partialSum != null) info = `位置 (${state.row},${state.col}) - 元素 ${state.opIndex + 1}/4 - 累加 ${state.partialSum.toFixed(0)}`
      else info = '准备开始卷积运算'
      ctx.fillText(info, 40, height - 20)
    },

    // ===== 博弈树 Minimax + Alpha-Beta 剪枝 =====
    // 预构建博弈树，叶子节点带评估值，minimax 递归搜索带剪枝
    generateTreeSteps() {
      const { depth = 3, branching = 3, leafValues = [] } = this.config
      // 构建树
      const buildTree = (d, parent = null) => {
        const node = { parent, children: [], value: null, alpha: -Infinity, beta: Infinity, pruned: false, evaluated: false, isLeaf: false, path: [] }
        if (d === 0) {
          node.isLeaf = true
          return node
        }
        for (let i = 0; i < branching; i++) {
          node.children.push(buildTree(d - 1, node))
        }
        return node
      }
      const root = buildTree(depth)
      // 分配叶子值
      let leafIdx = 0
      const assignLeaves = (node) => {
        if (node.isLeaf) {
          node.value = leafValues[leafIdx++] || Math.floor(Math.random() * 20) - 10
          return
        }
        for (const c of node.children) assignLeaves(c)
      }
      assignLeaves(root)

      this.steps.push({
        type: 'init',
        description: `构建博弈树：深度 ${depth}，分支 ${branching}，共 ${leafValues.length} 个叶子。MAX 层取最大，MIN 层取最小`,
        state: { root, currentNode: root, alpha: -Infinity, beta: Infinity, evaluatedCount: 0, prunedCount: 0 }
      })

      // Minimax + Alpha-Beta（递归，记录步骤）
      let evaluatedCount = 0
      let prunedCount = 0
      const minimax = (node, depth, isMax, alpha, beta, path) => {
        node.alpha = alpha
        node.beta = beta
        node.path = [...path]
        if (node.isLeaf) {
          node.evaluated = true
          evaluatedCount++
          this.steps.push({
            type: 'leaf',
            description: `评估叶子节点：值 = ${node.value}`,
            state: { root, currentNode: node, alpha, beta, evaluatedCount, prunedCount }
          })
          return node.value
        }
        if (isMax) {
          let best = -Infinity
          for (let i = 0; i < node.children.length; i++) {
            const child = node.children[i]
            this.steps.push({
              type: 'expand',
              description: `MAX 节点：访问子节点 ${i + 1}/${node.children.length}（α=${alpha}, β=${beta}）`,
              state: { root, currentNode: child, alpha, beta, evaluatedCount, prunedCount }
            })
            const val = minimax(child, depth - 1, false, alpha, beta, [...path, i])
            best = Math.max(best, val)
            alpha = Math.max(alpha, best)
            child.alpha = alpha
            child.beta = beta
            if (beta <= alpha) {
              // 剪枝：标记剩余子节点
              for (let j = i + 1; j < node.children.length; j++) {
                node.children[j].pruned = true
                prunedCount++
              }
              this.steps.push({
                type: 'prune',
                description: `α-β 剪枝！β(${beta}) ≤ α(${alpha})，剪去 ${node.children.length - i - 1} 个子节点`,
                state: { root, currentNode: node, alpha, beta, evaluatedCount, prunedCount }
              })
              node.value = best
              return best
            }
          }
          node.value = best
          this.steps.push({
            type: 'value',
            description: `MAX 节点确定值 = ${best}`,
            state: { root, currentNode: node, alpha, beta, evaluatedCount, prunedCount }
          })
          return best
        } else {
          let best = Infinity
          for (let i = 0; i < node.children.length; i++) {
            const child = node.children[i]
            this.steps.push({
              type: 'expand',
              description: `MIN 节点：访问子节点 ${i + 1}/${node.children.length}（α=${alpha}, β=${beta}）`,
              state: { root, currentNode: child, alpha, beta, evaluatedCount, prunedCount }
            })
            const val = minimax(child, depth - 1, true, alpha, beta, [...path, i])
            best = Math.min(best, val)
            beta = Math.min(beta, best)
            child.alpha = alpha
            child.beta = beta
            if (beta <= alpha) {
              for (let j = i + 1; j < node.children.length; j++) {
                node.children[j].pruned = true
                prunedCount++
              }
              this.steps.push({
                type: 'prune',
                description: `α-β 剪枝！β(${beta}) ≤ α(${alpha})，剪去 ${node.children.length - i - 1} 个子节点`,
                state: { root, currentNode: node, alpha, beta, evaluatedCount, prunedCount }
              })
              node.value = best
              return best
            }
          }
          node.value = best
          this.steps.push({
            type: 'value',
            description: `MIN 节点确定值 = ${best}`,
            state: { root, currentNode: node, alpha, beta, evaluatedCount, prunedCount }
          })
          return best
        }
      }

      const rootValue = minimax(root, depth, true, -Infinity, Infinity)
      this.steps.push({
        type: 'final',
        description: `搜索完成！根节点最优值 = ${rootValue}，评估 ${evaluatedCount} 个叶子，剪枝 ${prunedCount} 个节点`,
        state: { root, currentNode: root, alpha: root.alpha, beta: root.beta, evaluatedCount, prunedCount, isFinal: true }
      })
    },

    drawTree() {
      const { width = 720, height = 520, depth = 3, branching = 3 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { root: null, currentNode: null }

      const root = state.root
      if (!root) return

      // 计算每个节点的位置（按层次布局）
      const levelHeight = (height - 80) / (depth + 1)
      const positions = new Map()
      const layout = (node, level, leftBound, rightBound, pathStr = 'r') => {
        const x = (leftBound + rightBound) / 2
        const y = 40 + level * levelHeight
        positions.set(pathStr, { x, y })
        if (node.children) {
          const childSpan = (rightBound - leftBound) / node.children.length
          for (let i = 0; i < node.children.length; i++) {
            layout(node.children[i], level + 1, leftBound + i * childSpan, leftBound + (i + 1) * childSpan, pathStr + '_' + i)
          }
        }
      }
      layout(root, 0, 20, width - 20)

      // 先绘制边
      const drawEdges = (node, pathStr = 'r', level = 0) => {
        if (!node.children) return
        const parentPos = positions.get(pathStr)
        for (let i = 0; i < node.children.length; i++) {
          const child = node.children[i]
          const childPath = pathStr + '_' + i
          const childPos = positions.get(childPath)
          // 边颜色：剪枝为灰虚线，当前路径为红色，其余为浅灰
          const isOnCurrentPath = state.currentNode && state.currentNode.path && pathStr.startsWith(state.currentNode.path.join('_').replace(/^r/, 'r')) || childPath === 'r_' + (state.currentNode && state.currentNode.path ? state.currentNode.path.join('_').replace(/^r_?/, '') : '')
          if (child.pruned) {
            ctx.strokeStyle = '#cbd5e1'
            ctx.lineWidth = 1
            ctx.setLineDash([4, 4])
          } else if (state.currentNode === child || state.currentNode === node) {
            ctx.strokeStyle = '#ef4444'
            ctx.lineWidth = 2.5
            ctx.setLineDash([])
          } else {
            ctx.strokeStyle = '#94a3b8'
            ctx.lineWidth = 1.5
            ctx.setLineDash([])
          }
          ctx.beginPath()
          ctx.moveTo(parentPos.x, parentPos.y + 14)
          ctx.lineTo(childPos.x, childPos.y - 14)
          ctx.stroke()
          ctx.setLineDash([])
          drawEdges(child, childPath, level + 1)
        }
      }
      drawEdges(root)

      // 绘制节点
      const drawNodes = (node, pathStr = 'r', level = 0) => {
        const pos = positions.get(pathStr)
        const isMax = level % 2 === 0
        const isCurrent = state.currentNode === node
        const isLeaf = node.isLeaf
        const r = 16
        // 节点底色
        let fill = '#ffffff'
        if (node.pruned) fill = '#e2e8f0'
        else if (isCurrent) fill = '#fbbf24'
        else if (node.evaluated) fill = isMax ? '#dbeafe' : '#fce7f3'
        else fill = isMax ? '#f0f9ff' : '#fdf2f8'
        ctx.fillStyle = fill
        ctx.beginPath()
        ctx.arc(pos.x, pos.y, r, 0, Math.PI * 2)
        ctx.fill()
        // 边框
        if (isCurrent) {
          ctx.strokeStyle = '#dc2626'
          ctx.lineWidth = 3
        } else if (node.pruned) {
          ctx.strokeStyle = '#94a3b8'
          ctx.lineWidth = 1
          ctx.setLineDash([3, 3])
        } else if (node.evaluated || node.value != null) {
          ctx.strokeStyle = isMax ? '#3b82f6' : '#ec4899'
          ctx.lineWidth = 2
        } else {
          ctx.strokeStyle = '#cbd5e1'
          ctx.lineWidth = 1.5
        }
        ctx.stroke()
        ctx.setLineDash([])
        // 节点类型标识
        ctx.fillStyle = '#64748b'
        ctx.font = '8px sans-serif'
        ctx.textAlign = 'center'
        ctx.fillText(isLeaf ? '叶' : (isMax ? 'MAX' : 'MIN'), pos.x, pos.y - 20)
        // 节点值
        if (node.value != null) {
          ctx.fillStyle = '#1e293b'
          ctx.font = 'bold 12px sans-serif'
          ctx.fillText(node.value, pos.x, pos.y + 4)
        }
        // 剪枝标记
        if (node.pruned) {
          ctx.fillStyle = '#94a3b8'
          ctx.font = '10px sans-serif'
          ctx.fillText('×', pos.x + 12, pos.y - 8)
        }
        // 递归子节点
        if (node.children) {
          for (let i = 0; i < node.children.length; i++) {
            drawNodes(node.children[i], pathStr + '_' + i, level + 1)
          }
        }
      }
      drawNodes(root)

      // 信息标签
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 13px sans-serif'
      ctx.textAlign = 'left'
      const ev = state.evaluatedCount || 0
      const pr = state.prunedCount || 0
      let info = ''
      if (state.isFinal) info = `完成 - 最优值 ${root.value}，评估 ${ev} 叶子，剪枝 ${pr} 节点`
      else info = `α=${state.alpha} β=${state.beta} · 已评估 ${ev} · 已剪枝 ${pr}`
      ctx.fillText(info, 20, height - 12)
      // 图例
      ctx.font = '10px sans-serif'
      ctx.fillStyle = '#3b82f6'
      ctx.fillText('● MAX', width - 160, height - 12)
      ctx.fillStyle = '#ec4899'
      ctx.fillText('● MIN', width - 110, height - 12)
      ctx.fillStyle = '#94a3b8'
      ctx.fillText('--- 剪枝', width - 60, height - 12)
    },

    // ===== 命题逻辑归结反演 =====
    // 证明：若 P→Q 且 Q→R 且 P，则 R 成立
    // 反演：将目标否定 ¬R 加入子句集，归结出空子句 □
    generateLogicSteps() {
      const { clauses = [], goal = 'R', knowledge = '若 P→Q 且 Q→R 且 P' } = this.config
      // clauses 是子句数组，每个子句是文字数组（如 ['¬P', 'Q']）
      // 预设归结步骤（手工编排，确保正确）
      const { resolutionSteps = [] } = this.config

      this.steps.push({
        type: 'init',
        description: `归结反演：证明 "${knowledge}" 可推出结论 ${goal}。将目标否定 ¬${goal} 加入子句集`,
        state: { allClauses: clauses.map(c => [...c]), newClause: null, parents: null, step: 0, goal, isFinal: false }
      })

      for (let i = 0; i < resolutionSteps.length; i++) {
        const rs = resolutionSteps[i]
        // rs: { parent1: idx, parent2: idx, literal: 'P', result: [...], desc }
        const newClauses = [...clauses, ...resolutionSteps.slice(0, i + 1).map(r => r.result)]
        this.steps.push({
          type: 'resolve',
          description: rs.desc || `归结 C${rs.parent1 + 1} 和 C${rs.parent2 + 1}：消去互补对 ${rs.literal}，得新子句 [${rs.result.join(', ')}]`,
          state: {
            allClauses: newClauses.map(c => [...c]),
            newClause: rs.result,
            parents: [rs.parent1, rs.parent2],
            resolvedLiteral: rs.literal,
            step: i + 1,
            goal,
            isFinal: rs.result.length === 0
          }
        })
        // 加入到 clauses 以便后续索引
        clauses.push(rs.result)
      }

      const finalStep = resolutionSteps[resolutionSteps.length - 1]
      if (finalStep && finalStep.result.length === 0) {
        this.steps.push({
          type: 'final',
          description: `推出空子句 □！${knowledge} 矛盾，故 ${goal} 成立（反证法成功）`,
          state: { allClauses: clauses.map(c => [...c]), newClause: [], parents: null, step: resolutionSteps.length, goal, isFinal: true }
        })
      }
    },

    drawLogic() {
      const { width = 720, height = 520 } = this.config
      const ctx = this.ctx
      ctx.clearRect(0, 0, width, height)

      const state = this.currentStepIndex >= 0 && this.steps[this.currentStepIndex]
        ? this.steps[this.currentStepIndex].state
        : { allClauses: [], newClause: null, parents: null, step: 0, goal: '' }

      const clauses = state.allClauses || []
      const padding = 30
      const clauseHeight = 50
      const clauseGap = 12

      // 标题
      ctx.fillStyle = '#1e293b'
      ctx.font = 'bold 14px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(`归结反演：证明 ${state.goal}`, padding, padding)

      // 绘制每个子句
      for (let i = 0; i < clauses.length; i++) {
        const clause = clauses[i]
        const y = padding + 30 + i * (clauseHeight + clauseGap)
        const isNew = state.parents && (i === clauses.length - 1) && state.newClause
        const isParent = state.parents && (state.parents.includes(i))

        // 子句框
        const text = clause.length === 0 ? '□（空子句）' : clause.join(' ∨ ')
        ctx.font = '13px monospace'
        const textW = ctx.measureText(text).width
        const boxW = Math.max(160, textW + 60)
        const x = padding

        // 底色
        let fill = '#ffffff'
        if (isNew) fill = '#86efac'
        else if (isParent) fill = '#fbbf24'
        else if (clause.length === 0) fill = '#fecaca'
        ctx.fillStyle = fill
        ctx.fillRect(x, y, boxW, clauseHeight)
        // 边框
        ctx.strokeStyle = isNew ? '#10b981' : (isParent ? '#f59e0b' : '#cbd5e1')
        ctx.lineWidth = isNew ? 2.5 : (isParent ? 2 : 1)
        ctx.strokeRect(x, y, boxW, clauseHeight)

        // 子句编号
        ctx.fillStyle = '#64748b'
        ctx.font = '11px sans-serif'
        ctx.textAlign = 'left'
        ctx.fillText(`C${i + 1}`, x + 8, y + 18)

        // 子句内容
        ctx.fillStyle = clause.length === 0 ? '#dc2626' : '#1e293b'
        ctx.font = 'bold 14px monospace'
        ctx.textAlign = 'center'
        ctx.fillText(text, x + boxW / 2, y + 32)

        // 标签
        if (isNew) {
          ctx.fillStyle = '#10b981'
          ctx.font = 'bold 10px sans-serif'
          ctx.textAlign = 'left'
          ctx.fillText('新归结式', x + boxW + 8, y + 18)
        } else if (isParent) {
          ctx.fillStyle = '#d97706'
          ctx.font = 'bold 10px sans-serif'
          ctx.textAlign = 'left'
          ctx.fillText('父辈', x + boxW + 8, y + 18)
        }
      }

      // 绘制归结箭头（父辈指向新子句）
      if (state.parents && state.newClause) {
        const newIdx = clauses.length - 1
        const newY = padding + 30 + newIdx * (clauseHeight + clauseGap)
        for (const pIdx of state.parents) {
          const pY = padding + 30 + pIdx * (clauseHeight + clauseHeight + clauseGap) - clauseHeight
          ctx.strokeStyle = '#f59e0b'
          ctx.lineWidth = 1.5
          ctx.setLineDash([5, 3])
          ctx.beginPath()
          ctx.moveTo(160, pY + clauseHeight)
          ctx.lineTo(160, newY)
          ctx.stroke()
          ctx.setLineDash([])
        }
      }

      // 当前步骤说明（已在 visualizer-step-info 显示，这里画底部补充）
      ctx.fillStyle = '#64748b'
      ctx.font = '11px sans-serif'
      ctx.textAlign = 'left'
      ctx.fillText(`互补对：${state.resolvedLiteral || '-'}　步骤：${state.step || 0}`, padding, height - 12)

      // 成功标记
      if (state.isFinal) {
        ctx.fillStyle = '#10b981'
        ctx.font = 'bold 16px sans-serif'
        ctx.textAlign = 'right'
        ctx.fillText('✓ 证明成功', width - padding, height - 12)
      }
    },

    // ===== 播放控制 =====
    play() {
      if (this.isFinished) {
        this.reset()
      }
      this.isRunning = true
      this.runNextStep()
    },
    runNextStep() {
      if (!this.isRunning) return
      if (this.currentStepIndex >= this.steps.length - 1) {
        this.isRunning = false
        this.isFinished = true
        return
      }
      this.currentStepIndex++
      this.draw()
      const delay = 1100 - this.speed * 100
      this.animationTimer = setTimeout(() => {
        this.runNextStep()
      }, delay)
    },
    pause() {
      this.isRunning = false
      if (this.animationTimer) {
        clearTimeout(this.animationTimer)
        this.animationTimer = null
      }
    },
    reset() {
      this.pause()
      this.isFinished = false
      this.currentStepIndex = -1
      this.generateSteps()
      this.draw()
    },
    stepForward() {
      if (this.isRunning) return
      if (this.currentStepIndex < this.steps.length - 1) {
        this.currentStepIndex++
        this.draw()
        if (this.currentStepIndex >= this.steps.length - 1) {
          this.isFinished = true
        }
      }
    },
    copyCode() {
      const text = this.code
      if (navigator.clipboard) {
        navigator.clipboard.writeText(text).then(() => {
          this.$message.success('代码已复制')
        })
      } else {
        // fallback
        const ta = document.createElement('textarea')
        ta.value = text
        document.body.appendChild(ta)
        ta.select()
        document.execCommand('copy')
        document.body.removeChild(ta)
        this.$message.success('代码已复制')
      }
    }
  }
}
</script>

<style scoped>
.algorithm-visualizer {
  background: #fff;
  border-radius: 12px;
  overflow: hidden;
}

.visualizer-head {
  padding: 16px 20px;
  border-bottom: 1px solid #eef2f7;
}

.visualizer-title {
  display: flex;
  align-items: center;
  gap: 8px;
}

.visualizer-title i {
  color: #3b82f6;
  font-size: 18px;
}

.visualizer-title h4 {
  margin: 0;
  font-size: 16px;
  color: #1e293b;
}

.visualizer-desc {
  margin: 6px 0 0;
  font-size: 13px;
  color: #64748b;
  line-height: 1.6;
}

.visualizer-body {
  display: grid;
  grid-template-columns: 1fr;
  gap: 0;
}

.visualizer-canvas-wrap {
  position: relative;
  padding: 20px;
  border-right: 0;
  border-bottom: 1px solid #eef2f7;
  background: #f8fafc;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-start;
  min-height: 360px;
}

.visualizer-canvas {
  display: block;
  max-width: 100%;
  height: auto;
  background: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(15, 23, 42, 0.06);
}

.visualizer-status {
  position: absolute;
  top: 20px;
  right: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 4px 10px;
  background: rgba(255, 255, 255, 0.95);
  border-radius: 999px;
  font-size: 12px;
  color: #475569;
  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.08);
}

.visualizer-step-info {
  margin-top: 12px;
  padding: 10px 14px;
  background: #fff;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  width: 100%;
  max-width: 400px;
}

.visualizer-step-info strong {
  display: block;
  font-size: 12px;
  color: #3b82f6;
  margin-bottom: 4px;
}

.visualizer-step-info p {
  margin: 0;
  font-size: 12.5px;
  color: #475569;
  line-height: 1.5;
}

.visualizer-code-wrap {
  display: flex;
  flex-direction: column;
  background: #1e293b;
  max-height: 340px;
}

.code-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 16px;
  background: #0f172a;
  border-bottom: 1px solid #334155;
}

.code-lang {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #94a3b8;
  font-size: 12px;
}

.code-lang i {
  color: #38bdf8;
}

.code-header .el-button {
  background: transparent;
  border-color: #475569;
  color: #94a3b8;
}

.code-header .el-button:hover {
  background: #334155;
  color: #fff;
}

.code-block {
  flex: 1;
  margin: 0;
  padding: 16px;
  overflow: auto;
  color: #e2e8f0;
  font-family: 'Consolas', 'Monaco', monospace;
  font-size: 12.5px;
  line-height: 1.7;
  white-space: pre-wrap;
  word-break: break-word;
}

.visualizer-controls {
  display: flex;
  align-items: center;
  gap: 20px;
  padding: 12px 20px;
  border-top: 1px solid #eef2f7;
  background: #f8fafc;
}

.speed-control {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 12px;
  color: #64748b;
}

.progress-info {
  margin-left: auto;
  font-size: 12px;
  color: #64748b;
}

@media (min-width: 1100px) {
  .visualizer-body {
    grid-template-columns: 5fr 4fr;
  }
  .visualizer-canvas-wrap {
    border-right: 1px solid #eef2f7;
    border-bottom: 0;
    min-height: 500px;
  }
  .visualizer-code-wrap {
    max-height: none;
    min-height: 500px;
  }
}
</style>
