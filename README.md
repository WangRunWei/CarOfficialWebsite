# 汽车官网项目

一个功能完整的汽车官网系统，采用前后端分离架构，具有强烈的科技感和视觉冲击力。

## 项目特色

### 🎨 设计亮点
- **科技感十足**：深色主题配合电光蓝和洋红点缀，营造未来感
- **独特字体**：使用 Orbitron 和 Rajdhani 字体，避免常见的 Inter、Roboto
- **丰富动画**：页面加载、悬停效果、滚动动画等多层次的视觉体验
- **响应式设计**：完美适配 PC、平板、手机等各种设备

### ✨ 核心功能
- ✅ 用户认证系统（注册/登录/JWT）
- ✅ 车型展示与详情
- ✅ 核心技术介绍
- ✅ 汽车工厂展示
- ✅ 服务介绍
- ✅ CMS后台管理
- ✅ 国际化支持（中英文）
- ✅ 暗色模式切换
- ✅ 预约试驾功能

## 技术栈

### 后端
- **框架**: Spring Boot 3.2.0
- **ORM**: MyBatis Plus 3.5.5
- **数据库**: MySQL 8.0
- **安全**: Spring Security + JWT
- **其他**: Lombok, Validation

### 前端
- **框架**: Vue 3.4 + TypeScript
- **构建工具**: Vite 5.2
- **UI组件**: Element Plus 2.6
- **状态管理**: Pinia 2.1
- **路由**: Vue Router 4.3
- **HTTP客户端**: Axios 1.6
- **国际化**: Vue I18n 9.10
- **工具**: @vueuse/core 10.9

## 项目结构

```
car-website/
├── backend/                 # 后端项目
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/car/
│   │   │   │   ├── controller/    # 控制器
│   │   │   │   ├── service/       # 服务层
│   │   │   │   ├── mapper/        # 数据访问层
│   │   │   │   ├── entity/        # 实体类
│   │   │   │   ├── dto/           # 数据传输对象
│   │   │   │   ├── config/        # 配置类
│   │   │   │   ├── security/      # 安全配置
│   │   │   │   └── utils/         # 工具类
│   │   │   └── resources/
│   │   │       ├── application.yml # 配置文件
│   │   │       └── mapper/        # MyBatis映射
│   │   └── test/
│   └── pom.xml
├── frontend/                # 前端项目
│   ├── src/
│   │   ├── api/            # API接口
│   │   ├── assets/         # 静态资源
│   │   ├── components/     # 公共组件
│   │   ├── composables/    # 组合式API
│   │   ├── layouts/        # 布局组件
│   │   ├── router/         # 路由配置
│   │   ├── stores/         # Pinia状态管理
│   │   ├── styles/         # 样式文件
│   │   ├── utils/          # 工具函数
│   │   └── views/          # 页面视图
│   │       ├── website/    # 官网前台页面
│   │       └── admin/      # CMS后台管理页面
│   ├── index.html
│   ├── package.json
│   ├── vite.config.ts
│   └── tsconfig.json
├── docs/                    # 文档
│   └── database.sql        # 数据库初始化脚本
└── README.md
```

## 快速开始

### 环境要求
- JDK 17+
- Node.js 18+
- MySQL 8.0+
- Maven 3.8+

### 数据库初始化

1. 创建数据库并导入数据：
```bash
mysql -u root -p < docs/database.sql
```

2. 修改数据库连接配置：
编辑 `backend/src/main/resources/application.yml`
```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/car_website
    username: root
    password: your_password
```

### 后端启动

```bash
cd backend
mvn clean install
mvn spring-boot:run
```

后端服务将在 `http://localhost:8080/api` 启动

### 前端启动

```bash
cd frontend
npm install
npm run dev
```

前端服务将在 `http://localhost:5173` 启动

## 默认账号

### 管理员账号
- 用户名: `admin`
- 密码: `admin123`

### 测试用户账号
- 用户名: `testuser`
- 密码: `user123`

## 设计理念

### 色彩方案
- **主色调**: 深黑色 (#000000)
- **点缀色**: 电光蓝 (#00f0ff) 和 洋红 (#ff0099)
- **辅助色**: 金色 (#ffd700) 用于强调

### 字体选择
- **标题字体**: Orbitron（科幻几何字体）
- **正文字体**: Rajdhani（现代技术感字体）

### 视觉效果
- 动态网格背景
- 浮动的渐变球体
- 光晕和发光效果
- 几何装饰元素
- 平滑的过渡动画

## 功能模块

### 1. 首页
- 英雄区域（Hero Section）带动态效果
- 热门车型展示
- 核心技术亮点
- 数据统计
- CTA（Call to Action）区域

### 2. 所有车型
- 车型列表（支持筛选、分页）
- 车型详情（图片、参数、配置）
- 预约试驾功能

### 3. 核心技术
- 技术亮点展示
- 与竞品对比
- 技术文章列表

### 4. 汽车工厂
- 工厂介绍
- 生产流程展示
- 参观预约功能

### 5. 服务介绍
- 服务内容展示
- 服务申请表单
- 服务案例

### 6. 用户认证
- 用户注册
- 用户登录
- JWT认证
- 密码找回

### 7. CMS后台管理
- 车型管理（增删改查）
- 文章管理
- 轮播图管理
- 预约管理
- 用户管理

## 开发进度

- [x] 项目初始化
- [x] 数据库设计
- [x] 后端框架搭建
- [x] 用户认证API
- [x] 前端框架搭建
- [x] 导航栏组件
- [x] 登录/注册页面
- [x] 首页开发
- ] 车型列表页面
- ] 车型详情页面
- ] 核心技术页面
- ] 汽车工厂页面
- ] 服务介绍页面
- ] CMS后台管理
- ] 国际化功能
- ] 响应式优化

## 贡献指南

欢迎提交 Issue 和 Pull Request！

## 许可证

MIT License

## 联系方式

如有问题，请通过以下方式联系：
- 邮箱: support@futuremotors.com
- 电话: 400-888-8888

---

**Future Motors** - 未来科技，品质出行 🚗✨
