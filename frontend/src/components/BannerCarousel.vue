<template>
  <section
    class="banner-carousel"
    :class="{ 'is-empty': !loading && banners.length === 0 }"
    :style="carouselStyle"
    tabindex="0"
    @mouseenter="pause"
    @mouseleave="resume"
    @keydown.left.prevent="prev"
    @keydown.right.prevent="next"
    @touchstart.passive="handleTouchStart"
    @touchend.passive="handleTouchEnd"
  >
    <div v-if="loading" class="banner-skeleton">
      <div></div>
      <span></span>
      <strong></strong>
      <p></p>
    </div>

    <div v-else-if="banners.length === 0" class="banner-empty">
      <i class="el-icon-lock"></i>
      <strong>AI Safety & Ethics</strong>
      <span>{{ error ? 'Banner content is temporarily unavailable.' : 'No banner content configured.' }}</span>
    </div>

    <template v-else>
      <div v-if="!activeBanner.imageUrl && !activeBanner.image" class="banner-backdrop" :style="activePreviewStyle"></div>
      <div v-if="!activeBanner.imageUrl && !activeBanner.image" class="banner-backdrop-mask"></div>

      <div class="banner-stage" :class="{ 'single-slide': !showControls }">
        <button
          v-if="showControls"
          class="banner-preview preview-prev"
          type="button"
          aria-label="Previous preview"
          @click.stop="prev"
        >
          <div class="banner-preview-card" :style="prevPreviewStyle"></div>
        </button>

        <transition :name="transitionName" mode="out-in">
          <div :key="activeBanner.bannerId || currentIndex" class="banner-main-card">
            <BannerItem :banner="activeBanner" :media-only="mediaOnly" @select="openBanner" />
          </div>
        </transition>

        <button
          v-if="showControls"
          class="banner-preview preview-next"
          type="button"
          aria-label="Next preview"
          @click.stop="next"
        >
          <div class="banner-preview-card" :style="nextPreviewStyle"></div>
        </button>
      </div>

      <button v-if="showControls" class="banner-arrow prev" type="button" aria-label="Previous banner" @click.stop="prev">
        <i class="el-icon-arrow-left"></i>
      </button>
      <button v-if="showControls" class="banner-arrow next" type="button" aria-label="Next banner" @click.stop="next">
        <i class="el-icon-arrow-right"></i>
      </button>

      <div v-if="showControls" class="banner-dots">
        <button
          v-for="(banner, index) in banners"
          :key="banner.bannerId || index"
          type="button"
          :class="{ active: index === currentIndex }"
          :aria-label="`Go to banner ${index + 1}`"
          @click.stop="goTo(index)"
        ></button>
      </div>
    </template>
  </section>
</template>

<script>
import BannerItem from './BannerItem.vue'
import { getBanners } from '@/api/ethics'
import { getSwipeDirection, normalizeIndex, shouldMoveBySwipe } from '@/hooks/useCarousel'

// 浣跨敤绾?CSS 娓叉煋杞挱鍥撅紝涓嶅啀渚濊禆澶栭儴 SVG 鍥剧墖

