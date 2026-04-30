<template>
  <div class="home-container">
    <!-- Navigation Bar -->
    <Navbar />

    <!-- Hero Section -->
    <section class="hero-section">
      <div class="hero-background">
        <div class="grid-overlay"></div>
        <div class="gradient-orbs">
          <div class="orb orb-1"></div>
          <div class="orb orb-2"></div>
          <div class="orb orb-3"></div>
        </div>
      </div>

      <div class="hero-content">
        <div class="hero-text">
          <h1 class="hero-title">
            <span class="title-line">未来已至</span>
            <span class="title-line title-accent">智能出行</span>
          </h1>
          <p class="hero-subtitle">
            重新定义驾驶体验 · 领见科技之美 · 尊享品质生活
          </p>
          <div class="hero-actions">
            <el-button type="primary" size="large" class="cta-button primary" @click="goToCars">
              <span>探索车型</span>
              <el-icon class="ml-2"><ArrowRight /></el-icon>
            </el-button>
            <el-button size="large" class="cta-button secondary" @click="bookTestDrive">
              <span>预约试驾</span>
            </el-button>
          </div>
        </div>

        <div class="hero-visual">
          <div class="car-showcase">
            <div class="car-image-wrapper">
              <img src="/images/hero-car.gif" alt="Future Car" class="car-gif" />
              <div class="car-reflection"></div>
            </div>
            <div class="floating-specs">
              <div class="spec-item">
                <div class="spec-icon">⚡</div>
                <div class="spec-text">
                  <div class="spec-value">3.2s</div>
                  <div class="spec-label">百公里加速</div>
                </div>
              </div>
              <div class="spec-item">
                <div class="spec-icon">🔋</div>
                <div class="spec-text">
                  <div class="spec-value">800km</div>
                  <div class="spec-label">续航里程</div>
                </div>
              </div>
              <div class="spec-item">
                <div class="spec-icon">🤖</div>
                <div class="spec-text">
                  <div class="spec-value">L4</div>
                  <div class="spec-label">自动驾驶</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Scroll Indicator -->
      <div class="scroll-indicator">
        <div class="scroll-text">向下滑动</div>
        <div class="scroll-arrow">
          <div class="arrow-dot"></div>
        </div>
      </div>
    </section>

    <!-- Featured Cars Section -->
    <section class="featured-cars-section">
      <div class="section-container">
        <div class="section-header">
          <h2 class="section-title">
            <span class="title-deco">◆</span>
            热门车型
            <span class="title-deco">◆</span>
          </h2>
          <p class="section-subtitle">精选当季最受欢迎车型，体验极致驾驶乐趣</p>
        </div>

        <div class="cars-grid">
          <div
            v-for="(car, index) in featuredCars"
            :key="car.id"
            class="car-card"
            :style="{ animationDelay: `${index * 0.15}s` }"
            @click="goToCarDetail(car.id)"
          >
            <div class="card-image-wrapper">
              <img :src="car.image" :alt="car.name" class="car-image" />
              <div class="card-overlay">
                <div class="overlay-content">
                  <div class="view-details">
                    <span>查看详情</span>
                    <el-icon><ArrowRight /></el-icon>
                  </div>
                </div>
              </div>
              <div class="card-badge" :class="car.badgeClass">{{ car.badge }}</div>
            </div>
            <div class="card-content">
              <h3 class="car-name">{{ car.name }}</h3>
              <p class="car-tagline">{{ car.tagline }}</p>
              <div class="car-price">
                <span class="price-value">{{ car.price }}</span>
                <span class="price-unit">万元起</span>
              </div>
            </div>
          </div>
        </div>

        <div class="section-footer">
          <el-button size="large" class="view-all-btn" @click="goToCars">
            查看全部车型
            <el-icon class="ml-2"><ArrowRight /></el-icon>
          </el-button>
        </div>
      </div>
    </section>

    <!-- Technology Highlights -->
    <section class="technology-section">
      <div class="tech-background">
        <div class="tech-grid"></div>
        <div class="tech-glow"></div>
      </div>

      <div class="section-container">
        <div class="tech-content">
          <div class="tech-header">
            <h2 class="tech-title">核心技术</h2>
            <p class="tech-subtitle">领先科技，定义未来出行方式</p>
          </div>

          <div class="tech-features">
            <div
              v-for="(feature, index) in techFeatures"
              :key="index"
              class="tech-feature"
            >
              <div class="feature-icon-wrapper">
                <div class="feature-icon">{{ feature.icon }}</div>
                <div class="icon-glow"></div>
              </div>
              <h3 class="feature-title">{{ feature.title }}</h3>
              <p class="feature-description">{{ feature.description }}</p>
              <div class="feature-stats">
                <div v-for="stat in feature.stats" :key="stat.label" class="stat-item">
                  <div class="stat-value">{{ stat.value }}</div>
                  <div class="stat-label">{{ stat.label }}</div>
                </div>
              </div>
            </div>
          </div>

          <div class="tech-cta">
            <el-button size="large" class="tech-btn" @click="goToTechnology">
              了解更多技术
              <el-icon class="ml-2"><ArrowRight /></el-icon>
            </el-button>
          </div>
        </div>
      </div>
    </section>

    <!-- Statistics Section -->
    <section class="stats-section">
      <div class="stats-container">
        <div class="stat-item" v-for="stat in stats" :key="stat.label">
          <div class="stat-value">{{ stat.value }}</div>
          <div class="stat-label">{{ stat.label }}</div>
          <div class="stat-deco"></div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
      <div class="cta-background"></div>
      <div class="cta-content">
        <h2 class="cta-title">准备好开启未来之旅了吗？</h2>
        <p class="cta-subtitle">预约试驾，亲身体验未来科技带来的驾驶乐趣</p>
        <div class="cta-actions">
          <el-button type="primary" size="large" class="cta-primary-btn" @click="bookTestDrive">
            立即预约试驾
          </el-button>
          <el-button size="large" class="cta-secondary-btn" @click="goToFactory">
            参观智能工厂
          </el-button>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="home-footer">
      <div class="footer-content">
        <div class="footer-brand">
          <div class="footer-logo">FUTURE MOTORS</div>
          <p class="footer-tagline">未来科技，品质出行</p>
        </div>
        <div class="footer-links">
          <div class="link-group">
            <h4>产品</h4>
            <a href="/cars">所有车型</a>
            <a href="/technology">核心技术</a>
            <a href="/factory">智能工厂</a>
          </div>
          <div class="link-group">
            <h4>服务</h4>
            <a href="/service">服务介绍</a>
            <a href="#">预约试驾</a>
            <a href="#">售后服务</a>
          </div>
          <div class="link-group">
            <h4>关于</h4>
            <a href="#">品牌故事</a>
            <a href="#">新闻中心</a>
            <a href="#">联系我们</a>
          </div>
        </div>
      </div>
      <div class="footer-bottom">
        <p>&copy; 2024 Future Motors. All rights reserved.</p>
      </div>
    </footer>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { ArrowRight } from '@element-plus/icons-vue'
