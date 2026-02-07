<script setup>
import { ref, computed } from 'vue'
import { useQuizStore } from './stores/quiz'

const store = useQuizStore()
const started = ref(false)
const nameInput = ref('')

const showResult = computed(() => store.result !== null)
const currentQuestion = computed(() => store.currentQuestion)
const progress = computed(() => store.progress)

const startTest = () => {
  if (nameInput.value.trim()) {
    store.setUserName(nameInput.value.trim())
    started.value = true
  }
}

const selectOption = (val) => {
  store.selectOption(val)
}

const restart = () => {
  store.reset()
  started.value = false
  nameInput.value = ''
}

// 提交结果到服务器 (后续实现)
const submitResult = async () => {
  // TODO: POST to /api/submit
  console.log('Submitting:', {
    user_name: store.userName,
    answers: store.answers,
    result: store.result
  })
}
</script>

<template>
  <div class="min-h-screen bg-gray-900 text-white overflow-hidden relative font-sans select-none">
    <!-- 动态流体背景 -->
    <div class="absolute top-0 left-0 w-full h-full overflow-hidden -z-10">
      <div class="absolute top-[-10%] left-[-10%] w-96 h-96 bg-purple-600 rounded-full mix-blend-multiply filter blur-3xl opacity-50 animate-blob"></div>
      <div class="absolute top-[-10%] right-[-10%] w-96 h-96 bg-blue-600 rounded-full mix-blend-multiply filter blur-3xl opacity-50 animate-blob animation-delay-2000"></div>
      <div class="absolute bottom-[-20%] left-[20%] w-96 h-96 bg-pink-600 rounded-full mix-blend-multiply filter blur-3xl opacity-50 animate-blob animation-delay-4000"></div>
    </div>

    <!-- 进度条 -->
    <div 
      v-if="started && !showResult" 
      class="fixed top-0 left-0 w-full h-1.5 bg-white/10 z-50"
    >
      <div 
        class="h-full bg-gradient-to-r from-blue-400 to-purple-500 transition-all duration-500 ease-out"
        :style="{ width: progress + '%' }"
      ></div>
    </div>

    <!-- 主容器 -->
    <div class="flex flex-col items-center justify-center min-h-screen p-6">
      
      <!-- 1. 欢迎页 -->
      <div v-if="!started" class="text-center space-y-8 w-full max-w-md">
        <h1 class="text-5xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-blue-200 to-pink-200">
          DISC 性格测试
        </h1>
        <p class="text-gray-300 text-lg">探索你未知的潜能</p>
        
        <!-- 姓名输入 -->
        <div class="bg-white/10 backdrop-blur-xl border border-white/20 rounded-2xl p-6">
          <input 
            v-model="nameInput"
            type="text"
            placeholder="请输入您的姓名"
            class="w-full bg-white/5 border border-white/10 rounded-xl px-4 py-3 text-white placeholder-gray-400 focus:outline-none focus:border-purple-400 transition-colors"
            @keyup.enter="startTest"
          />
        </div>
        
        <button 
          @click="startTest"
          :disabled="!nameInput.trim()"
          class="px-10 py-4 bg-white/10 backdrop-blur-md border border-white/20 rounded-full text-xl font-bold hover:bg-white/20 active:scale-95 transition-all shadow-[0_0_20px_rgba(255,255,255,0.2)] disabled:opacity-50 disabled:cursor-not-allowed cursor-pointer"
        >
          开始探索
        </button>
      </div>

      <!-- 2. 答题卡片 -->
      <Transition name="slide" mode="out-in">
        <div 
          v-if="started && !showResult && currentQuestion" 
          :key="store.currentStep"
          class="w-full max-w-md bg-white/10 backdrop-blur-xl border border-white/20 rounded-3xl p-8 shadow-2xl"
        >
          <!-- 题号 -->
          <div class="text-gray-400 text-sm mb-2">
            {{ store.currentStep + 1 }} / {{ store.totalQuestions }}
          </div>
          
          <!-- 题目 -->
          <h2 class="text-2xl font-bold mb-8 leading-relaxed">
            {{ currentQuestion.title }}
          </h2>

          <!-- 选项列表 -->
          <div class="space-y-4">
            <div 
              v-for="(opt, idx) in currentQuestion.options" 
              :key="idx"
              @click="selectOption(opt.val)"
              class="group relative p-4 rounded-xl border border-white/10 bg-white/5 hover:bg-white/20 active:bg-white/30 transition-all cursor-pointer active:scale-[0.98]"
            >
              <span class="text-lg font-medium">{{ opt.text }}</span>
            </div>
          </div>
        </div>
      </Transition>

      <!-- 3. 结果页 -->
      <Transition name="slide" mode="out-in">
        <div v-if="showResult" class="text-center w-full max-w-md space-y-6">
          <div class="bg-white/10 backdrop-blur-xl border border-white/20 rounded-3xl p-8 shadow-2xl">
            <h3 class="text-xl text-gray-300">{{ store.userName }}，你的性格类型是</h3>
            <h1 class="text-5xl font-bold text-transparent bg-clip-text bg-gradient-to-r from-yellow-300 to-pink-500 my-4">
              {{ store.result.type }}
            </h1>
            <p class="text-left text-gray-200 leading-7 mt-6">
              {{ store.result.desc }}
            </p>
            
            <!-- 分数详情 -->
            <div class="mt-6 grid grid-cols-4 gap-2">
              <div v-for="(score, key) in store.result.scores" :key="key" class="text-center">
                <div class="text-2xl font-bold text-purple-300">{{ score }}</div>
                <div class="text-gray-400 text-sm">{{ key }}</div>
              </div>
            </div>
          </div>
          
          <button 
            @click="restart" 
            class="text-gray-400 underline hover:text-white transition-colors cursor-pointer"
          >
            再测一次
          </button>
        </div>
      </Transition>

    </div>
  </div>
</template>
