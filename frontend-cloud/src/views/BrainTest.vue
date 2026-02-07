<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

// 原 PHP 系统的题目数据（原封不动迁移）
const questions = [
  {
    id: 1,
    title: "观察图中的人，是顺时针转？或逆时针转？",
    image: "/images/brain/1.gif",
    answers: [
      { id: 1, answer: "顺时针", score: 1 },
      { id: 2, answer: "逆时针", score: 2 },
    ],
  },
  {
    id: 2,
    title: "上图选项哪个是正确的摆放？",
    image: "/images/brain/2.png",
    answers: [
      { id: 1, answer: "A", score: 2 },
      { id: 2, answer: "B", score: 1 },
    ],
  },
  {
    id: 3,
    title: "上图给你什么感受？",
    image: "/images/brain/3.png",
    answers: [
      { id: 1, answer: "模糊的，眩晕的", score: 2 },
      { id: 2, answer: "恬静的，悠闲地", score: 1 },
    ],
  },
  {
    id: 4,
    title: "上图你会优先帮助谁?",
    image: "/images/brain/4.png",
    answers: [
      { id: 1, answer: "1", score: 1 },
      { id: 2, answer: "2", score: 2 },
      { id: 3, answer: "3", score: 4 },
      { id: 4, answer: "4", score: 3 },
    ],
  },
  {
    id: 5,
    title: "下面四件事分别是水壶开了，电话响了，宝宝哭了，狗在撕沙发，你会先做什么？",
    image: "/images/brain/5.png",
    answers: [
      { id: 1, answer: "1", score: 4 },
      { id: 2, answer: "2", score: 3 },
      { id: 3, answer: "3", score: 1 },
      { id: 4, answer: "4", score: 2 },
    ],
  },
  {
    id: 6,
    title: "上图你最先看到的是什么形象？",
    image: "/images/brain/6.png",
    answers: [
      { id: 1, answer: "苹果", score: 2 },
      { id: 2, answer: "人脸", score: 1 },
    ],
  },
  {
    id: 7,
    title: "上图发生了什么事情？",
    image: "/images/brain/7.png",
    answers: [
      { id: 1, answer: "男子与母亲吵架了", score: 2 },
      { id: 2, answer: "男子有心事儿不知道该不该说", score: 1 },
    ],
  },
  {
    id: 8,
    title: "你从上图墨迹中看到了什么？",
    image: "/images/brain/8.png",
    answers: [
      { id: 1, answer: "一个陀螺；一个建筑物", score: 2 },
      { id: 2, answer: "一个戴帽子的人；一个站立的狗", score: 1 },
    ],
  },
  {
    id: 9,
    title: "你从上图最先看到什么？",
    image: "/images/brain/9.png",
    answers: [
      { id: 1, answer: "骷髅头", score: 2 },
      { id: 2, answer: "两个姑娘", score: 1 },
    ],
  },
  {
    id: 10,
    title: "上图哪个场景令你更兴奋？",
    image: "/images/brain/10.png",
    answers: [
      { id: 1, answer: "A", score: 4 },
      { id: 2, answer: "B", score: 3 },
      { id: 3, answer: "C", score: 2 },
      { id: 4, answer: "D", score: 1 },
    ],
  },
]

const currentIndex = ref(0)
const userAnswers = ref({}) // { questionId: { id, answer, score } }
const showResult = ref(false)

const currentQuestion = computed(() => questions[currentIndex.value])
const progress = computed(() => Math.round((Object.keys(userAnswers.value).length / questions.length) * 100))
const isLast = computed(() => currentIndex.value === questions.length - 1)

const totalScore = computed(() => {
  return Object.values(userAnswers.value).reduce((sum, ans) => sum + ans.score, 0)
})

const resultText = computed(() => {
  const score = totalScore.value
  if (score >= 10 && score <= 18) {
    return {
      title: "惯用右脑",
      description: "通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。"
    }
  } else {
    return {
      title: "惯用左脑",
      description: "通过测试得分可以看出来，你更擅长使用左脑。你在情绪感受方面欠缺，但是在逻辑思维方面有着良好的表现，这反映了你有良好的理性思维。同时，你在想象力方面有些欠缺，但是在事物的组织性方面更加优秀，所以你有较强的统计推理能力。"
    }
  }
})

