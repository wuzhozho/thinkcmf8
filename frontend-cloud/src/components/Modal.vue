<template>
  <div v-if="show" class="fixed inset-0 z-50 flex items-center justify-center p-4">
    <!-- Backdrop -->
    <div class="absolute inset-0 bg-stone-900/40 backdrop-blur-sm transition-opacity" @click="handleCancel"></div>
    
    <!-- Modal Card -->
    <div class="relative bg-white rounded-xl shadow-2xl p-6 w-full border border-stone-100 transform transition-all scale-100 max-h-[90vh] flex flex-col" :class="[maxWidth]">
      
      <slot>
          <!-- Default specific content if no slot provided -->
      <h3 class="text-xl font-bold text-[#1C1917] mb-3">{{ title }}</h3>
      <p class="text-[#57534E] mb-8 leading-relaxed">
        {{ message }}
      </p>
      
      <div class="flex justify-end gap-3">
        <button 
          @click="handleCancel"
          class="px-4 py-2 rounded-lg text-sm font-semibold text-[#57534E] hover:bg-stone-100 hover:text-[#1C1917] transition-colors"
        >
          {{ cancelText }}
        </button>
        <button 
          @click="handleConfirm"
          class="px-5 py-2 rounded-lg text-sm font-semibold text-white bg-[#CA8A04] hover:bg-[#A16207] shadow-lg shadow-orange-900/10 transition-all active:scale-95"
        >
          {{ confirmText }}
        </button>
      </div>
      </slot>
    </div>
  </div>
</template>

<script setup>
defineProps({
  show: Boolean,
  title: { type: String, default: '确认' },
  message: { type: String, default: '' },
  confirmText: { type: String, default: '确定' },
  cancelText: { type: String, default: '取消' },
  maxWidth: { type: String, default: 'max-w-sm' }
})

const emit = defineEmits(['confirm', 'cancel'])

function handleConfirm() {
  emit('confirm')
}

function handleCancel() {
  emit('cancel')
}
</script>
