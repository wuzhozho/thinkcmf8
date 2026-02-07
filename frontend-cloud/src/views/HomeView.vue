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
  <div class="flex flex-col items-center justify-center min-h-screen p-6 relative z-10 w-full">
      
    <!-- 欢迎页 -->
    <div class="text-center space-y-10 w-full max-w-lg">
      <div class="space-y-4">
        <h2 class="text-[#CA8A04] font-bold tracking-widest text-sm uppercase">专业行为风格测评</h2>
        <h1 class="text-6xl font-extrabold text-[#1C1917] tracking-tight leading-tight">
          DISC<br/>性格测试
        </h1>
        <p class="text-[#44403C] text-lg leading-relaxed max-w-sm mx-auto">
          探索您的行为风格。专业、深入、客观的自我认知工具。
        </p>
      </div>
      
      <!-- 继续测试 Card -->
      <div v-if="hasSession" class="bg-white border-l-4 border-[#CA8A04] rounded-r-xl p-6 shadow-lg shadow-stone-200/50 text-left mb-6 animate-fade-in-up">
          <h3 class="font-bold text-[#1C1917] text-lg mb-1">欢迎回来, {{ savedName }}</h3>
          <p class="text-[#57534E] text-sm mb-4">您上次完成了 {{ savedProgress }}% 的进度，是否继续？</p>
          <div class="flex gap-4">
              <button 
                  @click="continueTest"
                  class="flex-1 py-2 bg-[#1C1917] text-white rounded-lg font-semibold text-sm hover:bg-stone-800 transition-colors shadow-md"
              >
                  继续测试
              </button>
              <button 
                  @click="hasSession = false"
                  class="px-4 py-2 text-[#57534E] font-medium text-sm hover:text-[#CA8A04] transition-colors"
              >
                  重新开始
              </button>
          </div>
      </div>

      <!-- 姓名输入 Card -->
      <div v-else class="bg-white border border-[#E7E5E4] rounded-2xl p-8 shadow-xl shadow-stone-200/50 transition-all hover:shadow-2xl hover:shadow-stone-200/60">
        <label class="block text-left text-sm font-semibold text-[#1C1917] mb-2 pl-1">开始前，请告诉我您的名字</label>
        <div class="relative group">
          <input 
            v-model="nameInput"
            type="text"
            placeholder="您的名字"
            class="w-full bg-[#FAFAF9] border-2 border-[#E7E5E4] rounded-lg px-4 py-4 text-[#1C1917] placeholder-stone-400 focus:outline-none focus:border-[#1C1917] transition-colors font-medium text-lg"
            @keyup.enter="startTest"
          />
        </div>
        
        <button 
          @click="startTest"
          :disabled="!nameInput.trim()"
          class="mt-6 w-full py-4 bg-[#CA8A04] hover:bg-[#A16207] text-white rounded-lg text-lg font-bold tracking-wide transition-all active:scale-[0.98] disabled:opacity-50 disabled:cursor-not-allowed shadow-lg shadow-orange-900/10 cursor-pointer"
        >
          开始测试
        </button>
      </div>
      <!-- 其他测试入口 -->
      <div class="mt-8 pt-6 border-t border-stone-200">
        <p class="text-sm text-stone-500 mb-3">更多测试</p>
        <router-link 
          to="/brain-test" 
          class="inline-flex items-center gap-2 px-5 py-2.5 bg-gradient-to-r from-purple-500 to-blue-500 text-white rounded-full font-bold text-sm shadow-lg hover:shadow-xl transition-all"
        >
          <span>🧠</span>
          <span>全脑测试</span>
        </router-link>
      </div>
      
      <p class="text-xs text-stone-400 mt-6">© DISC Professional Profile</p>
    </div>

  </div>
</template>
