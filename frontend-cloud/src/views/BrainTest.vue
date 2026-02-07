<script setup>
import { ref, computed, onMounted } from 'vue'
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

function quickFill() {
  questions.forEach(q => {
    if (!userAnswers.value[q.id]) {
      const randomAnswer = q.answers[Math.floor(Math.random() * q.answers.length)];
      userAnswers.value[q.id] = randomAnswer;
    }
  });
  // Jump to last question so user can see verify and submit
  currentIndex.value = questions.length - 1;
}

// Lock Logic
const isLocked = ref(true) 
const lockLoading = ref(true)
const lockReason = ref('')
const passwordInput = ref('')

onMounted(async () => {
    try {
        const res = await fetch('/api/verify-brain')
        const data = await res.json()
        if (data.locked) {
             isLocked.value = true
             lockReason.value = data.message || "请输入访问密码"
             if (data.reason === 'expired') {
                 // Expired
                 lockReason.value = data.message
             }
        } else {
            isLocked.value = false
        }
    } catch(e) {
        console.error(e)
        // Fail open or closed? Closed is safer, but for demo maybe open.
        // Let's keep it closed if error prevents check.
    } finally {
        lockLoading.value = false
    }
})

async function unlock() {
    if (!passwordInput.value) return
    try {
        const res = await fetch('/api/verify-brain', {
            method: 'POST',
            headers: {'Content-Type': 'application/json'},
            body: JSON.stringify({ password: passwordInput.value })
        })
        const data = await res.json()
        if (data.success) {
            isLocked.value = false
        } else {
            alert(data.message || "密码错误")
        }
    } catch(e) {
        alert("网络错误")
    }
}
</script>