function selectAnswer(answer) {
  userAnswers.value[currentQuestion.value.id] = answer
  // 自动跳转下一题
  if (currentIndex.value < questions.length - 1) {
    setTimeout(() => {
      currentIndex.value++
    }, 200)
  }
}

function prevQuestion() {
  if (currentIndex.value > 0) {
    currentIndex.value--
  }
}

function nextQuestion() {
  if (!userAnswers.value[currentQuestion.value.id]) {
    alert("请先选择一个答案")
    return
  }
  if (currentIndex.value < questions.length - 1) {
    currentIndex.value++
  }
}

function submit() {
  if (Object.keys(userAnswers.value).length < questions.length) {
    alert("请完成所有题目后再提交")
    return
  }
  showResult.value = true
}

function restart() {
  currentIndex.value = 0
  userAnswers.value = {}
  showResult.value = false
}

function goHome() {
  router.push('/')
}
</script>

<template>
  <div class="min-h-screen bg-[#F5F5F7] text-[#1D1D1F] font-sans selection:bg-indigo-500/20">
    <!-- Dynamic Background -->
    <div class="fixed inset-0 overflow-hidden pointer-events-none z-0">
        <div class="absolute -top-[30%] -left-[10%] w-[70vw] h-[70vw] bg-indigo-200/30 rounded-full blur-[120px] mix-blend-multiply animate-blob"></div>
        <div class="absolute top-[20%] -right-[10%] w-[60vw] h-[60vw] bg-blue-200/30 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-2000"></div>
        <div class="absolute -bottom-[20%] left-[20%] w-[60vw] h-[60vw] bg-violet-200/30 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-4000"></div>
    </div>

    <!-- Header -->
    <header class="fixed top-0 left-0 right-0 z-50 transition-all duration-300 bg-white/70 backdrop-blur-xl border-b border-white/20 supports-[backdrop-filter]:bg-white/60">
      <div class="max-w-4xl mx-auto px-6 h-16 flex items-center justify-between">
        <div class="flex items-center gap-3 group cursor-default">
          <div class="w-10 h-10 rounded-2xl bg-gradient-to-br from-indigo-500 to-violet-600 flex items-center justify-center text-white font-bold text-lg shadow-lg shadow-indigo-500/20 group-hover:scale-105 transition-transform duration-300">
            🧠
          </div>
          <span class="font-bold text-xl tracking-tight text-[#1D1D1F]">全脑优势<span class="text-indigo-600">测评</span></span>
        </div>
        <button 
          @click="goHome" 
          class="px-5 py-2 rounded-full text-sm font-semibold text-slate-500 hover:text-[#1D1D1F] hover:bg-white/50 transition-all duration-300 backdrop-blur-sm"
        >
          退出测试
        </button>
      </div>
    </header>

    <main class="relative z-10 pt-32 pb-20 px-6 max-w-3xl mx-auto">
      <transition
        mode="out-in"
        enter-active-class="transition-all duration-500 ease-out"
        enter-from-class="opacity-0 translate-y-8 scale-95"
        enter-to-class="opacity-100 translate-y-0 scale-100"
        leave-active-class="transition-all duration-300 ease-in"
        leave-from-class="opacity-100 translate-y-0 scale-100"
        leave-to-class="opacity-0 -translate-y-4 scale-95"
      >
        <!-- Quiz Mode -->
        <div v-if="!showResult" key="quiz" class="space-y-8">
          
          <!-- Progress Bar -->
          <div class="flex items-center gap-4 px-2">
            <div class="flex-1 h-3 bg-white/50 backdrop-blur-sm rounded-full overflow-hidden shadow-inner border border-white/20">
              <div 
                class="h-full bg-gradient-to-r from-indigo-500 to-violet-600 rounded-full transition-all duration-700 ease-[cubic-bezier(0.4,0,0.2,1)] shadow-[0_0_10px_rgba(99,102,241,0.4)]"
                :style="{ width: progress + '%' }"
              ></div>
            </div>
            <span class="text-sm font-bold text-slate-400 font-mono w-12 text-right">{{ Math.round(progress) }}%</span>
          </div>

          <!-- Question Card -->
          <div class="bg-white/80 backdrop-blur-2xl rounded-[2.5rem] shadow-[0_30px_60px_-15px_rgba(0,0,0,0.05)] border border-white/60 overflow-hidden relative group hover:shadow-[0_40px_80px_-20px_rgba(0,0,0,0.08)] transition-all duration-500">
            
            <!-- Image Area -->
            <div class="relative bg-gradient-to-b from-slate-50 to-white pt-6 pb-4 px-8 border-b border-slate-100">
               <div class="relative aspect-[16/9] flex items-center justify-center">
                 <img 
                    :src="currentQuestion.image" 
                    :alt="'Question ' + currentQuestion.id" 
                    class="max-h-full max-w-full object-contain drop-shadow-2xl rounded-xl transform transition-transform duration-700 group-hover:scale-[1.02]" 
                 />
               </div>
               <div class="absolute top-4 right-6">
                  <span class="text-5xl font-black text-slate-100 select-none font-mono tracking-tighter/2">
                    {{ String(currentQuestion.id).padStart(2, '0') }}
                  </span>
               </div>
            </div>

            <!-- Content Area -->
            <div class="p-6 md:p-8">
              <h2 class="text-xl md:text-2xl font-bold text-[#1D1D1F] mb-6 leading-snug tracking-tight">
                {{ currentQuestion.title }}
              </h2>

              <!-- Options Grid -->
              <div class="grid gap-3">
                <button
                  v-for="ans in currentQuestion.answers"
                  :key="ans.id"
                  @click="selectAnswer(ans)"
                  :class="[
                    'relative w-full text-left p-4 rounded-xl border transition-all duration-300 group/btn flex items-center gap-4',
                    userAnswers[currentQuestion.id]?.id === ans.id
                      ? 'bg-indigo-600 border-indigo-600 text-white shadow-lg shadow-indigo-500/30 scale-[1.01]'
                      : 'bg-white border-slate-200 text-slate-600 hover:border-indigo-300 hover:bg-indigo-50/30 hover:shadow-md hover:shadow-indigo-500/5'
                  ]"
                >
                    <div 
                        :class="[
                            'w-7 h-7 rounded-full flex items-center justify-center font-bold text-xs transition-colors duration-300 border-2',
                            userAnswers[currentQuestion.id]?.id === ans.id
                            ? 'bg-white text-indigo-600 border-white'
                            : 'bg-slate-100 text-slate-400 border-slate-200 group-hover/btn:border-indigo-300 group-hover/btn:text-indigo-500'
                        ]"
                    >
                        {{ ["A","B","C","D"][ans.id-1] || ans.id }}
                    </div>
                    <span class="text-base font-medium">{{ ans.answer }}</span>
                    
                    <!-- Checkmark Icon -->
                    <div v-if="userAnswers[currentQuestion.id]?.id === ans.id" class="absolute right-4 top-1/2 -translate-y-1/2 animate-scale-in">
                        <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path></svg>
                    </div>
                </button>
              </div>

              <!-- Navigation -->
              <div class="flex justify-between items-center mt-8 pt-6 border-t border-slate-100">
                <button
                    @click="prevQuestion"
                    :disabled="currentIndex === 0"
                    class="px-5 py-2.5 rounded-full text-slate-500 font-semibold hover:text-[#1D1D1F] hover:bg-slate-100 disabled:opacity-30 disabled:cursor-not-allowed transition-all text-sm"
                >
                    <span class="mr-1">←</span> 上一题
                </button>

                <div class="flex gap-4">
                    <button
                        v-if="!isLast"
                        @click="nextQuestion"
                        :disabled="!userAnswers[currentQuestion.id]"
                        class="pl-6 pr-4 py-2.5 bg-[#1D1D1F] text-white rounded-full font-bold shadow-lg shadow-black/10 hover:shadow-xl hover:-translate-y-0.5 hover:bg-black transition-all disabled:opacity-50 disabled:cursor-not-allowed disabled:shadow-none disabled:translate-y-0 flex items-center gap-2 text-sm"
                    >
                        下一题 <span class="text-base">→</span>
                    </button>
                    <button
                        v-else
                        @click="submit"
                        :disabled="!userAnswers[currentQuestion.id]"
                        class="px-8 py-2.5 bg-gradient-to-r from-indigo-600 to-violet-600 text-white rounded-full font-bold shadow-lg shadow-indigo-500/30 hover:shadow-xl hover:-translate-y-0.5 hover:shadow-indigo-500/40 transition-all disabled:opacity-50 disabled:cursor-not-allowed text-sm"
                    >
                        查看结果
                    </button>
                </div>
              </div>

            </div>
          </div>
        </div>

        <!-- Result Mode -->
        <div v-else key="result" class="space-y-8 text-center pt-8">
            <div class="relative inline-block mb-6">
                <div class="absolute inset-0 bg-gradient-to-r from-indigo-500 via-purple-500 to-pink-500 blur-3xl opacity-30 rounded-full animate-pulse-slow"></div>
                <div class="relative w-28 h-28 mx-auto bg-white rounded-[2rem] shadow-2xl flex items-center justify-center text-6xl transform transition-transform hover:scale-110 hover:-rotate-3 duration-500 cursor-pointer">
                    🧠
                </div>
            </div>
            
            <h1 class="text-4xl md:text-6xl font-black text-[#1D1D1F] tracking-tight mb-2">
                {{ resultText.title }}
            </h1>
            <p class="text-lg md:text-xl font-bold text-indigo-600 mb-10 tracking-wide font-mono bg-indigo-50/50 inline-block px-5 py-1.5 rounded-full border border-indigo-100/50">
                总得分 <span class="text-2xl mx-1">{{ totalScore }}</span>
            </p>

            <div class="bg-white/60 backdrop-blur-xl rounded-[2rem] p-8 md:p-10 shadow-[0_20px_50px_-10px_rgba(0,0,0,0.05)] border border-white max-w-2xl mx-auto text-left relative overflow-hidden group">
                <div class="absolute top-0 left-0 w-2 h-full bg-gradient-to-b from-indigo-500 to-violet-600"></div>
                <h3 class="text-base font-bold text-slate-400 uppercase tracking-widest mb-4">分析报告</h3>
                <p class="text-base md:text-lg text-[#1D1D1F] leading-relaxed font-medium">
                    {{ resultText.description }}
                </p>
                <div class="mt-6 flex gap-2 flex-wrap">
                    <span class="px-3 py-1 bg-indigo-50 text-indigo-700 rounded-full text-[10px] font-bold uppercase tracking-wider">思维倾向</span>
                    <span class="px-3 py-1 bg-violet-50 text-violet-700 rounded-full text-[10px] font-bold uppercase tracking-wider">潜能分析</span>
                    <span class="px-3 py-1 bg-blue-50 text-blue-700 rounded-full text-[10px] font-bold uppercase tracking-wider">职业建议</span>
                </div>
            </div>

            <div class="flex flex-col md:flex-row justify-center gap-4 mt-12 pb-20">
                <button 
                  @click="restart" 
                  class="px-6 py-3.5 rounded-full bg-white text-[#1D1D1F] font-bold text-base shadow-[0_10px_20px_-5px_rgba(0,0,0,0.05)] hover:shadow-xl hover:-translate-y-1 transition-all border border-slate-100 ring-1 ring-slate-100"
                >
                  <span class="mr-2">↻</span> 重新测试
                </button>
                <button 
                  @click="goHome" 
                  class="px-8 py-3.5 rounded-full bg-[#1D1D1F] text-white font-bold text-base shadow-xl shadow-black/20 hover:shadow-2xl hover:-translate-y-1 hover:bg-black transition-all flex items-center justify-center gap-2"
                >
                  <span>🏠 返回首页</span>
                </button>
            </div>
        </div>
      </transition>
    </main>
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
