<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useQuizStore } from '../stores/quiz'

const router = useRouter()
const store = useQuizStore()
const nameInput = ref('')
const hasSession = ref(false)
const savedName = ref('')
const savedProgress = ref(0)

// Check for existing session
if (store.userName && !store.isFinished && Object.keys(store.answers).length > 0) {
    hasSession.value = true
    savedName.value = store.userName
    savedProgress.value = Math.round((Object.keys(store.answers).length / store.questions.length) * 100)
}

const startTest = () => {
  if (nameInput.value.trim()) {
    store.reset()
    store.setUserName(nameInput.value.trim())
    router.push('/assessment')
  }
}

const continueTest = () => {
    router.push('/assessment')
}
</script>

<template>
  <div class="flex flex-col items-center justify-center h-screen w-full overflow-hidden bg-[#F5F5F7] font-sans selection:bg-orange-500/20 relative">
      
    <!-- Dynamic Background -->
    <div class="absolute inset-0 overflow-hidden pointer-events-none z-0">
        <div class="absolute -top-[30%] -left-[10%] w-[70vw] h-[70vw] bg-orange-200/40 rounded-full blur-[120px] mix-blend-multiply animate-blob"></div>
        <div class="absolute top-[20%] -right-[10%] w-[60vw] h-[60vw] bg-amber-200/40 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-2000"></div>
        <div class="absolute -bottom-[20%] left-[20%] w-[60vw] h-[60vw] bg-yellow-200/40 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-4000"></div>
    </div>

    <!-- 欢迎页 -->
    <div class="relative z-10 text-center space-y-6 md:space-y-8 w-full max-w-lg px-6 flex flex-col justify-center h-full">
      <div class="space-y-4 shrink-0">
        <div class="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-white/50 backdrop-blur-md border border-white/20 shadow-sm mb-2">
            <span class="w-2 h-2 rounded-full bg-orange-500 animate-pulse"></span>
            <h2 class="text-orange-600/80 font-bold tracking-widest text-xs uppercase">专业行为风格测评</h2>
        </div>
        <h1 class="text-5xl md:text-6xl font-black text-[#1D1D1F] tracking-tighter leading-[0.9] drop-shadow-sm">
          DISC<br/>
          <span class="text-transparent bg-clip-text bg-gradient-to-r from-orange-600 to-amber-500">性格测试</span>
        </h1>
        <p class="text-[#1D1D1F]/60 text-base md:text-lg leading-relaxed max-w-sm mx-auto font-medium">
          探索行为风格的奥秘。<br>专业、深入、客观的自我认知工具。
        </p>
      </div>
      
      <!-- 继续测试 Card -->
      <div v-if="hasSession" class="bg-white/70 backdrop-blur-xl border border-white/40 rounded-3xl p-6 shadow-[0_20px_40px_-10px_rgba(0,0,0,0.05)] text-left relative overflow-hidden group shrink-0">
          <div class="absolute top-0 left-0 w-1 h-full bg-gradient-to-b from-orange-500 to-amber-500"></div>
          <h3 class="font-bold text-[#1D1D1F] text-xl mb-2 flex items-center gap-2">
            👋 欢迎回来, {{ savedName }}
          </h3>
          <p class="text-[#1D1D1F]/60 text-sm mb-5 font-medium">您上次完成了 <span class="text-orange-600 font-bold">{{ savedProgress }}%</span> 的进度，是否继续？</p>
          <div class="flex gap-4">
              <button 
                  @click="continueTest"
                  class="flex-1 py-3 bg-[#1D1D1F] text-white rounded-xl font-bold text-sm hover:bg-black hover:shadow-lg hover:-translate-y-0.5 transition-all shadow-md group-hover:shadow-xl"
              >
                  继续测试
              </button>
              <button 
                  @click="hasSession = false"
                  class="px-5 py-3 text-slate-500 font-bold text-sm hover:text-[#1D1D1F] hover:bg-white/50 rounded-xl transition-all"
              >
                  重新开始
              </button>
          </div>
      </div>

      <!-- 姓名输入 Card -->
      <div v-else class="bg-white/70 backdrop-blur-xl border border-white/40 rounded-[2rem] p-6 md:p-8 shadow-[0_30px_60px_-15px_rgba(0,0,0,0.05)] transition-all hover:shadow-[0_40px_80px_-20px_rgba(0,0,0,0.08)] hover:-translate-y-1 duration-500 group shrink-0">
        <label class="block text-left text-sm font-bold text-[#1D1D1F]/80 mb-3 pl-1 uppercase tracking-wider">开启自我探索之旅</label>
        <div class="relative group/input">
          <input 
            v-model="nameInput"
            type="text"
            placeholder="请输入您的名字"
            class="w-full bg-white/50 border border-transparent rounded-2xl px-6 py-4 text-[#1D1D1F] placeholder-slate-400 focus:outline-none focus:bg-white focus:shadow-[0_0_0_4px_rgba(249,115,22,0.1)] transition-all font-bold text-xl text-center tracking-wide"
            @keyup.enter="startTest"
          />
        </div>
        
        <button 
          @click="startTest"
          :disabled="!nameInput.trim()"
          class="mt-5 w-full py-3.5 bg-gradient-to-r from-orange-600 to-amber-500 hover:to-orange-600 text-white rounded-2xl text-lg font-black tracking-wide transition-all active:scale-[0.98] disabled:opacity-50 disabled:cursor-not-allowed shadow-[0_10px_20px_-5px_rgba(249,115,22,0.3)] hover:shadow-[0_20px_30px_-10px_rgba(249,115,22,0.4)] hover:-translate-y-0.5"
        >
          开始测试
        </button>
      </div>
      
      <!-- 其他测试入口 -->
      <div class="mt-8 md:mt-10 shrink-0">
        <p class="text-xs font-bold text-[#1D1D1F]/40 uppercase tracking-widest mb-4">更多精彩测试</p>
        <div class="flex justify-center">
            <router-link 
            to="/brain-test" 
            class="group relative inline-flex items-center gap-3 pl-2 pr-6 py-2 bg-white/40 backdrop-blur-md rounded-full border border-white/30 text-[#1D1D1F] font-bold text-sm shadow-sm hover:bg-white/80 hover:shadow-lg hover:-translate-y-0.5 transition-all duration-300"
            >
            <div class="w-8 h-8 rounded-full bg-gradient-to-br from-indigo-500 to-violet-600 flex items-center justify-center text-white shadow-md group-hover:scale-110 transition-transform">
                🧠
            </div>
            <div class="flex flex-col text-left">
                <span class="text-[10px] text-slate-500 font-bold uppercase tracking-wider leading-tight">最新上线</span>
                <span class="text-indigo-900 group-hover:text-indigo-600 transition-colors">全脑优势测评</span>
            </div>
            <div class="absolute -right-1 -top-1 w-3 h-3 bg-red-500 rounded-full border-2 border-[#F5F5F7]"></div>
            </router-link>
        </div>
      </div>
      
      <p class="text-[10px] font-bold text-[#1D1D1F]/20 mt-8 md:mt-10 tracking-widest uppercase shrink-0">© DISC Professional Profile By Antigravity</p>
      <div class="mt-2 text-[10px] text-[#1D1D1F]/10 hover:text-[#1D1D1F]/40 transition-colors cursor-pointer select-none" @dblclick="router.push('/admin')">
          Manage
      </div>
    </div>

  </div>
</template>

<style scoped>
@keyframes blob {
  0% { transform: translate(0px, 0px) scale(1); }
  33% { transform: translate(30px, -50px) scale(1.1); }
  66% { transform: translate(-20px, 20px) scale(0.9); }
  100% { transform: translate(0px, 0px) scale(1); }
}
.animate-blob {
  animation: blob 7s infinite;
}
.animation-delay-2000 {
  animation-delay: 2s;
}
.animation-delay-4000 {
  animation-delay: 4s;
}
</style>
