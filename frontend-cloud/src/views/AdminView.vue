<template>
  <div class="min-h-screen bg-stone-50 text-stone-900 font-sans selection:bg-amber-100">
    <Toast ref="toastRef" />

    <!-- Loading Overlay -->
    <div v-if="loading" class="fixed inset-0 bg-white/50 backdrop-blur-sm z-50 flex items-center justify-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-stone-900"></div>
    </div>

    <!-- Login View -->
    <div v-if="!isAuthenticated" class="min-h-screen flex items-center justify-center p-6">
        <div class="w-full max-w-md bg-white rounded-2xl shadow-xl p-8 border border-stone-100">
            <h1 class="text-2xl font-bold text-center mb-8 tracking-tight">管理后台登录</h1>
            <form @submit.prevent="handleLogin" class="space-y-6">
                <div>
                    <label class="block text-sm font-bold text-stone-500 mb-2">用户名</label>
                    <input type="text" v-model="loginForm.username" class="w-full px-4 py-3 bg-stone-50 border border-stone-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-stone-900 transition-all font-mono" placeholder="admin" />
                </div>
                <div>
                    <label class="block text-sm font-bold text-stone-500 mb-2">密码</label>
                    <input type="password" v-model="loginForm.password" class="w-full px-4 py-3 bg-stone-50 border border-stone-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-stone-900 transition-all font-mono" placeholder="••••••" />
                </div>
                <button type="submit" class="w-full py-3 bg-stone-900 text-white font-bold rounded-lg hover:bg-black transition-all shadow-lg">
                    登录
                </button>
            </form>
        </div>
    </div>

    <!-- Dashboard View -->
    <div v-else class="min-h-screen flex flex-col">
        <!-- Header -->
        <header class="bg-white border-b border-stone-200 px-6 py-4 flex justify-between items-center sticky top-0 z-40">
            <div class="flex items-center gap-4">
                <h1 class="text-xl font-bold tracking-tight">Admin Dashboard</h1>
                <span class="px-2 py-0.5 bg-amber-100 text-amber-800 text-xs font-bold rounded-full uppercase tracking-widest">DISC Only</span>
            </div>
            <div class="flex items-center gap-4">
                <router-link to="/" class="text-sm font-bold text-stone-500 hover:text-stone-900 transition-colors">返回首页</router-link>
                <div class="h-4 w-px bg-stone-200"></div>
                <button @click="handleLogout" class="text-sm font-bold text-red-500 hover:text-red-700 transition-colors">退出登录</button>
            </div>
        </header>

        <!-- Main Content -->
        <main class="flex-1 max-w-7xl w-full mx-auto p-6 md:p-10">
            
            <!-- Tabs -->
            <div class="flex border-b border-stone-200 mb-8">
                <button 
                  v-for="tab in ['data', 'config']" 
                  :key="tab"
                  @click="currentTab = tab"
                  class="px-6 py-3 font-bold text-sm tracking-wide transition-colors border-b-2"
                  :class="currentTab === tab ? 'border-stone-900 text-stone-900' : 'border-transparent text-stone-400 hover:text-stone-600'"
                >
                    {{ tab === 'data' ? '测评数据' : '系统配置' }}
                </button>
            </div>

            <!-- Data Tab -->
            <div v-if="currentTab === 'data'" class="space-y-6">
                <div class="flex justify-between items-center">
                    <h2 class="text-lg font-bold text-stone-700">DISC 测评记录 ({{ results.length }})</h2>
                    <button @click="fetchData" class="text-sm font-bold text-stone-500 hover:text-stone-900 underline">刷新列表</button>
                </div>
                
                <div class="bg-white rounded-xl shadow-sm border border-stone-200 overflow-hidden">
                    <div class="overflow-x-auto">
                        <table class="w-full text-sm text-left">
                            <thead class="bg-stone-50 text-stone-500 font-bold uppercase tracking-wider text-xs border-b border-stone-100">
                                <tr>
                                    <th class="px-6 py-4">ID</th>
                                    <th class="px-6 py-4">姓名</th>
                                    <th class="px-6 py-4">结果类型</th>
                                    <th class="px-6 py-4">时间</th>
                                    <th class="px-6 py-4">详情 (JSON)</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-stone-100">
                                <tr v-if="results.length === 0">
                                    <td colspan="5" class="px-6 py-8 text-center text-stone-400 italic">暂无数据</td>
                                </tr>
                                <tr v-for="row in results" :key="row.id" class="hover:bg-stone-50 transition-colors">
                                    <td class="px-6 py-4 font-mono text-stone-400">#{{ row.id }}</td>
                                    <td class="px-6 py-4 font-bold text-stone-800">{{ row.user_name }}</td>
                                    <td class="px-6 py-4">
                                        <span class="px-2 py-1 bg-amber-50 text-amber-700 rounded text-xs font-bold">{{ row.result_type }}</span>
                                    </td>
                                    <td class="px-6 py-4 text-stone-500 font-mono text-xs">{{ new Date(row.created_at).toLocaleString() }}</td>
                                    <td class="px-6 py-4 font-mono text-xs text-stone-400 max-w-xs truncate" :title="row.scores_json">{{ row.scores_json }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="pt-10 border-t border-stone-200">
                     <h3 class="text-sm font-bold text-red-600 mb-4 uppercase tracking-widest">危险区域</h3>
                     <button @click="confirmClearData" class="px-6 py-2 bg-white border border-red-200 text-red-600 font-bold rounded hover:bg-red-50 transition-colors text-sm">
                         清空所有测试数据
                     </button>
                </div>
            </div>

            <!-- Config Tab -->
            <div v-else class="max-w-xl space-y-10">
                
                <!-- Section: Assessment Config -->
                <section class="space-y-6">
                    <div>
                        <h2 class="text-lg font-bold text-stone-900 mb-1">测评访问控制</h2>
                        <p class="text-sm text-stone-500">配置访问密码和有效期。留空则表示不设防。</p>
                    </div>
                    
                    <div class="space-y-4 bg-white p-6 rounded-xl border border-stone-200 shadow-sm">
                        <h3 class="text-lg font-bold text-stone-900 mb-4 border-l-4 border-amber-600 pl-3">DISC 测评配置</h3>
                        <div class="space-y-4">
                            <div>
                                <label class="block text-sm font-bold text-stone-700 mb-1">测评访问密码</label>
                                <input type="text" v-model="configForm.assessment_password" placeholder="留空则不设密码" class="w-full px-4 py-2 border border-stone-200 rounded-lg focus:outline-none focus:border-stone-900 transition-colors bg-stone-50" />
                                <p class="text-xs text-stone-400 mt-1">设置后，用户进入DISC测评前必须输入此密码。</p>
                            </div>
                            <div>
                                <label class="block text-sm font-bold text-stone-700 mb-1">自动停止时间</label>
                                <input type="datetime-local" v-model="configForm.assessment_expiry" class="w-full px-4 py-2 border border-stone-200 rounded-lg focus:outline-none focus:border-stone-900 transition-colors bg-stone-50" />
                                <p class="text-xs text-stone-400 mt-1">超过此时间后，将无法进入测评。</p>
                            </div>
                        </div>

                        <div class="pt-2">
                            <button @click="saveAssessmentConfig" class="px-6 py-2 bg-stone-900 text-white font-bold rounded text-sm hover:bg-black transition-colors">
                                保存配置
                            </button>
                        </div>
                    </div>
                </section>

                <hr class="border-stone-200" />

                <!-- Section: Admin Password -->
                <section class="space-y-6">
                    <div>
                        <h2 class="text-lg font-bold text-stone-900 mb-1">修改管理员密码</h2>
                        <p class="text-sm text-stone-500">修改当前管理员账户的登录密码。</p>
                    </div>

                    <div class="space-y-4 bg-white p-6 rounded-xl border border-stone-200 shadow-sm">
                        <div>
                            <label class="block text-xs font-bold text-stone-400 uppercase tracking-widest mb-2">新密码</label>
                            <input type="password" v-model="adminPassForm.new_password" class="w-full px-4 py-2 bg-stone-50 border border-stone-200 rounded focus:ring-2 focus:ring-stone-900 focus:outline-none transition-all" />
                        </div>
                         <div class="pt-2">
                            <button @click="changeAdminPassword" class="px-6 py-2 bg-white border border-stone-300 text-stone-700 font-bold rounded text-sm hover:border-stone-900 hover:text-stone-900 transition-all">
                                更新密码
                            </button>
                        </div>
                    </div>
                </section>

            </div>

        </main>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import Toast from '@/components/Toast.vue'

const toastRef = ref(null)
const loading = ref(false)
const isAuthenticated = ref(false)
const token = ref(localStorage.getItem('admin_token') || '')

if (token.value) {
    isAuthenticated.value = true
}

const loginForm = ref({ username: '', password: '' })
const currentTab = ref('data') // 'data' | 'config'
const results = ref([])
const configForm = ref({
    assessment_password: '',
    assessment_expiry: '',
})
const adminPassForm = ref({ new_password: '' })

// Actions
async function handleLogin() {
    loading.value = true
    try {
        const res = await fetch('/api/admin/login', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(loginForm.value)
        })
        const data = await res.json()
        if (data.success) {
            token.value = data.token
            localStorage.setItem('admin_token', data.token)
            isAuthenticated.value = true
            fetchData()
            fetchConfigs()
            showToast('登录成功')
        } else {
            showToast(data.error || '登录失败', 'error')
        }
    } catch (e) {
        showToast('网络错误', 'error')
    } finally {
        loading.value = false
    }
}

