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
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-blue-50">
    <!-- Header -->
    <header class="bg-white/80 backdrop-blur-md border-b border-purple-100 sticky top-0 z-50">
      <div class="max-w-3xl mx-auto px-4 py-4 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-purple-500 to-blue-500 flex items-center justify-center text-white font-bold text-lg">🧠</div>
          <span class="font-bold text-xl text-gray-800">全脑测试</span>
        </div>
        <button @click="goHome" class="text-gray-500 hover:text-gray-800 font-medium transition-colors">退出</button>
      </div>
    </header>

    <main class="max-w-3xl mx-auto px-4 py-8">
      <!-- Quiz Mode -->
      <div v-if="!showResult" class="space-y-6">
        <!-- Progress -->
        <div class="bg-white rounded-2xl shadow-lg shadow-purple-100/50 p-6 border border-purple-100">
          <div class="flex justify-between items-center mb-3">
            <span class="text-sm font-bold text-purple-600">第 {{ currentIndex + 1 }} / {{ questions.length }} 题</span>
            <span class="text-sm font-bold text-gray-500">{{ progress }}%</span>
          </div>
          <div class="h-2 bg-purple-100 rounded-full overflow-hidden">
            <div class="h-full bg-gradient-to-r from-purple-500 to-blue-500 rounded-full transition-all duration-500" :style="{ width: progress + '%' }"></div>
          </div>
        </div>

        <!-- Question Card -->
        <div class="bg-white rounded-2xl shadow-xl shadow-purple-100/50 overflow-hidden border border-purple-100">
          <!-- Image -->
          <div class="bg-gray-100 flex items-center justify-center p-4">
            <img :src="currentQuestion.image" :alt="'Question ' + currentQuestion.id" class="max-h-64 rounded-lg object-contain" />
          </div>
          
          <!-- Question Text -->
          <div class="p-6">
            <h2 class="text-lg font-bold text-gray-800 mb-6 leading-relaxed">{{ currentQuestion.title }}</h2>
            
            <!-- Answers -->
            <div class="space-y-3">
              <button
                v-for="ans in currentQuestion.answers"
                :key="ans.id"
                @click="selectAnswer(ans)"
                :class="[
                  'w-full text-left px-5 py-4 rounded-xl border-2 transition-all duration-200 font-medium',
                  userAnswers[currentQuestion.id]?.id === ans.id
                    ? 'border-purple-500 bg-purple-50 text-purple-700'
                    : 'border-gray-200 hover:border-purple-300 hover:bg-purple-50/50 text-gray-700'
                ]"
              >
                <span class="font-bold text-purple-500 mr-2">{{ ans.id }}.</span>
                {{ ans.answer }}
              </button>
            </div>
          </div>

          <!-- Navigation -->
          <div class="px-6 pb-6 flex justify-between items-center gap-4">
            <button
              @click="prevQuestion"
              :disabled="currentIndex === 0"
              class="px-5 py-2.5 rounded-full border-2 border-gray-200 text-gray-600 font-bold text-sm hover:border-gray-400 transition-all disabled:opacity-30 disabled:cursor-not-allowed"
            >
              上一题
            </button>
            
            <button
              v-if="!isLast"
              @click="nextQuestion"
              class="px-6 py-2.5 rounded-full bg-gradient-to-r from-purple-500 to-blue-500 text-white font-bold text-sm shadow-lg hover:shadow-xl transition-all"
            >
              下一题
            </button>
            <button
              v-else
              @click="submit"
              class="px-8 py-2.5 rounded-full bg-gradient-to-r from-green-500 to-emerald-500 text-white font-bold text-sm shadow-lg hover:shadow-xl transition-all"
            >
              提交
            </button>
          </div>
        </div>
      </div>

      <!-- Result Mode -->
      <div v-else class="space-y-8">
        <!-- Hero Card -->
        <div class="relative bg-white rounded-3xl shadow-2xl shadow-purple-200/50 p-8 md:p-12 text-center overflow-hidden border border-purple-100">
          <div class="absolute top-0 left-0 w-full h-2 bg-gradient-to-r from-purple-400 via-blue-500 to-purple-400"></div>
          <div class="absolute -top-24 -left-24 w-64 h-64 bg-purple-100 rounded-full blur-3xl opacity-40"></div>
          <div class="absolute -top-24 -right-24 w-64 h-64 bg-blue-100 rounded-full blur-3xl opacity-60"></div>
          
          <div class="relative z-10">
            <h2 class="text-xs font-black text-purple-600 tracking-[0.3em] uppercase mb-6">测试完成</h2>
            
            <div class="mb-6">
              <div class="text-6xl mb-4">🧠</div>
              <h1 class="text-4xl md:text-5xl font-black text-gray-900 mb-2">{{ resultText.title }}</h1>
              <p class="text-2xl font-bold text-purple-600">总得分：{{ totalScore }} 分</p>
            </div>
            
            <p class="text-gray-600 max-w-xl mx-auto text-base leading-relaxed mb-8">
              {{ resultText.description }}
            </p>
            
            <div class="flex flex-col md:flex-row justify-center gap-4">
              <button @click="restart" class="px-6 py-3 rounded-full border-2 border-gray-200 text-gray-600 font-bold hover:border-gray-400 transition-all">
                重新测试
              </button>
              <button @click="goHome" class="px-8 py-3 rounded-full bg-gradient-to-r from-purple-500 to-blue-500 text-white font-bold shadow-lg hover:shadow-xl transition-all">
                返回首页
              </button>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>
