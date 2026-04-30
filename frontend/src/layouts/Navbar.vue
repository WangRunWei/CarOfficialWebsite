<template>
  <nav class="tech-navbar" :class="{ 'scrolled': isScrolled }">
    <div class="navbar-container">
      <!-- Logo -->
      <div class="logo-section">
        <router-link to="/" class="logo-link">
          <div class="logo-icon">
            <svg viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M20 5L35 15V25L20 35L5 25V15L20 5Z" stroke="currentColor" stroke-width="2" fill="none"/>
              <circle cx="20" cy="20" r="6" fill="currentColor"/>
            </svg>
          </div>
          <span class="logo-text">FUTURE<span class="logo-accent">MOTORS</span></span>
        </router-link>
      </div>

      <!-- Navigation Links -->
      <div class="nav-links">
        <router-link
          v-for="item in navItems"
          :key="item.path"
          :to="item.path"
          class="nav-link"
          :class="{ active: isActive(item.path) }"
        >
          <span class="link-text">{{ item.name }}</span>
          <span class="link-indicator"></span>
        </router-link>
      </div>

      <!-- Right Actions -->
      <div class="nav-actions">
        <!-- Theme Toggle -->
        <el-button
          :icon="isDark ? Sunny : Moon"
          circle
          size="small"
          class="theme-toggle"
          @click="toggleTheme"
        />

        <!-- Language Switcher -->
        <el-dropdown trigger="click" class="lang-dropdown">
          <el-button circle size="small">
            <span class="lang-text">{{ currentLang }}</span>
          </el-button>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item @click="changeLanguage('zh')">中文</el-dropdown-item>
              <el-dropdown-item @click="changeLanguage('en')">English</el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>

        <!-- User Menu -->
        <div v-if="userStore.isLoggedIn()" class="user-menu">
          <el-dropdown>
            <el-button class="user-button">
              <el-icon><User /></el-icon>
              <span>{{ userStore.userInfo.username }}</span>
            </el-button>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item @click="goToAdmin">后台管理</el-dropdown-item>
                <el-dropdown-item @click="handleLogout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>

        <div v-else class="auth-buttons">
          <el-button size="small" @click="goToLogin">登录</el-button>
          <el-button type="primary" size="small" @click="goToRegister">注册</el-button>
        </div>

        <!-- Mobile Menu Toggle -->
        <el-button
          :icon="isMobileMenuOpen ? Close : Menu"
          circle
          size="small"
          class="mobile-toggle"
          @click="toggleMobileMenu"
        />
      </div>
    </div>

    <!-- Mobile Menu -->
    <transition name="slide-down">
      <div v-show="isMobileMenuOpen" class="mobile-menu">
        <router-link
          v-for="item in navItems"
          :key="item.path"
          :to="item.path"
          class="mobile-nav-link"
          @click="closeMobileMenu"
        >
          {{ item.name }}
        </router-link>
      </div>
    </transition>
  </nav>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { Moon, Sunny, Menu, Close, User } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { useThemeStore } from '@/stores/theme'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()
const themeStore = useThemeStore()

const isScrolled = ref(false)
const isMobileMenuOpen = ref(false)
const currentLang = ref('zh')

const isDark = computed(() => themeStore.isDark)

const navItems = [
  { name: '首页', path: '/' },
  { name: '所有车型', path: '/cars' },
  { name: '核心技术', path: '/technology' },
  { name: '汽车工厂', path: '/factory' },
  { name: '服务介绍', path: '/service' }
]

const isActive = (path: string) => {
  return route.path === path
}

const toggleTheme = () => {
  themeStore.toggleTheme()
}

const changeLanguage = (lang: string) => {
  currentLang.value = lang
  // 这里可以集成i18n
}

const goToLogin = () => {
  router.push('/login')
}

const goToRegister = () => {
  router.push('/register')
}

const goToAdmin = () => {
  router.push('/admin')
}

const handleLogout = () => {
  userStore.logout()
  router.push('/')
}

const toggleMobileMenu = () => {
  isMobileMenuOpen.value = !isMobileMenuOpen.value
}

const closeMobileMenu = () => {
  isMobileMenuOpen.value = false
}

const handleScroll = () => {
  isScrolled.value = window.scrollY > 50
}

onMounted(() => {
  window.addEventListener('scroll', handleScroll)
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
})
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;600;700;800;900&family=Rajdhani:wght@300;400;500;600;700&display=swap');

.tech-navbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  padding: 1rem 0;
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
  background: transparent;
}

