<template>
  <button class="banner-item" :class="[illustrationClass, { 'has-image': bannerImage, 'media-only': mediaOnly }]" type="button" @click="$emit('select', banner)">
    <!-- 鍥剧墖鑳屾櫙 -->
    <img v-if="bannerImage" class="banner-image-bg" :src="bannerImage" :style="{ objectPosition: bgPosition, objectFit: bgFit }" />
    <div v-if="bannerImage" class="banner-image-overlay"></div>

    <!-- 鑳屾櫙瑁呴グ灞?-->
    <template v-if="!bannerImage">
      <div class="deco-grid"></div>
      <div class="deco-circles">
        <span></span><span></span><span></span><span></span>
      </div>
      <div class="deco-wave"></div>
      <div class="deco-dots">
        <span v-for="n in 12" :key="n"></span>
      </div>
      <div class="deco-glow"></div>
    </template>

    <div v-if="!mediaOnly" class="banner-content">
      <div class="banner-text">
        <div class="banner-badge">
          <i :class="badgeIcon"></i>
          <span>{{ badgeText }}</span>
        </div>
        <h3 class="banner-title">{{ banner.title }}</h3>
        <p class="banner-subtitle">{{ banner.subtitle }}</p>
        <span class="banner-hint">
          <i class="el-icon-right"></i>
          {{ hintText }}
        </span>
      </div>
      <div v-if="!bannerImage" class="banner-illustration" :class="illustrationClass">
        <div class="illustration-ring"></div>
        <div class="illustration-ring-inner"></div>
        <div class="illustration-pulse"></div>
        <div class="illustration-icons">
          <i :class="mainIcon"></i>
          <i :class="subIcon1"></i>
          <i :class="subIcon2"></i>
        </div>
        <div class="illustration-orbits">
          <span></span><span></span><span></span>
        </div>
      </div>
    </div>
    <div v-else class="banner-media-caption">
      <div class="banner-badge">
        <i :class="badgeIcon"></i>
        <span>{{ badgeText }}</span>
      </div>
      <h3 class="banner-title">{{ banner.title }}</h3>
      <p class="banner-subtitle">{{ banner.subtitle }}</p>
    </div>
  </button>
</template>

<script>
export default {
  name: 'BannerItem',
  props: {
    banner: {
      type: Object,
      required: true
    },
    mediaOnly: {
      type: Boolean,
      default: false
    }
  },
  computed: {
    bannerImage() {
      return this.banner.imageUrl || this.banner.image || ''
    },
    bannerKind() {
      const id = this.banner.bannerId || ''
      if (id.includes('cyber')) return 'cyber'
      if (id.includes('data')) return 'data'
      if (id.includes('privacy')) return 'privacy'
      if (id.includes('copyright')) return 'copyright'
      return 'default'
    },
    bgPosition() {
      return 'center'
    },
    bgFit() {
      return 'cover'
    },
    hintText() {
      const hints = {
        cyber: '\u70b9\u51fb\u5b66\u4e60 AI \u7f51\u7edc\u5408\u89c4\u51c6\u5219',
        data: '\u70b9\u51fb\u67e5\u770b\u6570\u636e\u5206\u7ea7\u4fdd\u62a4\u89c4\u5219',
        privacy: '\u70b9\u51fb\u4e86\u89e3\u4e2a\u4eba\u4fe1\u606f\u4fdd\u62a4\u8fb9\u754c',
        copyright: '\u70b9\u51fb\u5b66\u4e60 AI \u521b\u4f5c\u7248\u6743\u89c4\u8303',
        default: '\u70b9\u51fb\u4e86\u89e3\u66f4\u591a'
      }
      return hints[this.bannerKind] || hints.default
    },
    badgeText() {
      const labels = {
        cyber: '\u7f51\u7edc\u7a7a\u95f4\u6cbb\u7406',
        data: '\u6570\u636e\u5408\u89c4\u4f53\u7cfb',
        privacy: '\u9690\u79c1\u6743\u76ca\u4fdd\u62a4',
        copyright: '\u77e5\u8bc6\u4ea7\u6743\u89c4\u8303',
        default: '\u6cd5\u5f8b\u6cd5\u89c4'
      }
      return labels[this.bannerKind] || labels.default
    },
    badgeIcon() {
      const icons = {
        cyber: 'el-icon-monitor',
        data: 'el-icon-s-data',
        privacy: 'el-icon-user-solid',
        copyright: 'el-icon-document-checked',
        default: 'el-icon-collection'
      }
      return icons[this.bannerKind] || icons.default
    },
    illustrationClass() {
      const classes = {
        cyber: 'cyber-security',
        data: 'data-security',
        privacy: 'privacy',
        copyright: 'copyright',
        default: 'default'
      }
      return classes[this.bannerKind] || classes.default
    },
    mainIcon() {
      const icons = {
        cyber: 'el-icon-lock',
        data: 'el-icon-coin',
        privacy: 'el-icon-user',
        copyright: 'el-icon-document',
        default: 'el-icon-s-opportunity'
      }
      return icons[this.bannerKind] || icons.default
    },
    subIcon1() {
      const icons = {
        cyber: 'el-icon-cpu',
        data: 'el-icon-s-data',
        privacy: 'el-icon-view',
        copyright: 'el-icon-edit',
        default: 'el-icon-check'
      }
      return icons[this.bannerKind] || icons.default
    },
    subIcon2() {
      const icons = {
        cyber: 'el-icon-warning-outline',
        data: 'el-icon-set-up',
        privacy: 'el-icon-lock',
        copyright: 'el-icon-brush',
        default: 'el-icon-star-off'
      }
      return icons[this.bannerKind] || icons.default
    }
  }
}
</script>