export default {
  name: 'BannerCarousel',
  components: { BannerItem },
  props: {
    interval: {
      type: Number,
      default: 4000
    },
    height: {
      type: [Number, String],
      default: 360
    },
    autoplay: {
      type: Boolean,
      default: true
    },
    transitionDuration: {
      type: Number,
      default: 420
    },
    transitionName: {
      type: String,
      default: 'banner-fade'
    },
    mediaOnly: {
      type: Boolean,
      default: false
    }
  },
  data() {
    return {
      banners: [],
      loading: false,
      error: null,
      currentIndex: 0,
      timer: null,
      paused: false,
      touchStartX: 0
    }
  },
  computed: {
    activeBanner() {
      return this.ensureBannerImage(this.banners[this.currentIndex] || {})
    },
    prevBanner() {
      if (!this.banners.length) return {}
      return this.ensureBannerImage(this.banners[normalizeIndex(this.currentIndex - 1, this.banners.length)] || {})
    },
    nextBanner() {
      if (!this.banners.length) return {}
      return this.ensureBannerImage(this.banners[normalizeIndex(this.currentIndex + 1, this.banners.length)] || {})
    },
    showControls() {
      return this.banners.length > 1
    },
    carouselStyle() {
      const height = typeof this.height === 'number' ? `${this.height}px` : this.height
      return {
        height,
        '--banner-transition-duration': `${this.transitionDuration}ms`
      }
    },
    activePreviewStyle() {
      return this.getPreviewStyle(this.activeBanner)
    },
    prevPreviewStyle() {
      return this.getPreviewStyle(this.prevBanner)
    },
    nextPreviewStyle() {
      return this.getPreviewStyle(this.nextBanner)
    }
  },
  watch: {
    banners() {
      this.currentIndex = normalizeIndex(this.currentIndex, this.banners.length)
      this.restart()
    },
    interval() {
      this.restart()
    },
    autoplay() {
      this.restart()
    }
  },
  mounted() {
    this.loadBanners()
  },
  beforeDestroy() {
    this.stop()
  },
  methods: {
    async loadBanners(force = false) {
      this.loading = true
      this.error = null
      try {
        this.banners = this.getDefaultBanners()
      } catch (error) {
        this.error = error
        this.banners = this.getDefaultBanners()
      } finally {
        this.loading = false
      }
    },
    getDefaultBanners() {
      return [
        {
          bannerId: 'local-cyber-security',
          title: '\u89c4\u8303AI\u7f51\u7edc\u8fd0\u884c\u00b7\u300a\u7f51\u7edc\u5b89\u5168\u6cd5\u300b',
          subtitle: '\u660e\u786eAI\u5e73\u53f0\u4e3b\u4f53\u5b89\u5168\u8d23\u4efb\uff0c\u62b5\u5fa1\u7b97\u6cd5\u653b\u51fb\u3001\u7f51\u7edc\u8c23\u8a00\u548c\u8fdd\u89c4\u5f15\u6d41\u98ce\u9669',
          linkUrl: '/law/cyber-security',
          imageUrl: '/images/banner-cyber-security.png'
        },
        {
          bannerId: 'local-data-security',
          title: '\u7b51\u7262\u6570\u636e\u5b89\u5168\u9632\u7ebf\u00b7\u300a\u6570\u636e\u5b89\u5168\u6cd5\u300b',
          subtitle: '\u805a\u7126\u6570\u636e\u5206\u7ea7\u5206\u7c7b\u4e0e\u91cd\u8981\u6570\u636e\u4fdd\u62a4\uff0c\u5efa\u7acbAI\u6570\u636e\u4f7f\u7528\u7684\u5408\u89c4\u5e95\u7ebf',
          linkUrl: '/law/data-security',
          imageUrl: '/images/banner-data-security.png'
        },
        {
          bannerId: 'local-privacy',
          title: '\u5b88\u62a4\u7528\u6237\u9690\u79c1\u6743\u76ca\u00b7\u300a\u4e2a\u4eba\u4fe1\u606f\u4fdd\u62a4\u6cd5\u300b',
          subtitle: '\u7ea6\u675f\u4eba\u8138\u91c7\u96c6\u3001\u7b97\u6cd5\u753b\u50cf\u4e0e\u81ea\u52a8\u5316\u51b3\u7b56\uff0c\u4fdd\u969c\u77e5\u60c5\u540c\u610f\u548c\u4e2a\u4eba\u6743\u76ca',
          linkUrl: '/law/privacy',
          imageUrl: '/images/banner-privacy.png'
        },
        {
          bannerId: 'local-copyright',
          title: '\u754c\u5b9aAI\u521b\u4f5c\u6743\u5c5e\u00b7\u300a\u8457\u4f5c\u6743\u6cd5\u300b',
          subtitle: '\u89c4\u8303\u6a21\u578b\u8bad\u7ec3\u7d20\u6750\u6388\u6743\uff0c\u660e\u786eAI\u56fe\u6587\u3001\u4ee3\u7801\u751f\u6210\u4f5c\u54c1\u7684\u7248\u6743\u8fb9\u754c',
          linkUrl: '/law/copyright',
          imageUrl: '/images/banner-copyright.png'
        }
      ]
    },
    start() {
      this.stop()
      if (!this.autoplay || this.paused || this.banners.length <= 1) return
      this.timer = window.setInterval(this.next, Math.max(3000, Math.min(this.interval, 5000)))
    },
    stop() {
      if (this.timer) {
        window.clearInterval(this.timer)
        this.timer = null
      }
    },
    restart() {
      this.stop()
      this.$nextTick(this.start)
    },
    pause() {
      this.paused = true
      this.stop()
    },
    resume() {
      this.paused = false
      this.start()
    },
    prev() {
      if (this.banners.length <= 1) return
      this.currentIndex = normalizeIndex(this.currentIndex - 1, this.banners.length)
      this.restart()
    },
    next() {
      if (this.banners.length <= 1) return
      this.currentIndex = normalizeIndex(this.currentIndex + 1, this.banners.length)
      this.restart()
    },
    goTo(index) {
      this.currentIndex = normalizeIndex(index, this.banners.length)
      this.restart()
    },
    resolveBannerRoute(banner) {
      if (!banner || !banner.linkUrl) return null
      const linkUrl = String(banner.linkUrl).trim()
      if (!linkUrl) return null
      if (/^https?:\/\//i.test(linkUrl)) {
        return { type: 'external', value: linkUrl }
      }
      if (linkUrl.startsWith('/ppt/')) {
        return { type: 'internal', value: this.resolvePptBannerRoute(banner, linkUrl) }
      }
      return { type: 'internal', value: linkUrl }
    },
    resolvePptBannerRoute(banner, linkUrl) {
      const bannerText = `${banner.title || ''} ${banner.subtitle || ''} ${linkUrl}`.toLowerCase()
      if (/缃戠粶瀹夊叏/.test(bannerText)) return '/law/cyber-security'
      if (/鏁版嵁瀹夊叏/.test(bannerText)) return '/law/data-security'
      if (/涓汉淇℃伅|闅愮/.test(bannerText)) return '/law/privacy'
      if (/钁椾綔鏉億鐗堟潈/.test(bannerText)) return '/law/copyright'
      return '/ability/6'
    },
    openBanner(banner) {
      const target = this.resolveBannerRoute(banner)
      if (!target || !target.value) return
      if (target.type === 'external') {
        window.open(target.value, '_blank', 'noopener,noreferrer')
        return
      }
      this.$router.push(target.value)
    },
    handleTouchStart(event) {
      this.touchStartX = event.changedTouches[0].clientX
    },
    handleTouchEnd(event) {
      const endX = event.changedTouches[0].clientX
      if (!shouldMoveBySwipe(this.touchStartX, endX)) return
      if (getSwipeDirection(this.touchStartX, endX) === 'next') {
        this.next()
      } else {
        this.prev()
      }
    },
    ensureBannerImage(banner) {
      if (!banner) return {}
      return banner
    },
    resolveBannerKey(banner) {
      const text = `${banner && banner.title ? banner.title : ''} ${banner && banner.subtitle ? banner.subtitle : ''}`
      if (/鏁版嵁瀹夊叏/.test(text)) return 'data'
      if (/涓汉淇℃伅|闅愮/.test(text)) return 'privacy'
      if (/钁椾綔鏉億鐗堟潈/.test(text)) return 'copyright'
      return 'cyber'
    },
    getPreviewStyle(banner) {
      const imageUrl = banner && (banner.imageUrl || banner.image)
      if (imageUrl) {
        return { backgroundImage: `url(${imageUrl})`, backgroundSize: 'cover', backgroundPosition: 'center', backgroundRepeat: 'no-repeat' }
      }
      const gradients = {
        cyber: 'linear-gradient(135deg, #93c5fd 0%, #bfdbfe 50%, #e0f2fe 100%)',
        data: 'linear-gradient(135deg, #86efac 0%, #bbf7d0 50%, #ecfdf5 100%)',
        privacy: 'linear-gradient(135deg, #c4b5fd 0%, #ddd6fe 50%, #f5f3ff 100%)',
        copyright: 'linear-gradient(135deg, #fdba74 0%, #fed7aa 50%, #fff7ed 100%)'
      }
      return { background: gradients[this.resolveBannerKey(banner)] || gradients.cyber }
    }
  }
}
</script>