<template>
  <div class="h-screen w-full bg-[#F5F5F7] text-[#1D1D1F] font-sans selection:bg-indigo-500/20 overflow-hidden flex flex-col relative">
    
    <!-- Lock Screen -->
    <div v-if="isLocked || lockLoading" class="fixed inset-0 z-[100] bg-[#F5F5F7] flex flex-col items-center justify-center p-6 space-y-8 text-center transition-all">
        <div v-if="lockLoading" class="animate-spin rounded-full h-10 w-10 border-b-2 border-stone-800"></div>
        <div v-else class="w-full max-w-sm space-y-6 animate-fade-in-up">
             <div class="text-6xl mb-4">🔒</div>
             <h2 class="text-2xl font-black text-[#1D1D1F]">{{ lockReason || '访问受限' }}</h2>
             
             <div v-if="lockReason !== '测评已停止开放'" class="space-y-4">
                 <p class="text-stone-500 font-medium">本测试需要密码访问</p>
                 <input type="password" v-model="passwordInput" placeholder="请输入密码" class="w-full px-6 py-4 bg-white rounded-2xl border border-stone-200 text-center text-xl font-bold focus:outline-none focus:ring-4 focus:ring-stone-200 transaction-all placeholder:text-stone-300 shadow-sm" @keyup.enter="unlock" />
                 <button @click="unlock" class="w-full py-4 bg-[#1D1D1F] text-white rounded-2xl font-bold text-lg hover:bg-black transition-all shadow-xl hover:shadow-2xl hover:-translate-y-1 active:scale-95">解锁进入</button>
             </div>
             
             <button @click="goHome" class="text-stone-400 font-bold text-sm tracking-widest hover:text-stone-600 transition-colors uppercase mt-8 block mx-auto">返回首页</button>
        </div>
    </div>
    <!-- Dynamic Background -->
    <div class="absolute inset-0 overflow-hidden pointer-events-none z-0">
        <div class="absolute -top-[30%] -left-[10%] w-[70vw] h-[70vw] bg-indigo-200/30 rounded-full blur-[120px] mix-blend-multiply animate-blob"></div>
        <div class="absolute top-[20%] -right-[10%] w-[60vw] h-[60vw] bg-blue-200/30 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-2000"></div>
        <div class="absolute -bottom-[20%] left-[20%] w-[60vw] h-[60vw] bg-violet-200/30 rounded-full blur-[100px] mix-blend-multiply animate-blob animation-delay-4000"></div>
    </div>

    <!-- Header -->
    <header class="relative z-50 shrink-0 h-16 flex items-center justify-between px-6 border-b border-white/20 bg-white/40 backdrop-blur-md">
      <div class="flex items-center gap-3 group cursor-default">
        <div class="w-9 h-9 rounded-xl bg-gradient-to-br from-indigo-500 to-violet-600 flex items-center justify-center text-white font-bold text-base shadow-lg shadow-indigo-500/20 group-hover:scale-105 transition-transform duration-300">
          🧠
        </div>
        <span class="font-bold text-lg tracking-tight text-[#1D1D1F]">全脑优势<span class="text-indigo-600">测评</span></span>
      </div>
      <div class="flex items-center gap-3">
        <button 
          @click="quickFill" 
          class="px-3 py-1.5 rounded-full text-[10px] font-mono border border-indigo-200 text-indigo-400 hover:bg-indigo-50 hover:text-indigo-600 transition-all uppercase tracking-widest"
          title="上帝之手：一键完成"
        >
          ⚡ DEV
        </button>
        <button 
          @click="goHome" 
          class="px-4 py-1.5 rounded-full text-xs font-bold text-slate-500 hover:text-[#1D1D1F] hover:bg-white/50 transition-all duration-300"
        >
          退出
        </button>
      </div>
    </header>

    <!-- Main Content -->
    <main class="relative z-10 flex-1 min-h-0 flex flex-col">
      <transition
        mode="out-in"
        enter-active-class="transition-all duration-500 ease-out"
        enter-from-class="opacity-0 translate-y-4 scale-95"
        enter-to-class="opacity-100 translate-y-0 scale-100"
        leave-active-class="transition-all duration-300 ease-in"
        leave-from-class="opacity-100 translate-y-0 scale-100"
        leave-to-class="opacity-0 -translate-y-4 scale-95"
      >
        <!-- Quiz Mode (Full Screen, No Main Scroll) -->
        <div v-if="!showResult" key="quiz" class="h-full flex flex-col max-w-5xl mx-auto w-full p-4 md:p-6">
          
          <!-- Progress Bar -->
          <div class="shrink-0 mb-4 px-2">
            <div class="flex justify-between text-xs font-bold text-slate-400 uppercase tracking-widest mb-2">
                <span>题目 {{ currentIndex + 1 }} / {{ questions.length }}</span>
                <span>{{ Math.round(progress) }}%</span>
            </div>
            <div class="h-2 bg-white/50 backdrop-blur-sm rounded-full overflow-hidden shadow-inner border border-white/20">
              <div 
                class="h-full bg-gradient-to-r from-indigo-500 to-violet-600 rounded-full transition-all duration-500 ease-out shadow-[0_0_10px_rgba(99,102,241,0.4)]"
                :style="{ width: progress + '%' }"
              ></div>
            </div>
          </div>

          <!-- Question Card Container -->
          <div class="flex-1 min-h-0 bg-white/80 backdrop-blur-2xl rounded-[2rem] shadow-xl border border-white/60 overflow-hidden relative group flex flex-col md:flex-row">
            
            <!-- Image Area -->
            <div class="relative bg-gradient-to-b from-slate-50 to-white p-6 border-b md:border-b-0 md:border-r border-slate-100 flex items-center justify-center shrink-0 h-[40%] md:h-auto md:w-1/2">
               <div class="relative w-full h-full flex items-center justify-center">
                 <img 
                    :src="currentQuestion.image" 
                    :alt="'Question ' + currentQuestion.id" 
                    class="max-h-full max-w-full object-contain drop-shadow-xl rounded-lg" 
                 />
               </div>
               <div class="absolute top-4 right-4 md:top-6 md:right-6">
                  <span class="text-5xl md:text-6xl font-black text-slate-100 select-none font-mono tracking-tighter/2">
                    {{ String(currentQuestion.id).padStart(2, '0') }}
                  </span>
               </div>
            </div>

            <!-- Content Area (Scrollable if needed) -->
            <div class="flex-1 flex flex-col p-5 md:p-8 overflow-y-auto">
              <h2 class="text-lg md:text-2xl font-bold text-[#1D1D1F] mb-6 leading-snug tracking-tight shrink-0">
                {{ currentQuestion.title }}
              </h2>

              <!-- Options Grid -->
              <div class="grid gap-3 flex-1 content-start">
                <button
                  v-for="ans in currentQuestion.answers"
                  :key="ans.id"
                  @click="selectAnswer(ans)"
                  :class="[
                    'relative w-full text-left p-3.5 md:p-4 rounded-xl border transition-all duration-200 group/btn flex items-center gap-3 md:gap-4',
                    userAnswers[currentQuestion.id]?.id === ans.id
                      ? 'bg-indigo-600 border-indigo-600 text-white shadow-md shadow-indigo-500/30 scale-[1.01]'
                      : 'bg-white border-slate-200 text-slate-600 hover:border-indigo-300 hover:bg-indigo-50/30 hover:shadow-sm'
                  ]"
                >
                    <div 
                        :class="[
                            'w-6 h-6 md:w-7 md:h-7 rounded-full flex items-center justify-center font-bold text-[10px] md:text-xs transition-colors duration-300 border-2 shrink-0',
                            userAnswers[currentQuestion.id]?.id === ans.id
                            ? 'bg-white text-indigo-600 border-white'
                            : 'bg-slate-100 text-slate-400 border-slate-200 group-hover/btn:border-indigo-300 group-hover/btn:text-indigo-500'
                        ]"
                    >
                        {{ ["A","B","C","D"][ans.id-1] || ans.id }}
                    </div>
                    <span class="text-sm md:text-base font-medium">{{ ans.answer }}</span>
                    
                    <!-- Checkmark Icon -->
                    <div v-if="userAnswers[currentQuestion.id]?.id === ans.id" class="absolute right-4 top-1/2 -translate-y-1/2 animate-scale-in">
                        <svg class="w-4 h-4 md:w-5 md:h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path></svg>
                    </div>
                </button>
              </div>

              <!-- Navigation -->
              <div class="flex justify-between items-center mt-6 pt-4 border-t border-slate-100 shrink-0">
                <button
                    @click="prevQuestion"
                    :disabled="currentIndex === 0"
                    class="px-4 py-2 rounded-full text-slate-500 font-bold hover:text-[#1D1D1F] hover:bg-slate-100 disabled:opacity-30 disabled:cursor-not-allowed transition-all text-xs md:text-sm"
                >
                    <span class="mr-1">←</span> 上一题
                </button>

                <div class="flex gap-3">
                    <button
                        v-if="!isLast"
                        @click="nextQuestion"
                        :disabled="!userAnswers[currentQuestion.id]"
                        class="pl-5 pr-3 py-2 bg-[#1D1D1F] text-white rounded-full font-bold shadow-md shadow-black/10 hover:shadow-lg hover:-translate-y-0.5 hover:bg-black transition-all disabled:opacity-50 disabled:cursor-not-allowed disabled:shadow-none disabled:translate-y-0 flex items-center gap-1 text-xs md:text-sm"
                    >
                        下一题 <span class="text-sm md:text-base">→</span>
                    </button>
                    <button
                        v-else
                        @click="submit"
                        :disabled="!userAnswers[currentQuestion.id]"
                        class="px-6 py-2 bg-gradient-to-r from-indigo-600 to-violet-600 text-white rounded-full font-bold shadow-md shadow-indigo-500/30 hover:shadow-lg hover:-translate-y-0.5 hover:shadow-indigo-500/40 transition-all disabled:opacity-50 disabled:cursor-not-allowed text-xs md:text-sm"
                    >
                        查看结果
                    </button>
                </div>
              </div>

            </div>
          </div>
        </div>

        <!-- Result Mode (Scrollable) -->
        <div v-else key="result" class="h-full overflow-y-auto no-scrollbar pb-20 px-4 md:px-0">
             <div class="max-w-2xl mx-auto space-y-8 text-center pt-8">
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

                <div class="bg-white/60 backdrop-blur-xl rounded-[2rem] p-8 md:p-10 shadow-[0_20px_50px_-10px_rgba(0,0,0,0.05)] border border-white text-left relative overflow-hidden group">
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

                <div class="flex flex-col md:flex-row justify-center gap-4 mt-12">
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
