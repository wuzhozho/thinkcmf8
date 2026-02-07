# 📱 DISC 测评系统：极简专业版 (Final Architecture)

> [!TIP]
> **核心宗旨**：前端追求极致的**游戏化体验**（Vue3 + Tailwind），后端追求极致的**稳定性**（Cloudflare D1），代码追求极致的**易维护性**（纯 JavaScript）。

---

## 1. 架构总览 (System Architecture)

-   **部署环境**：Cloudflare Pages (托管前端静态资源 + 后端 Functions)
-   **适用场景**：国内微信环境、移动端 H5、50-100 人并发、3-5 天一轮活动
-   **开发模式**：AI 辅助编程 (Copilot/ChatGPT)

---

## 2. 技术选型 (Tech Stack)

| 模块 | 最终选型 | 核心理由 |
| :--- | :--- | :--- |
| **前端框架** | **Vue 3** (Composition API) | `<script setup>` 语法最简，逻辑清晰 |
| **开发语言** | **JavaScript** (ES2022) | **放弃 TypeScript**，避免类型报错，AI 生成拿来即用 |
| **UI 引擎** | **Tailwind CSS** | 不写 CSS 文件，类名实现毛玻璃和流体背景 |
| **状态管理** | **Pinia** + `persistedstate` | **关键**：自动存入 LocalStorage，**防刷新丢失** |
| **后端框架** | **Hono** (Serverless) | 最流行的微框架，路由写法类似 ThinkPHP |
| **数据库** | **Cloudflare D1** (SQLite) | 免费、零配置、SQL 语法通用 |
| **数据校验** | **Zod** | 后端校验 API 数据，拒绝非法请求 |

---

## 3. 视觉与交互规范 (UX/UI Spec)

### 3.1 核心视觉：Cyber-Zen (赛博禅意)

-   **背景**：全屏动态 Mesh Gradient (深紫/幻影蓝)，模拟呼吸感
-   **容器**：**Glassmorphism (磨砂玻璃)**
    ```html
    <div class="bg-white/10 backdrop-blur-xl border border-white/20 rounded-3xl">
    ```
-   **字体**：系统原生字体，大号加粗，白色文字，高对比度

### 3.2 交互动效：Card Flow (心流体验)

1.  **零干扰**：页面只有当前题目 + 进度条，无多余按钮
2.  **物理反馈**：点击选项 → **手机震动** → 选项高亮
3.  **空间转场**：Vue `<Transition mode="out-in">` 实现左出右进

```html
<Transition name="slide" mode="out-in">
  <div :key="currentStep" class="card">...</div>
</Transition>
```

```css
.slide-enter-from { transform: translateX(50px); opacity: 0; }
.slide-leave-to { transform: translateX(-50px); opacity: 0; }
.slide-enter-active, .slide-leave-active { transition: all 0.3s ease; }
```

### 3.3 iOS 兼容性 (重要)

> [!WARNING]
> iOS Safari **不支持** `navigator.vibrate`，必须提供视觉兜底反馈。

```javascript
// 选项点击时，震动 + 视觉高亮双保险
const selectOption = (val) => {
  if (navigator.vibrate) navigator.vibrate(15)  // Android
  // iOS 无震动，但 Transition 动画 + 选中样式变化提供视觉反馈
}
```

### 3.4 微信浏览器适配

**禁止橡皮筋回弹效果**（微信 iOS 下拉会有难看的灰色背景）：

```css
/* style.css */
html, body {
  overscroll-behavior-y: none;
  position: fixed;
  width: 100%;
  height: 100%;
  overflow: hidden;
}
#app {
  height: 100%;
  overflow-y: auto;
}
```

---

## 4. 目录结构 (Directory Structure)

```text
frontend-cloud/
├── functions/              # 后端 Serverless
│   └── api/
│       └── [[route]].js    # Hono 单文件入口
├── src/
│   ├── assets/             # 图片
│   ├── stores/
│   │   └── quiz.js         # Pinia Store (题目 + 状态 + 持久化)
│   ├── App.vue             # 核心页面 (All-in-one)
│   ├── main.js             # Vue 入口
│   └── style.css           # Tailwind 指令
├── index.html
├── package.json
├── tailwind.config.js
├── vite.config.js
└── wrangler.toml           # Cloudflare D1 绑定
```

---

## 5. 核心代码示例

### 5.1 状态管理 (stores/quiz.js)

