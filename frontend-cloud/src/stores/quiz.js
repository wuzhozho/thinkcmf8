import { defineStore } from 'pinia'

// 临时示例题目，后续从原项目导出真实数据
const questions = [
  {
    id: 1,
    title: "在团队中，我通常...",
    options: [
      { val: 'D', text: '雷厉风行，掌控大局' },
      { val: 'I', text: '活跃气氛，结交朋友' },
      { val: 'S', text: '配合他人，维护和平' },
      { val: 'C', text: '注重细节，逻辑严密' }
    ]
  },
  {
    id: 2,
    title: "面对困难时，我会...",
    options: [
      { val: 'D', text: '迎难而上，立刻解决' },
      { val: 'I', text: '寻求帮助，乐观面对' },
      { val: 'S', text: '保持冷静，等待时机' },
      { val: 'C', text: '分析原因，制定计划' }
    ]
  },
  {
    id: 3,
    title: "与人沟通时，我偏好...",
    options: [
      { val: 'D', text: '直接了当，高效沟通' },
      { val: 'I', text: '热情洋溢，充满感染力' },
      { val: 'S', text: '耐心倾听，理解对方' },
      { val: 'C', text: '条理清晰，逻辑分明' }
    ]
  }
]

// 结果描述
const resultDescriptions = {
  D: {
    type: 'D型 (支配者)',
    desc: '你是一个目标导向、果断决策的人。你喜欢挑战，追求效率，天生具备领导力。'
  },
  I: {
    type: 'I型 (影响者)',
    desc: '你是一个热情开朗、善于社交的人。你喜欢与人互动，富有创造力，能够激励他人。'
  },
  S: {
    type: 'S型 (稳健者)',
    desc: '你是一个耐心可靠、善于倾听的人。你重视和谐，乐于助人，是团队的稳定力量。'
  },
  C: {
    type: 'C型 (谨慎者)',
    desc: '你是一个注重细节、逻辑严密的人。你追求精确，善于分析，确保工作质量。'
  }
}

export const useQuizStore = defineStore('quiz', {
  state: () => ({
    currentStep: 0,
    answers: [],
    result: null,
    userName: ''
  }),
  getters: {
    currentQuestion: (state) => questions[state.currentStep],
    progress: (state) => ((state.currentStep) / questions.length) * 100,
    isComplete: (state) => state.currentStep >= questions.length,
    totalQuestions: () => questions.length
  },
  actions: {
    setUserName(name) {
      this.userName = name
    },
    selectOption(val) {
      // 震动反馈 (Android)，iOS 无震动但有视觉反馈
      if (navigator.vibrate) navigator.vibrate(15)
      
      this.answers[this.currentStep] = val
      
      // 延迟切换，给动画留时间
      setTimeout(() => {
        this.currentStep++
        
        // 如果答完所有题目，计算结果
        if (this.isComplete) {
          this.calculateResult()
        }
      }, 300)
    },
    calculateResult() {
      const scores = { D: 0, I: 0, S: 0, C: 0 }
      this.answers.forEach(a => {
        if (scores[a] !== undefined) scores[a]++
      })
      
      const resultType = Object.keys(scores).reduce((a, b) => 
        scores[a] > scores[b] ? a : b
      )
      
      this.result = {
        type: resultDescriptions[resultType].type,
        desc: resultDescriptions[resultType].desc,
        scores
      }
    },
    reset() {
      this.currentStep = 0
      this.answers = []
      this.result = null
      this.userName = ''
    }
  },
  persist: true // 刷新不丢失
})

// Debug 模式：URL 加 #debug 可快速测试
export const isDebug = typeof window !== 'undefined' && window.location.hash === '#debug'
