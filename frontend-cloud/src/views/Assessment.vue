<template>
  <div class="assessment-page h-screen w-full bg-[#FAFAF9] flex flex-col overflow-hidden relative">
      <!-- Lock Screen -->
    <div v-if="isLocked || lockLoading" class="fixed inset-0 z-[100] bg-[#FAFAF9] flex flex-col items-center justify-center p-6 space-y-8 text-center transition-all">
        <div v-if="lockLoading" class="animate-spin rounded-full h-10 w-10 border-b-2 border-stone-800"></div>
        <div v-else class="w-full max-w-sm space-y-6 animate-fade-in-up">
             <div class="text-6xl mb-4">🔒</div>
             <h2 class="text-2xl font-black text-stone-900">{{ lockReason || '访问受限' }}</h2>
             
             <div v-if="lockReasonCode !== 'not_started' && lockReasonCode !== 'expired'" class="space-y-4">
                 <p class="text-stone-500 font-medium">本测试需要密码访问</p>
                 <input type="password" v-model="passwordInput" placeholder="请输入密码" class="w-full px-6 py-4 bg-white rounded-2xl border border-stone-200 text-center text-xl font-bold focus:outline-none focus:ring-4 focus:ring-stone-200 transaction-all placeholder:text-stone-300 shadow-sm" @keyup.enter="unlock" />
                 <button @click="unlock" class="w-full py-4 bg-stone-900 text-white rounded-2xl font-bold text-lg hover:bg-black transition-all shadow-xl hover:shadow-2xl hover:-translate-y-1 active:scale-95">解锁进入</button>
             </div>
             
             <router-link to="/" class="text-stone-400 font-bold text-sm tracking-widest hover:text-stone-600 transition-colors uppercase mt-8 block mx-auto">返回首页</router-link>
        </div>
    </div>
    <!-- Header/Nav -->
    <div class="shrink-0 bg-white/80 backdrop-blur-md shadow-sm border-b border-black/5 z-50">
        <div class="max-w-5xl mx-auto px-6 py-4 flex justify-between items-center">
            <h1 class="text-lg font-bold text-stone-900 tracking-tight flex items-center gap-2">
                <span class="w-8 h-8 bg-stone-900 text-white rounded-lg flex items-center justify-center font-serif italic font-black text-xl">D</span>
                <span>DISC <span class="text-amber-600 font-normal">测评</span></span>
            </h1>
            <div class="flex items-center gap-4">
                <button @click="quickFill" class="text-[10px] font-mono text-stone-300 hover:text-amber-500 transition-colors uppercase tracking-widest border border-stone-100 px-2 py-1 rounded" title="上帝之手：一键完成">⚡ DEV</button>
                <router-link to="/" class="text-xs font-bold text-stone-500 hover:text-stone-900 uppercase tracking-widest transition-colors">退出</router-link>
            </div>
        </div>
    </div>

    <!-- Main Content Area (Scrollable) -->
    <div class="flex-1 overflow-y-scroll relative w-full scrollbar-thin scrollbar-thumb-stone-200 scrollbar-track-transparent">
      <div class="max-w-3xl mx-auto px-6 py-8 md:py-12 transition-all duration-500 min-h-full flex flex-col justify-center">
      
      <Toast ref="toastRef" />
      <Modal 
         :show="showRestartModal" 
         title="重新开始" 
         message="确定要重新开始吗？当前进度将丢失。" 
         confirmText="重开"
         @confirm="confirmRestart"
         @cancel="showRestartModal = false"
      />

      <!-- Loading State -->
      <div v-if="!quizStore" class="flex justify-center py-20">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-stone-900"></div>
      </div>

      <!-- Quiz Mode -->
      <div v-else-if="!result" class="animate-fade-in-up pb-10 w-full">
        
        <!-- Progress Header -->
        <div class="mb-6 md:mb-10">
            <div class="flex justify-between items-end mb-3">
                <div class="flex flex-col">
                    <span class="text-stone-400 text-xs font-bold tracking-widest mb-1">第</span>
                    <span class="text-3xl font-black text-stone-900 font-serif leading-none">{{ currentQIdx + 1 }}<span class="text-stone-300 text-lg font-sans font-normal">/ {{ totalQ }} 题</span></span>
                </div>
                <span class="text-amber-600 text-sm font-bold">{{ progress }}% 完成</span>
            </div>
            <div class="w-full h-1 bg-stone-200 rounded-full overflow-hidden">
                <div class="h-full bg-stone-900 transition-all duration-500 ease-out" :style="{ width: progress + '%' }"></div>
            </div>
        </div>

        <div v-if="currentQuestion" class="bg-white rounded-2xl shadow-xl shadow-stone-200/50 p-5 md:p-8 border border-white/50 ring-1 ring-black/5 relative overflow-hidden transition-all duration-300">
            <!-- Decorative background element -->
            <div class="absolute -top-10 -right-10 w-40 h-40 bg-amber-50 rounded-full blur-3xl opacity-50 pointer-events-none"></div>

            <div class="relative z-10 text-center mb-6">
                 <h2 class="text-lg md:text-xl font-bold text-stone-900 mb-2">请选择最符合您的描述</h2>
                 <p class="text-stone-500 text-sm md:text-base">
                     <span class="inline-block px-2 py-0.5 bg-stone-100 rounded text-stone-700 font-bold border border-stone-200 text-xs align-middle mr-1">M</span> 最像我
                     <span class="mx-2 text-stone-300">|</span>
                     <span class="inline-block px-2 py-0.5 bg-white border border-stone-300 rounded text-stone-400 font-bold text-xs align-middle mr-1">L</span> 最不像我
                 </p>
            </div>
            
            <!-- Cards Grid Layout -->
            <div class="space-y-1">
                <!-- Header Row (Hidden on mobile, visible on tablet+) -->
                <div class="hidden md:grid grid-cols-12 gap-4 px-4 pb-2 text-xs font-bold text-stone-400 uppercase tracking-widest">
                    <div class="col-span-8">形容词</div>
                    <div class="col-span-2 text-center">最像我</div>
                    <div class="col-span-2 text-center">最不像我</div>
                </div>

                <!-- Option Cards -->
                <div v-for="(opt, idx) in currentQuestion.options" :key="idx" 
                    class="group relative py-3 px-3 md:p-4 rounded-xl transition-all duration-200 border border-transparent hover:bg-stone-50 hover:border-stone-100"
                    :class="{'bg-stone-50 border-stone-100': currentAnswer?.m === idx + 1 || currentAnswer?.l === idx + 1}"
                >
                    <!-- Desktop Layout -->
                    <div class="hidden md:grid grid-cols-12 gap-4 items-center">
                        <!-- Label -->
                        <div class="col-span-8">
                            <span class="text-xl font-medium text-stone-700 group-hover:text-stone-900 transition-colors">{{ opt }}</span>
                        </div>
                        
                        <!-- Most Radio -->
                        <div class="col-span-2 flex justify-center">
                            <label class="cursor-pointer p-2 rounded-full hover:bg-amber-50 transition-colors" 
                                :class="{'opacity-20 cursor-not-allowed pointer-events-none': currentAnswer?.l === idx + 1}"
                                title="最像我">
                                <input type="radio" :name="'m-'+currentQuestion.id" 
                                    :checked="currentAnswer?.m === idx + 1"
                                    :disabled="currentAnswer?.l === idx + 1"
                                    @change="selectOption('m', idx + 1)"
                                    class="peer sr-only" />
                                <div class="w-8 h-8 rounded-full border-2 border-stone-200 flex items-center justify-center transition-all bg-white text-transparent peer-checked:border-stone-900 peer-checked:bg-stone-900 peer-checked:text-white peer-checked:scale-110 shadow-sm">
                                    <span class="text-xs font-bold">M</span>
                                </div>
                            </label>
                        </div>

                        <!-- Least Radio -->
                        <div class="col-span-2 flex justify-center">
                            <label class="cursor-pointer p-2 rounded-full hover:bg-stone-100 transition-colors" 
                                :class="{'opacity-20 cursor-not-allowed pointer-events-none': currentAnswer?.m === idx + 1}"
                                title="最不像我">
                                <input type="radio" :name="'l-'+currentQuestion.id" 
                                    :checked="currentAnswer?.l === idx + 1"
                                    :disabled="currentAnswer?.m === idx + 1"
                                    @change="selectOption('l', idx + 1)"
                                    class="peer sr-only" />
                                <div class="w-8 h-8 rounded-full border-2 border-stone-200 flex items-center justify-center transition-all bg-white text-transparent peer-checked:border-stone-400 peer-checked:bg-stone-400 peer-checked:text-white peer-checked:scale-110 shadow-sm">
                                    <span class="text-xs font-bold">L</span>
                                </div>
                            </label>
                        </div>
                    </div>

                    <!-- Mobile Layout -->
                    <div class="flex md:hidden items-center justify-between gap-4">
                        <!-- Label -->
                        <span class="text-lg font-medium text-stone-700 flex-1">{{ opt }}</span>
                        
                        <!-- Buttons Row -->
                        <div class="flex items-center gap-2">
                            <!-- Most Radio -->
                            <label class="cursor-pointer p-1.5 rounded-full hover:bg-amber-50 transition-colors" 
                                :class="{'opacity-20 cursor-not-allowed pointer-events-none': currentAnswer?.l === idx + 1}"
                                title="最像我">
                                <input type="radio" :name="'m-mobile-'+currentQuestion.id+'-'+idx" 
                                    :checked="currentAnswer?.m === idx + 1"
                                    :disabled="currentAnswer?.l === idx + 1"
                                    @change="selectOption('m', idx + 1)"
                                    class="peer sr-only" />
                                <div class="w-10 h-10 rounded-full border-2 border-stone-200 flex items-center justify-center transition-all bg-white text-transparent peer-checked:border-stone-900 peer-checked:bg-stone-900 peer-checked:text-white shadow-sm">
                                    <span class="text-xs font-bold">M</span>
                                </div>
                            </label>

                            <!-- Least Radio -->
                            <label class="cursor-pointer p-1.5 rounded-full hover:bg-stone-100 transition-colors" 
                                :class="{'opacity-20 cursor-not-allowed pointer-events-none': currentAnswer?.m === idx + 1}"
                                title="最不像我">
                                <input type="radio" :name="'l-mobile-'+currentQuestion.id+'-'+idx" 
                                    :checked="currentAnswer?.l === idx + 1"
                                    :disabled="currentAnswer?.m === idx + 1"
                                    @change="selectOption('l', idx + 1)"
                                    class="peer sr-only" />
                                <div class="w-10 h-10 rounded-full border-2 border-stone-200 flex items-center justify-center transition-all bg-white text-transparent peer-checked:border-stone-400 peer-checked:bg-stone-400 peer-checked:text-white shadow-sm">
                                    <span class="text-xs font-bold">L</span>
                                </div>
                            </label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Navigation -->
            <div class="flex justify-between mt-8 pt-6 border-t border-stone-100">
                <button @click="quizStore.prevQuestion()" 
                    :disabled="currentQIdx === 0"
                    class="group flex items-center gap-2 px-4 py-2 text-stone-400 font-bold text-sm tracking-widest uppercase hover:text-stone-900 disabled:opacity-30 disabled:hover:text-stone-400 transition-colors">
                    <span class="group-hover:-translate-x-1 transition-transform">←</span> 上一题
                </button>

                <button @click="handleNext" 
                    class="group relative px-10 py-4 bg-stone-900 text-white rounded-full shadow-xl shadow-stone-900/20 hover:bg-black hover:scale-105 hover:shadow-2xl hover:shadow-stone-900/30 transition-all duration-300 font-bold tracking-wider text-sm flex items-center gap-2 overflow-hidden">
                    <span class="relative z-10">{{ isLast ? '完成测评' : '下一题' }}</span>
                    <span v-if="!isLast" class="relative z-10 group-hover:translate-x-1 transition-transform">→</span>
                    <!-- Button Glow Effect -->
                    <div class="absolute inset-0 bg-gradient-to-r from-transparent via-white/10 to-transparent translate-x-[-100%] group-hover:translate-x-[100%] transition-transform duration-700"></div>
                </button>
            </div>
        </div>
      </div>

      <!-- Result Mode -->
      <div v-else class="space-y-12 animate-fade-in-up pb-20 w-full">
          
          <!-- Hero Result Card -->
          <div class="relative bg-white rounded-2xl shadow-2xl shadow-stone-300/60 p-6 md:p-12 text-center border border-white/50 overflow-hidden">
              <div class="absolute top-0 left-0 w-full h-2 bg-gradient-to-r from-amber-400 via-orange-500 to-amber-400"></div>
              <div class="absolute -top-24 -left-24 w-64 h-64 bg-amber-100 rounded-full blur-3xl opacity-40 mix-blend-multiply"></div>
              <div class="absolute -top-24 -right-24 w-64 h-64 bg-stone-100 rounded-full blur-3xl opacity-60 mix-blend-multiply"></div>

              <div class="relative z-10">
                <h2 class="text-xs font-black text-amber-600 tracking-[0.3em] uppercase mb-6">测评完成</h2>
                
                <div class="mb-6 md:mb-8">
                    <h1 class="text-4xl md:text-6xl font-black text-stone-900 mb-2 tracking-tight whitespace-nowrap">{{ result.resultName }}</h1>
                    <div class="w-16 md:w-24 h-1 bg-stone-900 mx-auto rounded-full opacity-10"></div>
                </div>

                <p class="text-stone-500 max-w-md mx-auto text-base md:text-lg leading-relaxed">
                    根据您的回答，您的行为模式为上述类型。
                    <a href="#analysis-report" class="text-amber-600 font-bold hover:underline">查看分析报告 ↓</a>
                </p>
                
                <div class="mt-6 md:mt-10 flex flex-col md:flex-row justify-center gap-3 md:gap-4">
                    <button @click="showQuiz" class="px-6 py-2.5 rounded-full border-2 border-stone-200 text-stone-600 font-bold text-sm hover:border-stone-900 hover:text-stone-900 transition-all">
                        重新测试
                    </button>
                    <button @click="printResult" class="px-6 py-2.5 rounded-full bg-stone-900 text-white font-bold text-sm shadow-lg hover:bg-black transition-all flex items-center justify-center gap-2">
                         <span class="text-base">🖨</span> 打印报告
                    </button>
                </div>
              </div>
          </div>

          <!-- Charts Grid -->
          <div class="grid md:grid-cols-3 gap-6 md:gap-8">
              <div class="bg-white rounded-2xl shadow-xl shadow-stone-200/40 p-4 border border-stone-100 hover:shadow-2xl hover:scale-[1.02] transition-all duration-500">
                  <DiscChart title="外在状态 (Most)" color="#ef4444" 
                    :coords="result.coords.m" :segments="result.segments.m" />
              </div>

              <div class="bg-white rounded-2xl shadow-xl shadow-stone-200/40 p-4 border border-stone-100 hover:shadow-2xl hover:scale-[1.02] transition-all duration-500">
                  <DiscChart title="内在状态 (Least)" color="#3b82f6" 
                    :coords="result.coords.l" :segments="result.segments.l" />
              </div>

              <div class="bg-white rounded-2xl shadow-xl shadow-stone-200/40 p-4 border border-stone-100 hover:shadow-2xl hover:scale-[1.02] transition-all duration-500 relative overflow-hidden">
                  <div class="absolute inset-0 border-2 border-emerald-500/10 rounded-2xl pointer-events-none"></div>
                  <DiscChart title="综合状态 (Diff)" color="#10b981" 
                    :coords="result.coords.diff" :segments="result.segments.diff" 
                    :resultType="result.resultName" />
              </div>
          </div>

          <!-- Detailed Analysis (Accordion Style Card) -->
          <div v-if="currentResultDescription" id="analysis-report" class="bg-white rounded-2xl shadow-xl shadow-stone-200/40 overflow-hidden border border-stone-100 scroll-mt-24">
            <div class="p-8 md:p-12">
                <div class="flex items-center gap-4 mb-8">
                    <div class="w-12 h-12 rounded-xl bg-stone-900 text-white flex items-center justify-center font-bold text-xl">
                        {{ result.resultName?.[0] }}
                    </div>
                    <div>
                        <h3 class="text-2xl font-bold text-stone-900">详细分析报告</h3>
                        <p class="text-stone-400 text-sm font-bold tracking-widest">您的专属分析</p>
                    </div>
                </div>

                <!-- Characteristics Grid -->
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-10">
                     <div v-for="(char, index) in currentResultDescription.characteristics" :key="index" 
                        class="bg-stone-50 rounded-xl p-4 flex flex-col gap-1 border border-stone-100"
                     >
                        <span class="text-xs font-bold text-stone-400 uppercase tracking-wider">{{ char.label }}</span>
                        <span class="text-lg font-bold text-stone-800">{{ char.value }}</span>
                     </div>
                </div>

                <!-- Divider -->
                <div class="h-px bg-stone-100 w-full mb-10"></div>

                <!-- Description Text -->
                <div class="prose prose-stone max-w-none text-stone-600 leading-relaxed space-y-6">
                    <p v-for="(para, index) in currentResultDescription.description" :key="index" class="text-lg leading-8">
                        {{ para }}
                    </p>
                </div>
            </div>
          </div>
          
      </div>

    </div>
    </div>
  </div>