```javascript
import { defineStore } from 'pinia'

// 题目数据硬编码，减少请求
const questions = [
  { id: 1, title: "在团队中，我通常...", options: [
    { val: 'D', text: '雷厉风行，掌控大局' },
    { val: 'I', text: '活跃气氛，结交朋友' },
    { val: 'S', text: '配合他人，维护和平' },
    { val: 'C', text: '注重细节，逻辑严密' }
  ]},
  // ... 更多题目
]

export const useQuizStore = defineStore('quiz', {
  state: () => ({
    currentStep: 0,
    answers: [],
    result: null
  }),
  getters: {
    currentQuestion: (state) => questions[state.currentStep],
    progress: (state) => ((state.currentStep + 1) / questions.length) * 100,
    isComplete: (state) => state.currentStep >= questions.length
  },
  actions: {
    selectOption(val) {
      if (navigator.vibrate) navigator.vibrate(15)
      this.answers[this.currentStep] = val
      setTimeout(() => this.currentStep++, 300)
    },
    reset() {
      this.currentStep = 0
      this.answers = []
      this.result = null
    }
  },
  persist: true // 刷新不丢失
})

// Debug 模式：URL 加 #debug 可快速测试
const isDebug = window.location.hash === '#debug'
```

### 5.2 后端逻辑 (functions/api/[[route]].js)

```javascript
import { Hono } from 'hono'
import { handle } from 'hono/cloudflare-pages'
import { z } from 'zod'

const app = new Hono()

const submitSchema = z.object({
  user_name: z.string().min(1),
  answers: z.array(z.string()).min(10)
})

app.post('/api/submit', async (c) => {
  try {
    const { user_name, answers } = submitSchema.parse(await c.req.json())

    // DISC 算法
    const scores = { D: 0, I: 0, S: 0, C: 0 }
    answers.forEach(a => { if (scores[a] !== undefined) scores[a]++ })
    const resultType = Object.keys(scores).reduce((a, b) => scores[a] > scores[b] ? a : b)

    // 写入 D1
    await c.env.DB.prepare(
      'INSERT INTO results (user_name, scores, result_type) VALUES (?, ?, ?)'
    ).bind(user_name, JSON.stringify(scores), resultType).run()

    return c.json({ success: true, result: { type: resultType, scores } })
  } catch (err) {
    return c.json({ success: false, msg: err.message }, 400)
  }
})

export const onRequest = handle(app)
```

---

## 6. 部署要点

### 6.1 wrangler.toml

```toml
name = "disc-mobile"
compatibility_date = "2024-01-01"

[[d1_databases]]
binding = "DB"
database_name = "disc_prod"
database_id = "你的-D1-ID"
```

### 6.2 国内优化 (必做)

> [!WARNING]
> `*.pages.dev` 在国内不稳定，**必须绑定自定义域名**。

-   购买阿里云/腾讯云域名
-   **绝对禁止**引用任何外部 CDN：
    -   ❌ `fonts.googleapis.com`
    -   ❌ `cdnjs.cloudflare.com`
    -   ❌ `unpkg.com` / `jsdelivr.net`
-   所有图片、字体放 `src/assets` 本地打包

### 6.3 上线前测试 (建议)

部署后，找几个不同地区的朋友用 **4G/5G 移动网络**（重点是移动网络，Wi-Fi 通常没问题）测试能否正常打开。

### 6.4 本地开发

| 命令 | 用途 |
| :--- | :--- |
| `npm run dev` | 纯 UI 开发 |
| `npm run pages:dev` | 全栈模拟 (含 D1 本地 SQLite) |

---

## 7. 管理功能

-   `/admin` 页面 (需输入密码)
-   查看当前提交记录
-   导出 CSV/JSON
-   **一键清空**：重置下一轮测试

---

## 8. 执行计划

| 阶段 | 任务 |
| :--- | :--- |
| 1 | 初始化 Vue 3 + Vite + Pinia + Tailwind |
| 2 | 导出题目数据到 `stores/quiz.js` |
| 3 | 实现 App.vue (流体背景 + 毛玻璃 + Transition) |
| 4 | 实现 Hono 后端 + D1 存储 |
| 5 | 本地全栈测试 → 绑定域名 → 上线 |

---

## 9. 待确认

1.  您是否已有可用于 Cloudflare 的域名？
2.  是否现在开始初始化项目？