function handleLogout() {
    localStorage.removeItem('admin_token')
    isAuthenticated.value = false
    token.value = ''
    loginForm.value = { username: '', password: '' }
}

async function fetchData() {
    if (!token.value) return
    loading.value = true
    try {
        const res = await fetch('/api/admin/data', {
            headers: { 'Authorization': `Bearer ${token.value}` }
        })
        if (res.status === 401) {
            handleLogout()
            return
        }
        const data = await res.json()
        results.value = data
    } catch (e) {
        console.error(e)
    } finally {
        loading.value = false
    }
}

async function fetchConfigs() {
    if (!token.value) return
    try {
        const res = await fetch('/api/admin/config', {
            headers: { 'Authorization': `Bearer ${token.value}` }
        })
        const data = await res.json()
        // Map to form
        if (data.assessment_password) configForm.value.assessment_password = data.assessment_password
        if (data.assessment_expiry) configForm.value.assessment_expiry = data.assessment_expiry
    } catch (e) {
        console.error(e)
    }
}

async function saveAssessmentConfig() {
    loading.value = true
    try {
        const res = await fetch('/api/admin/config', {
            method: 'POST',
            headers: { 
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${token.value}`
            },
            body: JSON.stringify({
                assessment_password: configForm.value.assessment_password,
                assessment_expiry: configForm.value.assessment_expiry
            })
        })
        const data = await res.json()
        if (data.success) {
            showToast('配置已保存')
        } else {
            showToast(data.error || '保存失败', 'error')
        }
    } catch (e) {
        showToast('保存失败', 'error')
    } finally {
        loading.value = false
    }
}

async function changeAdminPassword() {
    if (!adminPassForm.value.new_password) return showToast('请输入新密码', 'warning')
    loading.value = true
    try {
        const res = await fetch('/api/admin/config', {
            method: 'POST',
            headers: { 
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${token.value}`
            },
            body: JSON.stringify({
                new_admin_password: adminPassForm.value.new_password
            })
        })
        const data = await res.json()
        if (data.success && data.newToken) {
            token.value = data.newToken
            localStorage.setItem('admin_token', data.newToken)
            adminPassForm.value.new_password = ''
            showToast('密码修改成功')
        } else {
            showToast(data.error || '修改失败', 'error')
        }
    } catch (e) {
        showToast('修改失败', 'error')
    } finally {
        loading.value = false
    }
}

async function confirmClearData() {
    if (confirm('确定要清空所有 DISC 测试数据吗？此操作无法撤销！')) {
        loading.value = true
        try {
            const res = await fetch('/api/admin/clean', {
                method: 'POST',
                headers: { 'Authorization': `Bearer ${token.value}` }
            })
            const data = await res.json()
            if (data.success) {
                showToast('数据已清空')
                fetchData()
            } else {
                showToast('清空失败', 'error')
            }
        } catch (e) {
            showToast('操作失败', 'error')
        } finally {
            loading.value = false
        }
    }
}

function showToast(msg, type = 'success') {
    toastRef.value?.addToast(msg, type)
}

onMounted(() => {
    if (isAuthenticated.value) {
        fetchData()
        fetchConfigs()
    }
})
</script>