import Navbar from '@/layouts/Navbar.vue'

const router = useRouter()

const featuredCars = ref([
  {
    id: 1,
    name: '未来 X7',
    tagline: '旗舰豪华SUV',
    price: '58.8',
    image: '/images/cars/x7.gif',
    badge: '热销',
    badgeClass: 'badge-hot'
  },
  {
    id: 2,
    name: '闪电 E5',
    tagline: '纯电轿跑',
    price: '35.8',
    image: '/images/cars/e5.gif',
    badge: '新车',
    badgeClass: 'badge-new'
  },
  {
    id: 3,
    name: '领航 L9',
    tagline: '智能旗舰',
    price: '68.8',
    image: '/images/cars/l9.gif',
    badge: '旗舰',
    badgeClass: 'badge-flagship'
  }
])

const techFeatures = ref([
  {
    icon: '🤖',
    title: '智能驾驶',
    description: 'L4级自动驾驶系统，AI智能决策，让驾驶更安全、更轻松',
    stats: [
      { value: 'L4', label: '自动驾驶等级' },
      { value: '99.9%', label: '识别准确率' }
    ]
  },
  {
    icon: '⚡',
    title: '高效动力',
    description: '纯电平台架构，超长续航，极致性能，零排放绿色出行',
    stats: [
      { value: '800km', label: '最大续航' },
      { value: '3.2s', label: '百公里加速' }
    ]
  },
  {
    icon: '🔗',
    title: '智能互联',
    description: '5G互联，车载AI助手，人机交互，万物互联无缝体验',
    stats: [
      { value: '5G', label: '网络连接' },
      { value: 'AI', label: '智能助手' }
    ]
  }
])

