<template>
  <div class="assessment-page min-h-screen pb-12">
    <!-- Header/Nav -->
    <div class="bg-white border-b border-stone-200 px-6 py-4 flex justify-between items-center sticky top-0 z-50 bg-opacity-90 backdrop-blur-sm">
        <h1 class="text-lg font-bold text-[#1C1917] tracking-tight">DISC <span class="text-[#CA8A04]">行为风格测评</span></h1>
        <router-link to="/" class="text-xs font-semibold text-[#57534E] hover:text-[#1C1917] uppercase tracking-wider">退出</router-link>
    </div>

    <div class="max-w-4xl mx-auto mt-8 px-4">
      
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
      <div v-if="!quizStore" class="text-center py-20 text-[#57534E]">加载中...</div>

      <!-- Quiz Mode -->
      <div v-else-if="!result" class="bg-white rounded-xl shadow-lg shadow-stone-200/40 p-8 border border-stone-100">
        <div class="mb-8">
            <div class="flex justify-between items-end mb-2">
                <span class="text-[#CA8A04] font-bold text-sm tracking-uppercase">第 {{ currentQIdx + 1 }} 题</span>
                <span class="text-stone-400 text-xs font-mono">{{ currentQIdx + 1 }}/{{ totalQ }}</span>
            </div>
            <div class="w-full h-1.5 bg-stone-100 rounded-full overflow-hidden">
                <div class="h-full bg-[#CA8A04] transition-all duration-500 ease-out" :style="{ width: progress + '%' }"></div>
            </div>
        </div>

        <div v-if="currentQuestion" class="space-y-8">
            <div class="text-center mb-8">
                 <h2 class="text-2xl font-bold text-[#1C1917] mb-2">请选择最符合您的描述</h2>
                 <p class="text-[#57534E]">每一行请选择一个 <strong class="text-[#1C1917]">最像我</strong> 和一个 <strong class="text-[#1C1917]">最不像我</strong> 的选项。</p>
            </div>
            
            <!-- Options Table -->
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="text-[#78716C] text-xs uppercase tracking-wider border-b border-stone-200">
                            <th class="py-3 pl-4 font-normal">形容词 / 描述</th>
                            <th class="py-3 text-center w-24 text-[#1C1917] font-bold">最像我</th>
                            <th class="py-3 text-center w-24 text-[#57534E] font-bold">最不像我</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-100">
                        <tr v-for="(opt, idx) in currentQuestion.options" :key="idx" 
                            class="group hover:bg-stone-50 transition-colors">
                            <td class="py-5 pl-4 font-medium text-[#1C1917] text-lg">{{ opt }}</td>
                            
                            <!-- Most Radio -->
                            <td class="text-center relative">
                                <label class="cursor-pointer flex items-center justify-center w-full h-full py-2">
                                    <input type="radio" :name="'m-'+currentQuestion.id" 
                                        :checked="currentAnswer?.m === idx + 1"
                                        @change="selectOption('m', idx + 1)"
                                        class="peer sr-only" />
                                    <div class="w-6 h-6 border-2 border-stone-300 rounded-full peer-checked:border-[#CA8A04] peer-checked:bg-[#CA8A04] transition-all flex items-center justify-center">
                                        <div class="w-2.5 h-2.5 bg-white rounded-full opacity-0 peer-checked:opacity-100"></div>
                                    </div>
                                </label>
                            </td>

                            <!-- Least Radio -->
                            <td class="text-center relative">
                                <label class="cursor-pointer flex items-center justify-center w-full h-full py-2">
                                    <input type="radio" :name="'l-'+currentQuestion.id" 
                                        :checked="currentAnswer?.l === idx + 1"
                                        @change="selectOption('l', idx + 1)"
                                        class="peer sr-only" />
                                    <!-- Use a different style for Least (e.g. X or Stroke) or just different color? Let's use Stone Dark -->
                                    <div class="w-6 h-6 border-2 border-stone-300 rounded-full peer-checked:border-[#57534E] peer-checked:bg-[#57534E] transition-all flex items-center justify-center">
                                        <div class="w-2.5 h-2.5 bg-white rounded-full opacity-0 peer-checked:opacity-100"></div>
                                    </div>
                                </label>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <!-- Navigation -->
            <div class="flex justify-between mt-10 pt-6 border-t border-stone-100">
                <button @click="quizStore.prevQuestion()" 
                    :disabled="currentQIdx === 0"
                    class="px-6 py-3 text-[#57534E] font-medium hover:text-[#1C1917] disabled:opacity-30 transition-colors">
                    &larr; 上一题
                </button>

                <button @click="handleNext" 
                    class="px-8 py-3 bg-[#1C1917] text-white rounded-lg shadow-lg shadow-stone-900/10 hover:bg-black hover:shadow-stone-900/20 transition-all font-semibold tracking-wide">
                    {{ isLast ? '完成测评' : '下一题' }}
                </button>
            </div>
        </div>
      </div>

      <!-- Result Mode -->
      <div v-else class="space-y-10 animate-fade-in-up">
          <div class="bg-white rounded-xl shadow-xl shadow-stone-200/50 p-10 border-t-8 border-[#CA8A04] text-center">
              <h2 class="text-sm font-bold text-[#CA8A04] tracking-widest uppercase mb-4">测评完成</h2>
              <h1 class="text-4xl font-extrabold text-[#1C1917] mb-4">您的类型: <span class="border-b-4 border-[#CA8A04]/20 pb-1">{{ result.resultName }}</span></h1>
              <p class="text-[#57534E] max-w-2xl mx-auto leading-relaxed">
                  根据您的回答，您的行为模式属于 {{ result.resultName }}。请查看下方的图表和详细分析报告。
              </p>
              
              <div class="mt-8 flex justify-center space-x-6">
                  <button @click="showQuiz" class="text-sm font-semibold text-[#1C1917] border-b border-[#1C1917] hover:opacity-70 pb-0.5">重新测试</button>
                  <button @click="printResult" class="text-sm font-semibold text-[#57534E] hover:text-[#1C1917] flex items-center gap-2">
                       <span>打印报告</span>
                  </button>
              </div>
          </div>

          <!-- Detailed Analysis Report -->
          <div v-if="currentResultDescription" class="mt-8 mb-12 w-full text-left">
            <div class="bg-white border border-stone-200 rounded-xl p-8 shadow-sm">
                <h3 class="text-2xl font-bold text-stone-900 mb-6 border-b border-stone-100 pb-4">
                    {{ currentResultDescription.title }} 详细分析
                </h3>

                <!-- Characteristics Table -->
                <div class="overflow-x-auto mb-8">
                    <table class="w-full text-sm text-left text-stone-600">
                        <tbody>
                            <tr v-for="(char, index) in currentResultDescription.characteristics" :key="index" class="border-b border-stone-100 last:border-0 hover:bg-stone-50 transition-colors">
                                <td class="py-3 px-4 font-semibold text-stone-800 w-1/3 whitespace-nowrap">{{ char.label }}</td>
                                <td class="py-3 px-4 text-stone-600">{{ char.value }}</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <!-- Description Paragraphs -->
                <div class="space-y-4 text-stone-700 leading-relaxed text-base">
                    <p v-for="(para, index) in currentResultDescription.description" :key="index">
                        {{ para }}
                    </p>
                </div>
            </div>
          </div>

          <!-- Charts Grid -->
          <div class="grid md:grid-cols-3 gap-8">
              <!-- Graph 1: Expectation (Most) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="外在状态 (Most)" color="#d03536" 
                    :coords="result.coords.m" :segments="result.segments.m" />
              </div>

              <!-- Graph 2: Internal (Least) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="内在状态 (Least)" color="#3d8ec6" 
                    :coords="result.coords.l" :segments="result.segments.l" />
              </div>

              <!-- Graph 3: Current (Diff) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="综合状态 (Diff)" color="#00e140" 
                    :coords="result.coords.diff" :segments="result.segments.diff" 
                    :resultType="result.resultName" />
              </div>
          </div>
          
          <div class="bg-indigo-50 p-4 rounded text-sm text-indigo-800 text-center">
              注：外在表现（期望）、内在压力（本我）、综合特征（当前状态）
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
  // result.resultName usually holds the calculated type name like "推广者"
  return result.resultName || '未知类型'
})

const currentResultDescription = computed(() => {
  if (!resultTitle.value) return null
  
  // Find matching entry in resultDescriptions
  for (const key in resultDescriptions) {
      const entry = resultDescriptions[key]
      if (entry.title && entry.title.includes(resultTitle.value)) {
          return entry
      }
  }
  return null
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

function selectOption(type, idx) {
    quizStore.selectOption(type, idx)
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
            fetch('/api/submit', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    userName: quizStore.userName || 'Anonymous',
                    scores: res.scores, // Ensure this matches what calculateDISC returns
                    resultType: res.resultName
                })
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
</script>

<style>
@keyframes fadeInUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
.animate-fade-in-up {
    animation: fadeInUp 0.5s ease-out forwards;
}
</style>
