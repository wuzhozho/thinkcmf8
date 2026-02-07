<template>
  <div class="assessment-page min-h-screen pb-12">
    <!-- Header/Nav -->
    <div class="bg-white border-b border-stone-200 px-6 py-4 flex justify-between items-center sticky top-0 z-50 bg-opacity-90 backdrop-blur-sm">
        <h1 class="text-lg font-bold text-[#1C1917] tracking-tight">DISC <span class="text-[#CA8A04]">Assessment</span></h1>
        <router-link to="/" class="text-xs font-semibold text-[#57534E] hover:text-[#1C1917] uppercase tracking-wider">Exit</router-link>
    </div>

    <div class="max-w-4xl mx-auto mt-8 px-4">
      
      <!-- Loading State -->
      <div v-if="!quizStore" class="text-center py-20 text-[#57534E]">Initializing...</div>

      <!-- Quiz Mode -->
      <div v-else-if="!result" class="bg-white rounded-xl shadow-lg shadow-stone-200/40 p-8 border border-stone-100">
        <div class="mb-8">
            <div class="flex justify-between items-end mb-2">
                <span class="text-[#CA8A04] font-bold text-sm tracking-uppercase">QUESTION {{ currentQIdx + 1 }}</span>
                <span class="text-stone-400 text-xs font-mono">{{ currentQIdx + 1 }}/{{ totalQ }}</span>
            </div>
            <div class="w-full h-1.5 bg-stone-100 rounded-full overflow-hidden">
                <div class="h-full bg-[#CA8A04] transition-all duration-500 ease-out" :style="{ width: progress + '%' }"></div>
            </div>
        </div>

        <div v-if="currentQuestion" class="space-y-8">
            <div class="text-center mb-8">
                 <h2 class="text-2xl font-bold text-[#1C1917] mb-2">Select Your Traits</h2>
                 <p class="text-[#57534E]">Row by row, select one <strong class="text-[#1C1917]">Most like you</strong> and one <strong class="text-[#1C1917]">Least like you</strong>.</p>
            </div>
            
            <!-- Options Table -->
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="text-[#78716C] text-xs uppercase tracking-wider border-b border-stone-200">
                            <th class="py-3 pl-4 font-normal">Adjective / Description</th>
                            <th class="py-3 text-center w-24 text-[#1C1917] font-bold">Most</th>
                            <th class="py-3 text-center w-24 text-[#57534E] font-bold">Least</th>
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
                    &larr; Previous
                </button>

                <button @click="handleNext" 
                    class="px-8 py-3 bg-[#1C1917] text-white rounded-lg shadow-lg shadow-stone-900/10 hover:bg-black hover:shadow-stone-900/20 transition-all font-semibold tracking-wide">
                    {{ isLast ? 'COMPLETE ASSESSMENT' : 'NEXT QUESTION' }}
                </button>
            </div>
        </div>
      </div>

      <!-- Result Mode -->
      <div v-else class="space-y-10 animate-fade-in-up">
          <div class="bg-white rounded-xl shadow-xl shadow-stone-200/50 p-10 border-t-8 border-[#CA8A04] text-center">
              <h2 class="text-sm font-bold text-[#CA8A04] tracking-widest uppercase mb-4">Assessment Complete</h2>
              <h1 class="text-4xl font-extrabold text-[#1C1917] mb-4">Type: <span class="border-b-4 border-[#CA8A04]/20 pb-1">{{ result.resultName }}</span></h1>
              <p class="text-[#57534E] max-w-2xl mx-auto leading-relaxed">
                  Based on your responses, your profile indicates a {{ result.resultName }} pattern. Review the charts below for a detailed breakdown of your behavioral tendencies in different contexts.
              </p>
              
              <div class="mt-8 flex justify-center space-x-6">
                  <button @click="showQuiz" class="text-sm font-semibold text-[#1C1917] border-b border-[#1C1917] hover:opacity-70 pb-0.5">Retake Assessment</button>
                  <button @click="printResult" class="text-sm font-semibold text-[#57534E] hover:text-[#1C1917] flex items-center gap-2">
                       <span>Print Report</span>
                  </button>
              </div>
          </div>

          <!-- Charts Grid -->
          <div class="grid md:grid-cols-3 gap-8">
              <!-- Graph 1: Expectation (Most) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="外在（Most）" color="#d03536" 
                    :coords="result.coords.m" :segments="result.segments.m" />
              </div>

              <!-- Graph 2: Internal (Least) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="内在（Least）" color="#3d8ec6" 
                    :coords="result.coords.l" :segments="result.segments.l" />
              </div>

              <!-- Graph 3: Current (Diff) -->
              <div class="bg-white rounded-lg shadow p-2">
                  <DiscChart title="综合（Diff）" color="#00e140" 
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
import { computed, ref } from 'vue'
import { useQuizStore } from '../stores/quiz'
import { calculateDISC } from '../utils/discScoring'
import DiscChart from '../components/DiscChart.vue'

const quizStore = useQuizStore()
const result = ref(null)

const currentQIdx = computed(() => quizStore.currentQuestionIndex)
const currentQuestion = computed(() => quizStore.currentQuestion)
const totalQ = computed(() => quizStore.questions.length)
const progress = computed(() => quizStore.progress)
const isLast = computed(() => currentQIdx.value === totalQ.value - 1)

// Get current answer object safely
const currentAnswer = computed(() => quizStore.answers[currentQIdx.value])

// Auto-restore result if finished
import { onMounted } from 'vue'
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
        alert("请为每一行选择一个「最像我」和一个「最不像我」的选项。")
        return
    }
    
    if (ans.m === ans.l) {
        alert("同一题不能选择相同的选项！")
        return
    }

    if (isLast.value) {
        // Calculate Result
        const res = calculateDISC(quizStore.answers)
        result.value = res
        quizStore.nextQuestion() // Will set isFinished = true
        // Save to backend logic goes here
        console.log("Result:", res)
    } else {
        quizStore.nextQuestion()
    }
}

function showQuiz() {
    if(confirm("确定要重新开始吗？当前进度将丢失。")) {
        quizStore.reset()
        result.value = null
    }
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