const stats = ref([
  { value: '100万+', label: '全球用户' },
  { value: '50+', label: '国家地区' },
  { value: '500+', label: '专利技术' },
  { value: '99%', label: '用户满意度' }
])

const goToCars = () => {
  router.push('/cars')
}

const goToCarDetail = (id: number) => {
  router.push(`/cars/${id}`)
}

const goToTechnology = () => {
  router.push('/technology')
}

const goToFactory = () => {
  router.push('/factory')
}

const bookTestDrive = () => {
  if (localStorage.getItem('token')) {
    router.push('/cars')
  } else {
    router.push('/login')
  }
}
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;600;700;800;900&family=Rajdhani:wght@300;400;500;600;700&display=swap');

/* Base Styles */
.home-container {
  min-height: 100vh;
  background: #000000;
  color: #ffffff;
  font-family: 'Rajdhani', sans-serif;
  overflow-x: hidden;
}

/* Hero Section */
.hero-section {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 80px 2rem 4rem;
  overflow: hidden;
}

.hero-background {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  z-index: 0;
}

.grid-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image:
    linear-gradient(rgba(0, 240, 255, 0.03) 1px, transparent 1px),
    linear-gradient(90deg, rgba(0, 240, 255, 0.03) 1px, transparent 1px);
  background-size: 50px 50px;
  animation: grid-move 20s linear infinite;
}

@keyframes grid-move {
  0% {
    transform: perspective(500px) rotateX(60deg) translateY(0);
  }
  100% {
    transform: perspective(500px) rotateX(60deg) translateY(50px);
  }
}

.gradient-orbs {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  overflow: hidden;
}

.orb {
  position: absolute;
  border-radius: 50%;
  filter: blur(80px);
  animation: orb-float 10s ease-in-out infinite;
}

.orb-1 {
  width: 400px;
  height: 400px;
  background: radial-gradient(circle, rgba(0, 240, 255, 0.3) 0%, transparent 70%);
  top: 10%;
  left: 10%;
  animation-delay: 0s;
}

.orb-2 {
  width: 300px;
  height: 300px;
  background: radial-gradient(circle, rgba(255, 0, 150, 0.2) 0%, transparent 70%);
  top: 50%;
  right: 20%;
  animation-delay: 3s;
}

.orb-3 {
  width: 350px;
  height: 350px;
  background: radial-gradient(circle, rgba(255, 215, 0, 0.15) 0%, transparent 70%);
  bottom: 10%;
  left: 30%;
  animation-delay: 6s;
}

@keyframes orb-float {
  0%, 100% {
    transform: translate(0, 0) scale(1);
  }
  50% {
    transform: translate(30px, -30px) scale(1.1);
  }
}

.hero-content {
  position: relative;
  z-index: 1;
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 4rem;
  align-items: center;
}

