<template>
  <div class="ability-knowledge-graph" ref="graphContainer">
    <div class="graph-canvas" ref="chart"></div>
    <!-- 图例 -->
    <div class="graph-legend" v-if="legend.length">
      <span
        v-for="item in legend"
        :key="item.name"
        class="legend-item"
        @click="toggleHighlight(item.name)"
      >
        <i class="legend-dot" :style="{ background: item.color }"></i>
        {{ item.name }}
      </span>
    </div>
  </div>
</template>

<script>
import * as echarts from 'echarts'

export default {
  name: 'AbilityKnowledgeGraph',
  props: {
    // 节点数据：[{ id, name, category, value?, description? }]
    nodes: {
      type: Array,
      required: true
    },
    // 连线数据：[{ source, target }]
    links: {
      type: Array,
      required: true
    },
    // 分类配置：[{ name, color }]，index 与节点 category 对应
    categories: {
      type: Array,
      required: true
    },
    // 中心节点大小
    centerSize: {
      type: Number,
      default: 90
    },
    // 一级节点大小
    primarySize: {
      type: Number,
      default: 55
    },
    // 二级及以下节点大小
    leafSize: {
      type: Number,
      default: 32
    },
    // 是否允许缩放拖拽
    enableZoom: {
      type: Boolean,
      default: true
    },
    // 布局模式：'force' | 'manual'
    // force：力导向自动布局；manual：使用节点自带的 x/y 坐标，左右横向展开
    layout: {
      type: String,
      default: 'force'
    },
    // 力导向参数
    repulsion: {
      type: Number,
      default: 800
    },
    edgeLength: {
      type: Array,
      default: () => [80, 150]
    },
    // 坐标缩放：manual 模式下把数据坐标映射到画布像素
    manualZoom: {
      type: Number,
      default: 1
    }
  },
  data() {
    return {
      chart: null,
      highlightedCategory: null
    }
  },
  computed: {
    legend() {
      return this.categories
        .filter(c => c.name !== '中心')
        .map(c => ({ name: c.name, color: c.color }))
    },
    processedNodes() {
      const isForce = this.layout === 'force'
      return this.nodes.map(node => {
        let symbolSize = this.leafSize
        if (node.category === 0) symbolSize = this.centerSize
        else if (this.isPrimaryNode(node)) symbolSize = this.primarySize

        const isManual = !isForce && (this.layout === 'manual' || (node.x != null && node.y != null))
        const isPrimary = this.isPrimaryNode(node)
        const position = node.category === 0 ? 'inside' : 'right'
        const offset = node.labelOffset || [10, 0]

        // 节点配色：从分类取色，加入柔光阴影与白色描边
        const cat = this.categories[node.category] || {}
        const nodeColor = cat.color || '#7aa7d1'
        const shadowAlpha = node.category === 0 ? 0.38 : isPrimary ? 0.28 : 0.2
        const shadowBlur = node.category === 0 ? 26 : isPrimary ? 16 : 10

        // 标签：中心白字粗体，一级深灰加粗，二级浅灰常规
        let labelColor, labelWeight, labelSize
        if (node.category === 0) {
          labelColor = '#ffffff'
          labelWeight = 'bold'
          labelSize = 14
        } else if (isPrimary) {
          labelColor = '#475569'
          labelWeight = 600
          labelSize = 12
        } else {
          labelColor = '#64748b'
          labelWeight = 400
          labelSize = 11
        }

        const nodeData = {
          ...node,
          symbolSize,
          // force 模式下中心节点锚定，其余节点自由漂浮；manual 模式全部固定
          fixed: isForce ? (node.category === 0) : isManual,
          itemStyle: {
            color: nodeColor,
            shadowBlur,
            shadowColor: this.hexToRgba(nodeColor, shadowAlpha),
            shadowOffsetX: 0,
            shadowOffsetY: 4,
            borderColor: 'rgba(255, 255, 255, 0.85)',
            borderWidth: node.category === 0 ? 3 : 2
          },
          label: {
            show: true,
            position,
            color: labelColor,
            fontWeight: labelWeight,
            fontSize: labelSize,
            offset
          }
        }

        // force 模式下把中心节点钉在原点，作为星系锚点
        if (isForce && node.category === 0) {
          nodeData.x = 0
          nodeData.y = 0
        }

        return nodeData
      })
    },
    isManualLayout() {
      return this.layout !== 'force' && (this.layout === 'manual' || (this.nodes.length && this.nodes[0].x != null))
    }
  },
  methods: {
    isPrimaryNode(node) {
      // 一级节点 = 与中心节点直接相连的节点
      return this.links.some(
        l =>
          (l.source === 'center' && l.target === node.id) ||
          (l.target === 'center' && l.source === node.id)
      )
    },
    // hex 转 rgba，用于生成同色系柔光阴影
    hexToRgba(hex, alpha) {
      if (!hex || hex[0] !== '#' || hex.length < 7) {
        return `rgba(122, 167, 209, ${alpha})`
      }
      const h = hex.replace('#', '')
      const r = parseInt(h.substring(0, 2), 16)
      const g = parseInt(h.substring(2, 4), 16)
      const b = parseInt(h.substring(4, 6), 16)
      return `rgba(${r}, ${g}, ${b}, ${alpha})`
    },
    initChart() {
      if (this.chart) {
        this.chart.dispose()
      }
      this.chart = echarts.init(this.$refs.chart)
      this.setOption()
      this.bindEvents()
    },
    setOption() {
      const isManual = this.isManualLayout
      const isForce = this.layout === 'force'
      const seriesBase = {
        type: 'graph',
        layout: isForce ? 'force' : (isManual ? 'none' : 'force'),
        data: this.processedNodes,
        links: this.links,
        categories: this.categories,
        roam: this.enableZoom,
        draggable: isForce || !isManual,
        label: {
          show: true
        },
        labelLayout: {
          hideOverlap: true
        },
        scaleLimit: {
          min: 0.4,
          max: 2
        },
        lineStyle: {
          color: 'source',
          curveness: 0.3,
          opacity: 0.32,
          width: 1
        },
        emphasis: {
          focus: 'adjacency',
          scale: 1.35,
          itemStyle: {
            shadowBlur: 28,
            shadowColor: 'rgba(61, 90, 128, 0.4)'
          },
          lineStyle: {
            width: 2,
            opacity: 0.85
          },
          label: {
            fontSize: 13
          }
        },
        select: {
          itemStyle: null
        }
      }

      if (isManual) {
        seriesBase.zoom = this.manualZoom
        seriesBase.center = ['50%', '50%']
      } else if (isForce) {
        // 慵懒力导向：弱斥力、弱引力、高摩擦，像漂浮的星系
        seriesBase.force = {
          initLayout: 'circular',
          repulsion: 420,
          gravity: 0.05,
          edgeLength: [120, 200],
          friction: 0.85,
          layoutAnimation: true
        }
        seriesBase.center = ['50%', '50%']
      } else {
        seriesBase.force = {
          repulsion: this.repulsion,
          edgeLength: this.edgeLength,
          gravity: 0.1
        }
      }

      const option = {
        tooltip: {
          formatter: params => {
            if (params.dataType === 'node') {
              const desc = params.data.description
              return desc
                ? `<b>${params.data.name}</b><br/>${desc}`
                : params.data.name
            }
            return ''
          }
        },
        series: [seriesBase]
      }
      this.chart.setOption(option)
    },
    bindEvents() {
      this.chart.on('click', params => {
        if (params.dataType === 'node') {
          this.$emit('node-click', params.data)
        }
      })
    },
    toggleHighlight(categoryName) {
      // 图例点击：高亮某一类节点
      const categoryIndex = this.categories.findIndex(c => c.name === categoryName)
      if (this.highlightedCategory === categoryIndex) {
        this.highlightedCategory = null
        this.chart.dispatchAction({ type: 'downplay' })
      } else {
        this.highlightedCategory = categoryIndex
        this.chart.dispatchAction({ type: 'highlight', seriesIndex: 0 })
        this.chart.dispatchAction({
          type: 'downplay',
          seriesIndex: 0
        })
        // 只高亮选中类别的节点
        this.processedNodes.forEach((node, idx) => {
          if (node.category === categoryIndex) {
            this.chart.dispatchAction({
              type: 'highlight',
              seriesIndex: 0,
              dataIndex: idx
            })
          } else {
            this.chart.dispatchAction({
              type: 'downplay',
              seriesIndex: 0,
              dataIndex: idx
            })
          }
        })
      }
    },
    handleResize() {
      if (this.chart) {
        this.chart.resize()
      }
    }
  },
  mounted() {
    this.initChart()
    window.addEventListener('resize', this.handleResize)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.handleResize)
    if (this.chart) {
      this.chart.dispose()
      this.chart = null
    }
  },
  watch: {
    nodes() {
      this.initChart()
    },
    links() {
      this.initChart()
    }
  }
}
</script>

<style scoped>
.ability-knowledge-graph {
  position: relative;
  width: 100%;
  height: 100%;
}

.graph-canvas {
  width: 100%;
  height: 100%;
  min-height: 380px;
}

.graph-legend {
  position: absolute;
  bottom: 12px;
  left: 12px;
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  padding: 10px 14px;
  background: rgba(255, 255, 255, 0.92);
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(15, 23, 42, 0.08);
  max-width: calc(100% - 24px);
}

.legend-item {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #475569;
  cursor: pointer;
  user-select: none;
  transition: opacity 0.2s;
}

.legend-item:hover {
  opacity: 0.7;
}

.legend-dot {
  display: inline-block;
  width: 10px;
  height: 10px;
  border-radius: 50%;
}
</style>