</template>
<script setup>
import { computed, ref, onMounted } from 'vue'
import { useQuizStore } from '../stores/quiz'
import { calculateDISC } from '../utils/discScoring'
import discData from '../utils/discData.json'
import resultDescriptions from '../utils/resultDescriptions.json'
import DiscChart from '../components/DiscChart.vue'
import Modal from '../components/Modal.vue'
import Toast from '../components/Toast.vue'

const quizStore = useQuizStore()
const result = ref(null)

// UI Refs
const toastRef = ref(null)
const showRestartModal = ref(false)

const resultTitle = computed(() => {
  if (!result.value) return ''
  return result.value.resultName || '未知类型'
})

const currentResultDescription = computed(() => {
  if (!result.value || !result.value.typeCode) return null
  
  // 用 typeCode 直接查找（完全按照原 PHP 逻辑）
  return resultDescriptions[result.value.typeCode] || null
})

const currentQIdx = computed(() => quizStore.currentQuestionIndex)
const currentQuestion = computed(() => quizStore.currentQuestion)
const totalQ = computed(() => quizStore.questions.length)
const progress = computed(() => quizStore.progress)
const isLast = computed(() => currentQIdx.value === totalQ.value - 1)

// Get current answer object safely
const currentAnswer = computed(() => quizStore.answers[currentQIdx.value])