.hero-text {
  opacity: 0;
  animation: fade-slide-up 1s ease 0.3s forwards;
}

@keyframes fade-slide-up {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.hero-title {
  font-family: 'Orbitron', monospace;
  font-size: 4rem;
  font-weight: 900;
  line-height: 1.1;
  margin-bottom: 1.5rem;
  text-transform: uppercase;
}

.title-line {
  display: block;
  background: linear-gradient(135deg, #ffffff 0%, #ffffff 50%, rgba(255, 255, 255, 0.7) 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.title-accent {
  background: linear-gradient(135deg, #00f0ff 0%, #00f0ff 50%, #ffd700 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-shadow: 0 0 30px rgba(0, 240, 255, 0.5);
}

.hero-subtitle {
  font-size: 1.25rem;
  color: rgba(255, 255, 255, 0.7);
  margin-bottom: 2.5rem;
  letter-spacing: 0.1em;
}

.hero-actions {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

.cta-button {
  height: 56px;
  padding: 0 2.5rem;
  font-size: 1.1rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  border-radius: 0;
  transition: all 0.3s ease;
}

.cta-button.primary {
  background: linear-gradient(135deg, #00f0ff 0%, #00c0ff 100%);
  border: none;
  color: #000000;
  box-shadow: 0 0 30px rgba(0, 240, 255, 0.4);
}

.cta-button.primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 0 50px rgba(0, 240, 255, 0.6);
}

.cta-button.secondary {
  background: transparent;
  border: 2px solid rgba(255, 255, 255, 0.3);
  color: #ffffff;
}

.cta-button.secondary:hover {
  border-color: #00f0ff;
  color: #00f0ff;
  box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
}

/* Hero Visual */
.hero-visual {
  position: relative;
  opacity: 0;
  animation: fade-in 1.5s ease 0.6s forwards;
}

@keyframes fade-in {
  from {
    opacity: 0;
    transform: scale(0.95);
  }
  to {
    opacity: 1;
    transform: scale(1);
  }
}

.car-showcase {
  position: relative;
}

.car-image-wrapper {
  position: relative;
  z-index: 2;
}

.car-gif {
  width: 100%;
  height: auto;
  display: block;
  filter: drop-shadow(0 20px 60px rgba(0, 240, 255, 0.3));
}

.car-reflection {
  position: absolute;
  bottom: -20%;
  left: 0;
  right: 0;
  height: 40%;
  background: linear-gradient(to bottom, rgba(0, 240, 255, 0.1) 0%, transparent 100%);
  filter: blur(20px);
  transform: scaleY(-1);
}

.floating-specs {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
}

.spec-item {
  position: absolute;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 1rem 1.5rem;
  background: rgba(0, 0, 0, 0.8);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(0, 240, 255, 0.3);
  border-radius: 8px;
  animation: spec-float 4s ease-in-out infinite;
}

.spec-item:nth-child(1) {
  top: 10%;
  left: -10%;
  animation-delay: 0s;
}

.spec-item:nth-child(2) {
  top: 50%;
  right: -15%;
  animation-delay: 1.5s;
}

.spec-item:nth-child(3) {
  bottom: 15%;
  left: -5%;
  animation-delay: 3s;
}

@keyframes spec-float {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-10px);
  }
}

.spec-icon {
  font-size: 2rem;
}

.spec-value {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 700;
  color: #00f0ff;
}

.spec-label {
  font-size: 0.9rem;
  color: rgba(255, 255, 255, 0.6);
}

/* Scroll Indicator */
.scroll-indicator {
  position: absolute;
  bottom: 2rem;
  left: 50%;
  transform: translateX(-50%);
  text-align: center;
  animation: bounce 2s infinite;
}

@keyframes bounce {
  0%, 20%, 50%, 80%, 100% {
    transform: translateX(-50%) translateY(0);
  }
  40% {
    transform: translateX(-50%) translateY(-10px);
  }
  60% {
    transform: translateX(-50%) translateY(-5px);
  }
}

.scroll-text {
  font-size: 0.85rem;
  color: rgba(255, 255, 255, 0.5);
  margin-bottom: 0.5rem;
  letter-spacing: 0.1em;
}

.scroll-arrow {
  width: 2px;
  height: 40px;
  background: linear-gradient(to bottom, transparent, #00f0ff);
  margin: 0 auto;
  position: relative;
}

.arrow-dot {
  position: absolute;
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
  width: 8px;
  height: 8px;
  background: #00f0ff;
  border-radius: 50%;
  box-shadow: 0 0 10px #00f0ff;
}

/* Featured Cars Section */
.featured-cars-section {
  position: relative;
  padding: 6rem 2rem;
  background: linear-gradient(180deg, #000000 0%, #0a0a0a 100%);
}

.section-container {
  max-width: 1400px;
  margin: 0 auto;
}

.section-header {
  text-align: center;
  margin-bottom: 4rem;
}

.section-title {
  font-family: 'Orbitron', monospace;
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
  color: #ffffff;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 1rem;
}

.title-deco {
  color: #00f0ff;
  font-size: 1.5rem;
}

.section-subtitle {
  font-size: 1.1rem;
  color: rgba(255, 255, 255, 0.6);
}

.cars-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
  gap: 2rem;
  margin-bottom: 3rem;
}

.car-card {
  position: relative;
  background: rgba(255, 255, 255, 0.02);
  border: 1px solid rgba(255, 255, 255, 0.05);
  border-radius: 16px;
  overflow: hidden;
  cursor: pointer;
  transition: all 0.4s ease;
  opacity: 0;
  animation: fade-slide-up 0.8s ease forwards;
}

.car-card:hover {
  transform: translateY(-10px);
  border-color: rgba(0, 240, 255, 0.3);
  box-shadow: 0 20px 60px rgba(0, 240, 255, 0.2);
}

.card-image-wrapper {
  position: relative;
  overflow: hidden;
}

.car-image {
  width: 100%;
  height: 250px;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.car-card:hover .car-image {
  transform: scale(1.1);
}

.card-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(to bottom, transparent 0%, rgba(0, 0, 0, 0.8) 100%);
  display: flex;
  align-items: flex-end;
  padding: 1.5rem;
  opacity: 0;
  transition: opacity 0.4s ease;
}

.car-card:hover .card-overlay {
  opacity: 1;
}

.view-details {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  color: #00f0ff;
  font-weight: 600;
}

.card-badge {
  position: absolute;
  top: 1rem;
  right: 1rem;
  padding: 0.5rem 1rem;
  font-size: 0.85rem;
  font-weight: 700;
  border-radius: 20px;
  text-transform: uppercase;
}

.badge-hot {
  background: linear-gradient(135deg, #ff0055 0%, #ff0080 100%);
  color: #ffffff;
}

.badge-new {
  background: linear-gradient(135deg, #00f0ff 0%, #00c0ff 100%);
  color: #000000;
}

.badge-flagship {
  background: linear-gradient(135deg, #ffd700 0%, #ffaa00 100%);
  color: #000000;
}

.card-content {
  padding: 1.5rem;
}

.car-name {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 700;
  margin-bottom: 0.5rem;
  color: #ffffff;
}

.car-tagline {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.6);
  margin-bottom: 1rem;
}

.car-price {
  display: flex;
  align-items: baseline;
  gap: 0.25rem;
}

.price-value {
  font-family: 'Orbitron', monospace;
  font-size: 2rem;
  font-weight: 800;
  color: #00f0ff;
}

.price-unit {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.6);
}

.view-all-btn {
  margin: 0 auto;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 1rem 3rem;
  background: transparent;
  border: 2px solid rgba(0, 240, 255, 0.3);
  color: #00f0ff;
  font-size: 1.1rem;
  font-weight: 600;
  text-transform: uppercase;
  border-radius: 0;
  transition: all 0.3s ease;
}

.view-all-btn:hover {
  background: rgba(0, 240, 255, 0.1);
  border-color: #00f0ff;
  box-shadow: 0 0 30px rgba(0, 240, 255, 0.3);
}

/* Technology Section */
.technology-section {
  position: relative;
  padding: 6rem 2rem;
  overflow: hidden;
}

.tech-background {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  z-index: 0;
}

.tech-grid {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image:
    linear-gradient(rgba(255, 0, 150, 0.03) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255, 0, 150, 0.03) 1px, transparent 1px);
  background-size: 30px 30px;
}

.tech-glow {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 800px;
  height: 800px;
  background: radial-gradient(circle, rgba(255, 0, 150, 0.15) 0%, transparent 70%);
  filter: blur(100px);
}

.tech-content {
  position: relative;
  z-index: 1;
  max-width: 1400px;
  margin: 0 auto;
}

.tech-header {
  text-align: center;
  margin-bottom: 4rem;
}

.tech-title {
  font-family: 'Orbitron', monospace;
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
  background: linear-gradient(135deg, #ffffff 0%, #ff0099 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.tech-subtitle {
  font-size: 1.1rem;
  color: rgba(255, 255, 255, 0.6);
}

.tech-features {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
  gap: 2rem;
  margin-bottom: 3rem;
}

.tech-feature {
  padding: 2.5rem;
  background: rgba(255, 255, 255, 0.02);
  border: 1px solid rgba(255, 255, 255, 0.05);
  border-radius: 16px;
  text-align: center;
  transition: all 0.3s ease;
}

.tech-feature:hover {
  border-color: rgba(255, 0, 150, 0.3);
  box-shadow: 0 20px 60px rgba(255, 0, 150, 0.2);
  transform: translateY(-5px);
}

.feature-icon-wrapper {
  position: relative;
  display: inline-block;
  margin-bottom: 1.5rem;
}

.feature-icon {
  font-size: 4rem;
  position: relative;
  z-index: 1;
}

.icon-glow {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 80px;
  height: 80px;
  background: radial-gradient(circle, rgba(255, 0, 150, 0.3) 0%, transparent 70%);
  filter: blur(20px);
}

.feature-title {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
  color: #ffffff;
}

.feature-description {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.7);
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.feature-stats {
  display: flex;
  justify-content: center;
  gap: 2rem;
}

.stat-item {
  text-align: center;
}

.stat-value {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 700;
  color: #ff0099;
}

.stat-label {
  font-size: 0.85rem;
  color: rgba(255, 255, 255, 0.5);
}

.tech-cta {
  text-align: center;
}

.tech-btn {
  padding: 1rem 3rem;
  background: linear-gradient(135deg, #ff0099 0%, #ff00cc 100%);
  border: none;
  color: #ffffff;
  font-size: 1.1rem;
  font-weight: 600;
  text-transform: uppercase;
  border-radius: 0;
  box-shadow: 0 0 30px rgba(255, 0, 150, 0.4);
  transition: all 0.3s ease;
}

.tech-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 0 50px rgba(255, 0, 150, 0.6);
}

/* Statistics Section */
.stats-section {
  padding: 4rem 2rem;
  background: linear-gradient(90deg, #000000 0%, #0a0a0a 50%, #000000 100%);
  border-top: 1px solid rgba(0, 240, 255, 0.1);
  border-bottom: 1px solid rgba(0, 240, 255, 0.1);
}

.stats-container {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 2rem;
}

.stat-item {
  text-align: center;
  position: relative;
}

.stat-value {
  font-family: 'Orbitron', monospace;
  font-size: 3rem;
  font-weight: 800;
  color: #00f0ff;
  margin-bottom: 0.5rem;
}

.stat-label {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.6);
  text-transform: uppercase;
  letter-spacing: 0.1em;
}

.stat-deco {
  position: absolute;
  bottom: -20px;
  left: 50%;
  transform: translateX(-50%);
  width: 50px;
  height: 2px;
  background: linear-gradient(90deg, transparent, #00f0ff, transparent);
}

/* CTA Section */
.cta-section {
  position: relative;
  padding: 6rem 2rem;
  overflow: hidden;
}

.cta-background {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, rgba(0, 240, 255, 0.1) 0%, rgba(255, 0, 150, 0.1) 100%);
}

.cta-content {
  position: relative;
  z-index: 1;
  max-width: 800px;
  margin: 0 auto;
  text-align: center;
}

.cta-title {
  font-family: 'Orbitron', monospace;
  font-size: 2.5rem;
  font-weight: 800;
  margin-bottom: 1rem;
  color: #ffffff;
}

.cta-subtitle {
  font-size: 1.2rem;
  color: rgba(255, 255, 255, 0.7);
  margin-bottom: 2.5rem;
}

.cta-actions {
  display: flex;
  gap: 1rem;
  justify-content: center;
  flex-wrap: wrap;
}

.cta-primary-btn {
  padding: 1rem 3rem;
  background: linear-gradient(135deg, #00f0ff 0%, #00c0ff 100%);
  border: none;
  color: #000000;
  font-size: 1.1rem;
  font-weight: 600;
  text-transform: uppercase;
  border-radius: 0;
}

.cta-secondary-btn {
  padding: 1rem 3rem;
  background: transparent;
  border: 2px solid rgba(255, 255, 255, 0.3);
  color: #ffffff;
  font-size: 1.1rem;
  font-weight: 600;
  text-transform: uppercase;
  border-radius: 0;
}

.cta-secondary-btn:hover {
  border-color: #00f0ff;
  color: #00f0ff;
}

/* Footer */
.home-footer {
  padding: 4rem 2rem 2rem;
  background: #000000;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
}

.footer-content {
  max-width: 1400px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr 2fr;
  gap: 4rem;
  margin-bottom: 2rem;
}

.footer-brand {
  text-align: left;
}

.footer-logo {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 800;
  margin-bottom: 0.5rem;
  background: linear-gradient(135deg, #ffffff 0%, #00f0ff 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.footer-tagline {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.6);
}

.footer-links {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 2rem;
}

.link-group h4 {
  font-family: 'Orbitron', monospace;
  font-size: 1.1rem;
  font-weight: 600;
  margin-bottom: 1rem;
  color: #ffffff;
}

.link-group a {
  display: block;
  color: rgba(255, 255, 255, 0.6);
  text-decoration: none;
  margin-bottom: 0.5rem;
  transition: color 0.3s ease;
}

.link-group a:hover {
  color: #00f0ff;
}

.footer-bottom {
  max-width: 1400px;
  margin: 0 auto;
  padding-top: 2rem;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
  text-align: center;
  color: rgba(255, 255, 255, 0.4);
  font-size: 0.9rem;
}

/* Responsive */
@media (max-width: 1024px) {
  .hero-content {
    grid-template-columns: 1fr;
    text-align: center;
  }

  .hero-title {
    font-size: 3rem;
  }

  .hero-actions {
    justify-content: center;
  }

  .floating-specs {
    display: none;
  }

  .stats-container {
    grid-template-columns: repeat(2, 1fr);
  }

  .footer-content {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 768px) {
  .hero-title {
    font-size: 2rem;
  }

  .section-title {
    font-size: 1.8rem;
  }

  .cars-grid {
    grid-template-columns: 1fr;
  }

  .tech-features {
    grid-template-columns: 1fr;
  }

  .stats-container {
    grid-template-columns: 1fr;
  }

  .footer-links {
    grid-template-columns: 1fr;
  }
}

.ml-2 {
  margin-left: 0.5rem;
}
</style>
