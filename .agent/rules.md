# 项目级 AI 协作规则 (Project Specific AI Rules)

## 0. 运行环境配置 (Environment)
> **⚠️ 铁律 (IRON RULE)**: 
> 1. **操作系统**: Windows 11 (PowerShell)。
> 2. **工作目录区分**:
>    - **Vue 前端**: 所有 Vue 3 相关操作对应的根目录为 `e:\xm\thinkcmf-v8.0.1\frontend-cloud`。
>    - **ThinkCMF 后端**: 根目录为 `e:\xm\thinkcmf-v8.0.1`。
> 3. **依赖管理**: 
>    - 前端严禁混用 `yarn` / `pnpm`，统一使用 `npm`。
>    - 安装新依赖前必须通知用户，除非是为了修复致命错误。

- **常用指令**:
  - 启动 Vue 开发服: `cd frontend-cloud; npm run dev`
  - 构建 Vue 生产包: `cd frontend-cloud; npm run build`
  - 数据处理脚本: `cd frontend-cloud; node scripts/convert_data.cjs`

## 1. 核心原则 (Core Principles)
- **沟通语言**: 中文 (Chinese).
- **代码风格**:
  - **JS/Vue**: 严格使用 Vue 3 Composition API (`<script setup>`)，禁止 Vue 2 Options API。
  - **CSS**: 全面拥抱 Tailwind CSS (v4)，禁止手写大量 CSS 文件，除非是复杂的动画 keyframes。
- **任务管理**: 必须实时维护 `task.md`，记录进度与变更。

## 2. 技术栈红线 (Tech Stack)
### ✅ 强制使用 (Frontend-Cloud)
- **框架**: Vue 3 + Vite.
- **状态管理**: Pinia (配合 pinia-plugin-persistedstate).
- **样式库**: Tailwind CSS.
- **路由**: Vue Router.
- **图标/资源**: 本地资源优先，尽量避免受限的外部 CDN。

### ❌ 严禁使用
- **严禁** 在 `frontend-cloud` 中引入 jQuery 或 Bootstrap (这是旧代码的包袱，别带进来)。
- **严禁** 使用 Class Styke Component。
- **严禁** 将 Vue 代码直接混写在 PHP 模板 (`.html`) 中 (应通过 API 通信)。

## 3. UI/UX 设计规范 (UI/UX Standards)
> **设计目标**: "Airline Premium" —— 专业、克制、高端。
> **核心参考**: `.agent/design-system/disc-test/MASTER.md`

- **配色体系 (Premium Minimal)**:
  - **主背景**: `#FAFAF9` (Stone-50/Warm White) —— 摒弃深色背景，回归专业文档感。
  - **主文本**: `#1C1917` (Stone-900) —— 极致的阅读清晰度。
  - **强调色**: `#CA8A04` (Yellow-600/Gold) —— 用于主要按钮 (CTA) 和高亮。
  - **辅助色**: `#44403C` (Stone-700) —— 用于次级文本和边框。
- **视觉语言**:
  - **字体**: Inter (以及系统默认 sans-serif)，强调字重对比 (Bold Headings vs Regular Text)。
  - **卡片**: 纯白背景 + 极淡的阴影 (`bg-white shadow-sm border border-stone-200`)。
  - **阴影**: 使用 diffused shadows (`shadow-xl`) 让层级自然浮起，而非 neon glow。
- **交互细节**:
  - 按钮: 纯色块，无渐变，圆角适中 (`rounded-lg`)。
  - 输入框: 极简边框，Focus 时使用黑色或金色边框强调。

## 4. 特殊文件路径
- **DISC 核心逻辑**: `frontend-cloud/src/utils/discScoring.js`
- **DISC 数据源**: `frontend-cloud/src/utils/discData.json`
- **Vue 入口**: `frontend-cloud/src/main.js`