// Auto-restore result if finished
// Auto-restore result if finished
onMounted(() => {
    if (quizStore.isFinished) {
        result.value = calculateDISC(quizStore.answers)
    }
})

// Lock Logic
const isLocked = ref(true) 
const lockLoading = ref(true)
const lockReason = ref('')
const lockReasonCode = ref('')
const passwordInput = ref('')

onMounted(async () => {
    try {
        const res = await fetch('/api/verify-assessment')
        const data = await res.json()
        if (data.locked) {
             isLocked.value = true
             lockReason.value = data.message || "请输入访问密码"
             lockReasonCode.value = data.reason
             if (data.reason === 'expired') {
                 // Expired
                 lockReason.value = data.message
             }
        } else {
            isLocked.value = false
        }
    } catch(e) {
        console.error(e)
    } finally {
        lockLoading.value = false
    }
})

async function unlock() {
    if (!passwordInput.value) return
    try {
        const res = await fetch('/api/verify-assessment', {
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


function selectOption(type, idx) {
    // type: 'm' or 'l', idx: 1-4
    
    // Check if the other type has selected this idx
    const currentAns = quizStore.answers[currentQIdx.value] || {}
    const otherType = type === 'm' ? 'l' : 'm'
    
    if (currentAns[otherType] === idx) {
        // Option is already selected as the other type.
        // Rule: Can't be both M and L. 
        // Behavior: Clear the other type? Or prevent selection?
        // User said: "置灰不让选". So we should disable the radio input in the template.
        // But what if user clicks it? We should probably just clear the other one if they click.
        // User request "置灰不让选" usually means "Disabled".
        // Let's implement disabling in template.
        // Here in logic, if they somehow click it (e.g. programmatically), we swap? No, let's keep it simple.
        // But for "Auto Next", we need to check if both are filled.
        
        // Actually, if we disable in UI, we don't need extra logic here for prevention.
        // But we DO need auto-next logic.
    }

    quizStore.selectOption(type, idx)
    
    // Auto-advance checking
    // We need to wait for the store to update? quizStore.selectOption is sync (if pinia action is sync).
    // Let's get the updated answer.
    const updatedAns = quizStore.answers[currentQIdx.value]
    
    if (updatedAns && updatedAns.m && updatedAns.l) {
        // Both selected.
        // Check if they are valid (not same index). The UI should prevent this, but let's be safe.
        if (updatedAns.m !== updatedAns.l) {
             if (currentQIdx.value < totalQ.value - 1) {
                setTimeout(() => {
                    quizStore.nextQuestion()
                }, 300) // Small delay for visual feedback
             } else {
                 // Last question, maybe auto-submit? Or show "Finish" button?
                 // Usually on last question we let user click "Finish" or "Submit".
                 // But BrainTest auto-finishes.
                 // Let's auto-submit if it's the last one too? 
                 // BrainTest has a explicit "View Result" button on last step.
                 // User said "like brain test". BrainTest: `if (currentIndex.value < questions.length - 1) ... next`
                 // So only auto-next if NOT last.
             }
        }
    }
}

function handleNext() {
    const ans = currentAnswer.value
    if (!ans || !ans.m || !ans.l) {
        toastRef.value?.addToast("请为每一行选择一个「最像我」和一个「最不像我」的选项。", 'error')
        return
    }
    
    if (ans.m === ans.l) {
        toastRef.value?.addToast("同一题不能选择相同的选项！", 'error')
        return
    }

    if (isLast.value) {
        // Calculate Result
        const res = calculateDISC(quizStore.answers)
        result.value = res
        quizStore.nextQuestion() // Will set isFinished = true
        
        // Save to backend
        try {
            const payload = {
                userName: quizStore.userName || 'Anonymous',
                scores: res.segments, // Use segments as scores
                resultType: res.resultName
            }
            console.log("Submitting payload:", JSON.stringify(payload, null, 2))

            fetch('/api/submit', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            }).then(response => {
                if (response.ok) {
                    console.log("Result saved to D1")
                } else {
                    console.error("Failed to save result")
                }
            })
        } catch (e) {
            console.error("API Error", e)
        }

        console.log("Result:", res)
    } else {
        quizStore.nextQuestion()
    }
}

function showQuiz() {
    showRestartModal.value = true
}

function confirmRestart() {
    quizStore.reset()
    result.value = null
    showRestartModal.value = false
}

function printResult() {
    window.print()
}

function quickFill() {
    // Fill all 28 questions
    for (let i = 0; i < totalQ.value; i++) {
         let m = Math.floor(Math.random() * 4) + 1 // 1-4
         let l = m
         while (l === m) {
             l = Math.floor(Math.random() * 4) + 1
         }
         quizStore.answers[i] = { m, l }
    }
    // Jump to last
    quizStore.currentQuestionIndex = totalQ.value - 1
    toastRef.value?.addToast("已自动随机填充所有答案！点击完成即可。", 'info')
}
</script>

<style>
@keyframes fadeInUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
.animate-fade-in-up {
    animation: fadeInUp 0.5s ease-out forwards;
}

/* Custom Scrollbar */
.scrollbar-thin::-webkit-scrollbar {
    width: 6px;
}
.scrollbar-thin::-webkit-scrollbar-track {
    background: transparent;
}
.scrollbar-thin::-webkit-scrollbar-thumb {
    background-color: rgba(0, 0, 0, 0.1);
    border-radius: 20px;
}
.scrollbar-thin::-webkit-scrollbar-thumb:hover {
    background-color: rgba(0, 0, 0, 0.2);
}
</style>
