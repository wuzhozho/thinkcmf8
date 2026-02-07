<template>
  <div v-if="result" class="space-y-12 animate-fade-in-up w-full">
      
      <!-- Hero Result Card -->
      <div class="relative bg-white rounded-2xl shadow-2xl shadow-stone-300/60 p-6 md:p-12 text-center border border-white/50 overflow-hidden">
          <div class="absolute top-0 left-0 w-full h-2 bg-gradient-to-r from-amber-400 via-orange-500 to-amber-400"></div>
          <div class="absolute -top-24 -left-24 w-64 h-64 bg-amber-100 rounded-full blur-3xl opacity-40 mix-blend-multiply"></div>
          <div class="absolute -top-24 -right-24 w-64 h-64 bg-stone-100 rounded-full blur-3xl opacity-60 mix-blend-multiply"></div>

          <div class="relative z-10">
            <h2 class="text-xs font-black text-amber-600 tracking-[0.3em] uppercase mb-6">测评结果</h2>
            
            <div class="mb-6 md:mb-8">
                <h1 class="text-4xl md:text-6xl font-black text-stone-900 mb-2 tracking-tight whitespace-nowrap">{{ result.resultName }}</h1>
                <div class="w-16 md:w-24 h-1 bg-stone-900 mx-auto rounded-full opacity-10"></div>
            </div>

            <p class="text-stone-500 max-w-md mx-auto text-base md:text-lg leading-relaxed">
                根据回答，行为模式为上述类型。
                <a href="#analysis-report" @click.prevent="scrollToReport" class="text-amber-600 font-bold hover:underline">查看分析报告 ↓</a>
            </p>
            
            <div v-if="showActions" class="mt-6 md:mt-10 flex flex-col md:flex-row justify-center gap-3 md:gap-4">
                <button @click="$emit('retry')" class="px-6 py-2.5 rounded-full border-2 border-stone-200 text-stone-600 font-bold text-sm hover:border-stone-900 hover:text-stone-900 transition-all">
                    重新测试
                </button>
                <button @click="printResult" class="px-6 py-2.5 rounded-full bg-stone-900 text-white font-bold text-sm shadow-lg hover:bg-black transition-all flex items-center justify-center gap-2">
                     <span class="text-base">🖨</span> 打印报告
                </button>
            </div>
            <!-- Admin View Actions (Simple Print) -->
            <div v-else class="mt-6 flex justify-center">
                 <button @click="printResult" class="px-6 py-2.5 rounded-full bg-stone-900 text-white font-bold text-sm shadow-lg hover:bg-black transition-all flex items-center justify-center gap-2">
                     <span class="text-base">🖨</span> 打印报告
                </button>
            </div>
          </div>
      </div>

      <!-- Charts Grid -->
      <div v-if="result.coords && result.segments" class="grid md:grid-cols-3 gap-6 md:gap-8">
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

      <!-- Detailed Analysis -->
      <div v-if="currentResultDescription" id="analysis-report" class="bg-white rounded-2xl shadow-xl shadow-stone-200/40 overflow-hidden border border-stone-100 scroll-mt-24 text-left">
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

            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-10">
                 <div v-for="(char, index) in currentResultDescription.characteristics" :key="index" 
                    class="bg-stone-50 rounded-xl p-4 flex flex-col gap-1 border border-stone-100"
                 >
                    <span class="text-xs font-bold text-stone-400 uppercase tracking-wider">{{ char.label }}</span>
                    <span class="text-lg font-bold text-stone-800">{{ char.value }}</span>
                 </div>
            </div>

            <div class="h-px bg-stone-100 w-full mb-10"></div>

            <div class="prose prose-stone max-w-none text-stone-600 leading-relaxed space-y-6">
                <p v-for="(para, index) in currentResultDescription.description" :key="index" class="text-lg leading-8">
                    {{ para }}
                </p>
            </div>
        </div>
      </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import DiscChart from './DiscChart.vue'
import resultDescriptions from '../utils/resultDescriptions.json'

const props = defineProps({
  result: { type: Object, required: true },
  showActions: { type: Boolean, default: false }
})

defineEmits(['retry'])

const currentResultDescription = computed(() => {
  if (!props.result || !props.result.typeCode) return null
  return resultDescriptions[props.result.typeCode] || null
})

function scrollToReport() {
    document.getElementById('analysis-report')?.scrollIntoView({ behavior: 'smooth' })
}

function printResult() {
    window.print()
}
</script>
