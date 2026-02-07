<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useQuizStore } from '../stores/quiz'

const router = useRouter()
const store = useQuizStore()
const nameInput = ref('')

const startTest = () => {
  if (nameInput.value.trim()) {
    store.setUserName(nameInput.value.trim())
    router.push('/assessment')
  }
}
</script>

<template>
  <div class="flex flex-col items-center justify-center min-h-screen p-6 relative z-10 w-full">
      
    <!-- 欢迎页 -->
    <div class="text-center space-y-10 w-full max-w-lg">
      <div class="space-y-4">
        <h2 class="text-[#CA8A04] font-bold tracking-widest text-sm uppercase">Professional Assessment</h2>
        <h1 class="text-6xl font-extrabold text-[#1C1917] tracking-tight leading-tight">
          DISC<br/>Personality
        </h1>
        <p class="text-[#44403C] text-lg leading-relaxed max-w-sm mx-auto">
          探索您的行为风格。专业、深入、客观的自我认知工具。
        </p>
      </div>
      
      <!-- 姓名输入 Card -->
      <div class="bg-white border border-[#E7E5E4] rounded-2xl p-8 shadow-xl shadow-stone-200/50 transition-all hover:shadow-2xl hover:shadow-stone-200/60">
        <label class="block text-left text-sm font-semibold text-[#1C1917] mb-2 pl-1">开始前，请告诉我您的名字</label>
        <div class="relative group">
          <input 
            v-model="nameInput"
            type="text"
            placeholder="Name"
            class="w-full bg-[#FAFAF9] border-2 border-[#E7E5E4] rounded-lg px-4 py-4 text-[#1C1917] placeholder-stone-400 focus:outline-none focus:border-[#1C1917] transition-colors font-medium text-lg"
            @keyup.enter="startTest"
          />
        </div>
        
        <button 
          @click="startTest"
          :disabled="!nameInput.trim()"
          class="mt-6 w-full py-4 bg-[#CA8A04] hover:bg-[#A16207] text-white rounded-lg text-lg font-bold tracking-wide transition-all active:scale-[0.98] disabled:opacity-50 disabled:cursor-not-allowed shadow-lg shadow-orange-900/10 cursor-pointer"
        >
          START ASSESSMENT
        </button>
      </div>
      
      <p class="text-xs text-stone-400">© DISC Professional Profile</p>
    </div>

  </div>
</template>