<style scoped>
.banner-item {
  position: relative;
  display: block;
  width: 100%;
  height: 100%;
  padding: 0;
  border: 0;
  overflow: hidden;
  border-radius: 18px;
  color: #1e293b;
  text-align: left;
  cursor: pointer;
  box-shadow: inset 0 0 0 1px rgba(0, 0, 0, 0.06);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.banner-item:hover {
  transform: translateY(-2px);
  box-shadow:
    inset 0 0 0 1px rgba(0, 0, 0, 0.1),
    0 18px 32px rgba(15, 23, 42, 0.12);
}

/* ===== 涓婚娓愬彉鑳屾櫙 ===== */
.banner-item.cyber-security {
  background: linear-gradient(135deg, #93c5fd 0%, #bfdbfe 50%, #e0f2fe 100%);
}

.banner-item.data-security {
  background: linear-gradient(135deg, #86efac 0%, #bbf7d0 50%, #ecfdf5 100%);
}

.banner-item.privacy {
  background: linear-gradient(135deg, #c4b5fd 0%, #ddd6fe 50%, #f5f3ff 100%);
}

.banner-item.copyright {
  background: linear-gradient(135deg, #fdba74 0%, #fed7aa 50%, #fff7ed 100%);
}

.banner-item.default {
  background: linear-gradient(135deg, #93c5fd 0%, #bfdbfe 50%, #e0f2fe 100%);
}

/* ===== 鑳屾櫙瑁呴グ灞?===== */
.deco-grid {
  position: absolute;
  inset: 0;
  background-image:
    linear-gradient(rgba(0,0,0,0.03) 1px, transparent 1px),
    linear-gradient(90deg, rgba(0,0,0,0.03) 1px, transparent 1px);
  background-size: 48px 48px;
  pointer-events: none;
}

.deco-circles {
  position: absolute;
  inset: 0;
  pointer-events: none;
}

.deco-circles span {
  position: absolute;
  border-radius: 50%;
  border: 1px solid rgba(0,0,0,0.06);
}

.deco-circles span:nth-child(1) {
  width: 320px; height: 320px;
  top: -80px; right: -60px;
  border-color: rgba(0,0,0,0.05);
}

.deco-circles span:nth-child(2) {
  width: 220px; height: 220px;
  bottom: -50px; left: 10%;
  border-color: rgba(0,0,0,0.04);
}

.deco-circles span:nth-child(3) {
  width: 140px; height: 140px;
  top: 15%; right: 22%;
  background: rgba(0,0,0,0.03);
  border: none;
}

.deco-circles span:nth-child(4) {
  width: 60px; height: 60px;
  bottom: 20%; left: 35%;
  background: rgba(0,0,0,0.04);
  border: none;
}

.deco-wave {
  position: absolute;
  bottom: 0; left: 0; right: 0;
  height: 90px;
  background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 1440 120'%3E%3Cpath fill='rgba(0,0,0,0.04)' d='M0,64L48,69.3C96,75,192,85,288,80C384,75,480,53,576,48C672,43,768,53,864,64C960,75,1056,85,1152,80C1248,75,1344,53,1392,42.7L1440,32L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z'%3E%3C/path%3E%3C/svg%3E") no-repeat bottom;
  background-size: cover;
  pointer-events: none;
}

.deco-dots {
  position: absolute;
  inset: 0;
  pointer-events: none;
}

.deco-dots span {
  position: absolute;
  width: 4px; height: 4px;
  border-radius: 50%;
  background: rgba(0,0,0,0.12);
}

.deco-dots span:nth-child(1) { top: 18%; left: 8%; }
.deco-dots span:nth-child(2) { top: 12%; left: 22%; width: 6px; height: 6px; }
.deco-dots span:nth-child(3) { top: 35%; left: 5%; }
.deco-dots span:nth-child(4) { top: 60%; left: 15%; width: 5px; height: 5px; }
.deco-dots span:nth-child(5) { top: 78%; left: 8%; }
.deco-dots span:nth-child(6) { top: 45%; left: 28%; width: 3px; height: 3px; }
.deco-dots span:nth-child(7) { top: 22%; right: 35%; }
.deco-dots span:nth-child(8) { top: 8%; right: 18%; width: 5px; height: 5px; }
.deco-dots span:nth-child(9) { top: 55%; right: 30%; }
.deco-dots span:nth-child(10) { top: 70%; right: 15%; width: 6px; height: 6px; }
.deco-dots span:nth-child(11) { top: 40%; right: 8%; }
.deco-dots span:nth-child(12) { top: 85%; right: 25%; width: 4px; height: 4px; }

.deco-glow {
  position: absolute;
  top: -40%; right: -20%;
  width: 500px; height: 500px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(0,0,0,0.06) 0%, transparent 70%);
  pointer-events: none;
}

/* ===== 鍥剧墖鑳屾櫙灞?===== */
.banner-image-bg {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
  background-color: #0f1d4a;
  z-index: 1;
}

.banner-image-overlay {
  position: absolute;
  inset: 0;
  background: transparent;
  z-index: 1;
}

/* 鏈夊浘鐗囨椂鐨勬枃瀛楅鑹茶鐩?*/
.banner-item.has-image {
  color: #fff;
}

.banner-item.has-image .banner-image-overlay {
  background: linear-gradient(135deg, rgba(15, 23, 42, 0.75) 0%, rgba(15, 23, 42, 0.5) 100%);
}

.banner-item.media-only .banner-image-overlay {
  background: linear-gradient(135deg, rgba(15, 23, 42, 0.08) 0%, rgba(15, 23, 42, 0.02) 100%);
}

.banner-item.has-image .banner-badge {
  background: rgba(255,255,255,0.14);
  border-color: rgba(255,255,255,0.22);
  color: rgba(255,255,255,0.95);
}

.banner-item.has-image .banner-title {
  color: #fff;
  text-shadow: 0 2px 10px rgba(0,0,0,0.35);
}

.banner-item.has-image .banner-subtitle {
  color: rgba(255,255,255,0.9);
}

.banner-item.has-image .banner-hint {
  background: rgba(255,255,255,0.16);
  border-color: rgba(255,255,255,0.28);
  color: #fff;
}

.banner-item.has-image:hover .banner-hint {
  background: rgba(255,255,255,0.28);
}

/* ===== 鍐呭灞?===== */
.banner-content {
  position: relative;
  z-index: 2;
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 100%;
  padding: 44px 62px;
}

.banner-media-caption {
  position: absolute;
  left: 34px;
  right: 34px;
  bottom: 28px;
  z-index: 2;
  max-width: 68%;
  padding: 20px 22px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 14px;
  background: linear-gradient(135deg, rgba(15, 23, 42, 0.78), rgba(15, 23, 42, 0.42));
  color: #fff;
  backdrop-filter: blur(10px);
  box-shadow: 0 16px 34px rgba(3, 7, 18, 0.2);
}

.banner-media-caption .banner-badge {
  margin-bottom: 10px;
}

.banner-media-caption .banner-title {
  color: #fff;
  font-size: 24px;
  line-height: 1.25;
  text-shadow: 0 2px 10px rgba(0, 0, 0, 0.28);
}

.banner-media-caption .banner-subtitle {
  max-width: 100%;
  margin-top: 10px;
  color: rgba(255, 255, 255, 0.9);
  font-size: 14px;
  line-height: 1.65;
}

.banner-text {
  flex: 1;
  max-width: 58%;
}

.banner-badge {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 14px;
  padding: 5px 14px;
  border-radius: 999px;
  background: rgba(0,0,0,0.05);
  border: 1px solid rgba(0,0,0,0.08);
  font-size: 12px;
  font-weight: 600;
  letter-spacing: 0.5px;
  color: #334155;
  backdrop-filter: blur(4px);
}

.banner-badge i {
  font-size: 13px;
}

.banner-title {
  margin: 0;
  font-size: 34px;
  line-height: 1.15;
  font-weight: 800;
  letter-spacing: -0.3px;
  color: #0f172a;
}

.banner-subtitle {
  margin: 14px 0 0;
  font-size: 16px;
  line-height: 1.6;
  color: #475569;
  max-width: 560px;
}

.banner-hint {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  margin-top: 20px;
  padding: 8px 20px;
  border-radius: 999px;
  background: rgba(0, 0, 0, 0.05);
  border: 1px solid rgba(0, 0, 0, 0.08);
  font-size: 13px;
  font-weight: 600;
  color: #334155;
  backdrop-filter: blur(4px);
  transition: background 0.25s ease, transform 0.25s ease;
}

.banner-item:hover .banner-hint {
  background: rgba(0, 0, 0, 0.1);
  transform: translateX(4px);
}

.banner-hint i {
  font-size: 12px;
  transition: transform 0.25s ease;
}

.banner-item:hover .banner-hint i {
  transform: translateX(3px);
}

/* ===== 鎻掔敾鍖哄煙 ===== */
.banner-illustration {
  position: relative;
  width: 150px;
  height: 150px;
  flex-shrink: 0;
  margin-left: 36px;
}

.illustration-ring {
  position: absolute;
  inset: 0;
  border: 2px solid rgba(0, 0, 0, 0.1);
  border-radius: 50%;
  animation: ringRotate 12s linear infinite;
}

.illustration-ring::before,
.illustration-ring::after {
  content: '';
  position: absolute;
  border: 1px solid rgba(0, 0, 0, 0.06);
  border-radius: 50%;
}

.illustration-ring::before {
  inset: 14px;
}

.illustration-ring::after {
  inset: 28px;
}

.illustration-ring-inner {
  position: absolute;
  inset: 42px;
  border: 1.5px dashed rgba(0, 0, 0, 0.08);
  border-radius: 50%;
  animation: ringRotate 18s linear infinite reverse;
}

.illustration-pulse {
  position: absolute;
  inset: 48px;
  border-radius: 50%;
  background: rgba(0, 0, 0, 0.05);
  animation: pulseScale 3s ease-in-out infinite;
}

.illustration-icons {
  position: absolute;
  inset: 0;
  display: flex;
  align-items: center;
  justify-content: center;
}

.illustration-icons i {
  position: absolute;
  color: #1e293b;
  font-size: 40px;
  opacity: 0.85;
}

.illustration-icons i:nth-child(2) {
  top: 14%;
  right: 4%;
  font-size: 22px;
  opacity: 0.6;
  animation: floatY 4s ease-in-out infinite;
}

.illustration-icons i:nth-child(3) {
  bottom: 8%;
  left: 6%;
  font-size: 20px;
  opacity: 0.5;
  animation: floatY 4s ease-in-out infinite 1.3s;
}

.illustration-orbits {
  position: absolute;
  inset: -20px;
  pointer-events: none;
}

.illustration-orbits span {
  position: absolute;
  border-radius: 50%;
  border: 1px solid rgba(0,0,0,0.06);
}

.illustration-orbits span:nth-child(1) {
  inset: 0;
  animation: ringRotate 20s linear infinite;
}

.illustration-orbits span:nth-child(2) {
  inset: -10px;
  animation: ringRotate 26s linear infinite reverse;
}

.illustration-orbits span:nth-child(3) {
  inset: 10px;
  animation: ringRotate 16s linear infinite;
}

/* ===== 鍔ㄧ敾 ===== */
@keyframes ringRotate {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

@keyframes pulseScale {
  0%, 100% { transform: scale(1); opacity: 0.1; }
  50% { transform: scale(1.15); opacity: 0.18; }
}

@keyframes floatY {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-6px); }
}

/* ===== 鍝嶅簲寮?===== */
@media (max-width: 720px) {
  .banner-item {
    border-radius: 22px;
  }

  .banner-content {
    padding: 20px 24px;
  }

  .banner-title {
    font-size: 22px;
  }

  .banner-subtitle {
    font-size: 13px;
  }

  .banner-illustration {
    width: 110px;
    height: 110px;
    margin-left: 16px;
  }

  .illustration-icons i {
    font-size: 34px;
  }

  .illustration-icons i:nth-child(2) {
    font-size: 16px;
  }

  .illustration-icons i:nth-child(3) {
    font-size: 16px;
  }

  .deco-circles span:nth-child(1) {
    width: 180px; height: 180px;
  }

  .deco-circles span:nth-child(2) {
    width: 140px; height: 140px;
  }
}
</style>