<style scoped>
.banner-carousel {
  position: relative;
  width: 100%;
  overflow: hidden;
  border-radius: 18px;
  background: transparent;
  box-shadow: 0 18px 42px rgba(15, 23, 42, 0.14);
  outline: none;
}

.banner-backdrop,
.banner-backdrop-mask {
  position: absolute;
  inset: 0;
}

.banner-backdrop {
  background-size: cover;
  background-position: center;
  filter: blur(18px) saturate(1.08);
  transform: scale(1.08);
  opacity: 0.72;
}

.banner-backdrop-mask {
  background:
    radial-gradient(circle at center, rgba(255, 255, 255, 0.2), transparent 58%),
    linear-gradient(90deg, rgba(241, 245, 249, 0.65) 0%, rgba(241, 245, 249, 0.15) 22%, rgba(241, 245, 249, 0.15) 78%, rgba(241, 245, 249, 0.65) 100%);
}

.banner-stage {
  position: relative;
  z-index: 1;
  display: block;
  height: 100%;
  padding: 0;
}

.banner-stage.single-slide {
  padding: 0;
}

.banner-main-card {
  position: relative;
  z-index: 2;
  width: 100%;
  max-width: none;
  height: 100%;
  max-height: 100%;
  border-radius: inherit;
  box-shadow: none;
}

.banner-preview {
  display: none;
}

