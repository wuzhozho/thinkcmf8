import { defineStore } from 'pinia'
import { ref, computed } from 'vue'

export const useQuizStore = defineStore('quiz', () => {
  // ----------------------------------------------------------------
  // 1. State
  // ----------------------------------------------------------------
  
  // Real DISC Questions from original project (shc/disc/show.html)
  const questions = ref([
    { id: 1, options: ["热情的", "大胆的", "应对有分寸", "满足的"] },
    { id: 2, options: ["谨慎的", "果断的", "说服力强的", "和蔼的"] },
    { id: 3, options: ["友善的", "准确的", "直言不讳的", "冷静的"] },
    { id: 4, options: ["爱说话的", "能自制的", "遵循成规的", "果决的"] },
    { id: 5, options: ["富冒险性的", "有洞察力的", "好社交的", "稳健的"] },
    { id: 6, options: ["温和的", "能够游说的", "谦逊的", "富创意的"] },
    { id: 7, options: ["表情丰富的", "谨慎的", "掌控性强的", "愿意回顾的"] },
    { id: 8, options: ["泰然自若的", "观察敏锐的", "羞怯的", "没耐心的"] },
    { id: 9, options: ["富机智的", "愿意配合的", "富魅力的", "坚持的"] },
    { id: 10, options: ["勇敢的", "擅激励人的", "顺从的", "胆怯的"] },
    { id: 11, options: ["有保留的", "殷勤亲切的", "意志坚强的", "快活自在的"] },
    { id: 12, options: ["能鼓舞人的", "亲切和蔼的", "富洞察力的", "独立自主的"] },
    { id: 13, options: ["具竞争力的", "顾虑周到的", "高兴的", "重隐私权的"] },
    { id: 14, options: ["要求精确的", "服从的", "坚定的", "爱打趣的"] },
    { id: 15, options: ["富吸引力的", "爱自我省察", "固执的", "可被预测的"] },
    { id: 16, options: ["富逻辑的", "大胆的", "忠诚度强的", "富魅力的"] },
    { id: 17, options: ["好社交的", "有耐心的", "自信强的", "说话温和的"] },
    { id: 18, options: ["愿意顺应的", "急切想要的", "准确的", "热情充沛的"] },
    { id: 19, options: ["积极强势的", "外向好动的", "和蔼可亲的", "胆怯的"] },
    { id: 20, options: ["自信的", "体谅人的", "公平的", "坚持己见的"] },
    { id: 21, options: ["坚守纪律的", "宽容的", "热烈活泼的", "坚持到底的"] },
    { id: 22, options: ["情感冲动的", "内向自省的", "坚强有力的", "随和易处的"] },
    { id: 23, options: ["好社交的", "精确的", "有力的", "温和的"] },
    { id: 24, options: ["有魅力的", "容易满足的", "强力要求的", "顺从的"] },
    { id: 25, options: ["好辩论的", "系统化的", "愿意合作的", "快乐无忧的"] },
    { id: 26, options: ["快活的", "精确的", "直接了当的", "脾气温顺的"] },
    { id: 27, options: ["好动的", "亲切友善的", "讨人喜欢的", "谨慎的"] },
    { id: 28, options: ["应对有分寸", "开拓力强的", "乐观的", "乐于助人的"] }
  ])

  const userName = ref('')

  // User answers
  // Structure: { [questionIndex]: { m: optionIndex, l: optionIndex } }
  // optionIndex: 0-3 (corresponding to the 4 options)
  const answers = ref({})
  
  const currentQuestionIndex = ref(0)
  const isFinished = ref(false)

  // ----------------------------------------------------------------
  // 2. Getters
  // ----------------------------------------------------------------
  const currentQuestion = computed(() => questions.value[currentQuestionIndex.value] || null)
  
  const progress = computed(() => {
    const answeredCount = Object.keys(answers.value).length
    return Math.round((answeredCount / questions.value.length) * 100)
  })

  // ----------------------------------------------------------------
  // 3. Actions
  // ----------------------------------------------------------------
  function setUserName(name) {
    userName.value = name
  }

  function selectOption(type, optionIndex) {
    // type: 'm' (Most) or 'l' (Least)
    // optionIndex: 0-3
    
    if (!answers.value[currentQuestionIndex.value]) {
        answers.value[currentQuestionIndex.value] = { m: null, l: null }
    }
    
    // Prevent selecting same option for both M and L
    const current = answers.value[currentQuestionIndex.value]
    if (type === 'm' && current.l === optionIndex) {
        current.l = null // Clear conflicting choice
    }
    if (type === 'l' && current.m === optionIndex) {
        current.m = null // Clear conflicting choice
    }

    answers.value[currentQuestionIndex.value][type] = optionIndex
    
    // Check if both M and L are selected to auto-advance (optional)
    // For now, let UI handle navigation
  }

  function nextQuestion() {
    if (currentQuestionIndex.value < questions.value.length - 1) {
      currentQuestionIndex.value++
    } else {
      isFinished.value = true
    }
  }

  function prevQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--
    }
  }
  
  function reset() {
      answers.value = {}
      currentQuestionIndex.value = 0
      isFinished.value = false
  }

  // ----------------------------------------------------------------
  // 4. Persistence setup (Pinia Plugin Persistedstate)
  // ----------------------------------------------------------------
  return {
    questions,
    userName,
    answers,
    currentQuestionIndex,
    currentQuestion,
    progress,
    isFinished,
    selectOption,
    nextQuestion,
    prevQuestion,
    setUserName,
    reset
  }
}, {
  persist: {
    key: 'disc-quiz-v1',
    storage: localStorage,
    paths: ['answers', 'currentQuestionIndex', 'isFinished', 'userName']
  }
})