.tech-navbar.scrolled {
  padding: 0.75rem 0;
  background: rgba(0, 0, 0, 0.85);
  backdrop-filter: blur(20px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.navbar-container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 0 2rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 2rem;
}

/* Logo Section */
.logo-section {
  flex-shrink: 0;
}

.logo-link {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  text-decoration: none;
  transition: transform 0.3s ease;
}

.logo-link:hover {
  transform: scale(1.05);
}

.logo-icon {
  width: 40px;
  height: 40px;
  color: #00f0ff;
  animation: logo-glow 3s ease-in-out infinite;
}

@keyframes logo-glow {
  0%, 100% {
    filter: drop-shadow(0 0 5px rgba(0, 240, 255, 0.5));
  }
  50% {
    filter: drop-shadow(0 0 20px rgba(0, 240, 255, 0.8));
  }
}

.logo-text {
  font-family: 'Orbitron', monospace;
  font-size: 1.5rem;
  font-weight: 800;
  color: #ffffff;
  letter-spacing: 0.1em;
}

.logo-accent {
  color: #00f0ff;
}

/* Navigation Links */
.nav-links {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  flex: 1;
}

.nav-link {
  position: relative;
  padding: 0.75rem 1.25rem;
  text-decoration: none;
  color: rgba(255, 255, 255, 0.7);
  font-family: 'Rajdhani', sans-serif;
  font-size: 1rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  transition: all 0.3s ease;
  overflow: hidden;
}

.nav-link::before {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  width: 0;
  height: 0;
  background: radial-gradient(circle, rgba(0, 240, 255, 0.2) 0%, transparent 70%);
  transform: translate(-50%, -50%);
  transition: width 0.5s ease, height 0.5s ease;
  border-radius: 50%;
}

.nav-link:hover::before {
  width: 200px;
  height: 200px;
}

.nav-link:hover {
  color: #00f0ff;
}

.nav-link.active {
  color: #00f0ff;
}

.link-indicator {
  position: absolute;
  bottom: 0;
  left: 50%;
  width: 0;
  height: 2px;
  background: linear-gradient(90deg, transparent, #00f0ff, transparent);
  transform: translateX(-50%);
  transition: width 0.3s ease;
}

.nav-link:hover .link-indicator,
.nav-link.active .link-indicator {
  width: 80%;
}

/* Right Actions */
.nav-actions {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  flex-shrink: 0;
}

.theme-toggle,
.lang-dropdown :deep(.el-button),
.user-button {
  background: rgba(255, 255, 255, 0.05);
  border: 1px solid rgba(255, 255, 255, 0.1);
  color: rgba(255, 255, 255, 0.8);
  transition: all 0.3s ease;
}

.theme-toggle:hover,
.lang-dropdown :deep(.el-button:hover),
.user-button:hover {
  background: rgba(0, 240, 255, 0.1);
  border-color: #00f0ff;
  color: #00f0ff;
  box-shadow: 0 0 20px rgba(0, 240, 255, 0.3);
}

.lang-text {
  font-family: 'Rajdhani', sans-serif;
  font-weight: 700;
}

.auth-buttons {
  display: flex;
  gap: 0.5rem;
}

/* Mobile Menu */
.mobile-toggle {
  display: none;
  background: rgba(255, 255, 255, 0.05);
  border: 1px solid rgba(255, 255, 255, 0.1);
  color: rgba(255, 255, 255, 0.8);
}

.mobile-menu {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  background: rgba(0, 0, 0, 0.95);
  backdrop-filter: blur(20px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  padding: 1rem 2rem;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.mobile-nav-link {
  padding: 1rem;
  text-decoration: none;
  color: rgba(255, 255, 255, 0.7);
  font-family: 'Rajdhani', sans-serif;
  font-size: 1.1rem;
  font-weight: 600;
  text-transform: uppercase;
  transition: all 0.3s ease;
  border-left: 2px solid transparent;
}

.mobile-nav-link:hover,
.mobile-nav-link.router-link-active {
  color: #00f0ff;
  background: rgba(0, 240, 255, 0.05);
  border-left-color: #00f0ff;
  padding-left: 1.5rem;
}

/* Slide Down Animation */
.slide-down-enter-active,
.slide-down-leave-active {
  transition: all 0.3s ease;
}

.slide-down-enter-from,
.slide-down-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

/* Responsive */
@media (max-width: 1024px) {
  .nav-links {
    display: none;
  }

  .mobile-toggle {
    display: flex;
  }

  .auth-buttons {
    display: none;
  }

  .navbar-container {
    padding: 0 1rem;
  }
}
</style>