.banner-preview-card {
  width: 100%;
  height: 100%;
  border-radius: 24px;
  background-size: cover;
  background-position: center;
  box-shadow: 0 18px 42px rgba(3, 7, 18, 0.24);
  opacity: 0.46;
  filter: blur(1px) saturate(0.92);
  transform: scale(0.94);
  transition: transform 0.25s ease, opacity 0.25s ease, filter 0.25s ease;
}

.banner-preview:hover .banner-preview-card {
  opacity: 0.68;
  filter: blur(0);
  transform: scale(0.97);
}

.banner-skeleton,
.banner-empty {
  position: relative;
  z-index: 1;
  height: 100%;
  border-radius: inherit;
}

.banner-skeleton {
  padding: 28px;
  background: linear-gradient(110deg, #f3f4f6 8%, #fff7ed 18%, #f3f4f6 33%);
  background-size: 200% 100%;
  animation: banner-loading 1.2s linear infinite;
}

.banner-skeleton div,
.banner-skeleton span,
.banner-skeleton strong,
.banner-skeleton p {
  display: block;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.7);
}

.banner-skeleton div {
  width: 116px;
  height: 28px;
  margin-bottom: 96px;
}

.banner-skeleton span {
  width: 54%;
  height: 28px;
  margin-bottom: 18px;
}

.banner-skeleton strong {
  width: 72%;
  height: 38px;
  margin-bottom: 18px;
}

.banner-skeleton p {
  width: 46%;
  height: 18px;
}

.banner-empty {
  display: grid;
  place-items: center;
  align-content: center;
  gap: 10px;
  padding: 28px;
  background:
    radial-gradient(circle at 22% 20%, rgba(245, 158, 11, 0.2), transparent 30%),
    linear-gradient(135deg, #fff7ed 0%, #fff 100%);
  color: #991b1b;
  text-align: center;
}

.banner-empty i {
  font-size: 42px;
}

.banner-empty strong {
  color: #1f2d3d;
  font-size: 22px;
}

.banner-empty span {
  color: #64748b;
}

.banner-arrow {
  position: absolute;
  top: 50%;
  z-index: 3;
  display: grid;
  place-items: center;
  width: 46px;
  height: 46px;
  margin-top: 0;
  border: 1px solid rgba(255, 255, 255, 0.34);
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.16);
  color: #fff;
  cursor: pointer;
  transform: translateY(-50%);
  transition: background 0.2s ease, transform 0.2s ease, border-color 0.2s ease;
  backdrop-filter: blur(10px);
}

.banner-arrow:hover {
  background: rgba(255, 255, 255, 0.26);
  border-color: rgba(255, 255, 255, 0.56);
  transform: translateY(-50%) scale(1.05);
}

.banner-arrow i {
  font-size: 24px;
  font-weight: 700;
}

.banner-arrow.prev {
  left: 18px;
}

.banner-arrow.next {
  right: 18px;
}

.banner-dots {
  position: absolute;
  left: 0;
  right: 0;
  bottom: 18px;
  z-index: 3;
  display: flex;
  justify-content: center;
  gap: 8px;
}

.banner-dots button {
  width: 10px;
  height: 10px;
  padding: 0;
  border: 0;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.5);
  cursor: pointer;
  transition: width 0.2s ease, background 0.2s ease, transform 0.2s ease;
}

.banner-dots button:hover {
  transform: scale(1.1);
}

.banner-dots button.active {
  width: 30px;
  background: #fff;
}

.banner-fade-enter-active,
.banner-fade-leave-active {
  transition: opacity var(--banner-transition-duration) ease, transform var(--banner-transition-duration) ease;
}

.banner-fade-enter,
.banner-fade-leave-to {
  opacity: 0;
  transform: translateY(10px) scale(0.985);
}

@keyframes banner-loading {
  to {
    background-position-x: -200%;
  }
}

@media (max-width: 1280px) {
  .banner-stage {
    padding: 0;
  }
}

@media (max-width: 960px) {
  .banner-stage {
    padding: 0;
  }

  .banner-main-card {
    width: 100%;
  }

  .banner-preview {
    width: 10%;
    min-width: 72px;
  }

  .banner-arrow {
    width: 44px;
    height: 44px;
  }

  .banner-arrow.prev {
    left: 12px;
  }

  .banner-arrow.next {
    right: 12px;
  }
}

@media (max-width: 720px) {
  .banner-stage,
  .banner-stage.single-slide {
    padding: 12px 44px 36px;
  }

  .banner-main-card {
    width: 100%;
  }

  .banner-preview {
    display: none;
  }

  .banner-arrow {
    width: 36px;
    height: 36px;
    margin-top: -10px;
  }

  .banner-arrow i {
    font-size: 18px;
  }

  .banner-dots {
    bottom: 10px;
  }
}
</style>

