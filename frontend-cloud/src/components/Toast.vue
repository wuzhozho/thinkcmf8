<template>
  <div class="fixed top-24 left-1/2 transform -translate-x-1/2 z-50 flex flex-col gap-2 pointer-events-none w-full max-w-md px-4">
    <transition-group name="toast">
      <div 
        v-for="toast in toasts" 
        :key="toast.id" 
        class="pointer-events-auto flex items-center p-4 rounded-lg shadow-lg border-l-4 bg-white"
        :class="[
          toast.type === 'error' ? 'border-red-500 text-red-700' : 'border-[#CA8A04] text-[#854D0E]'
        ]"
      >
        <span class="flex-grow font-medium">{{ toast.message }}</span>
      </div>
    </transition-group>
  </div>
</template>

<script setup>
import { reactive } from 'vue'

const toasts = reactive([])
let idCounter = 0

// Expose method to show toast
// We can use a global event bus or simple export for this specific app context, 
// but sticking to props/expose is cleaner for bigger apps. 
// For simplicity here, we'll rely on the parent component triggering it via ref,
// OR we can export a composable. Let's stick to component instance method for now.

defineExpose({
  addToast(message, type = 'info') {
    const id = idCounter++
    toasts.push({ id, message, type })
    setTimeout(() => {
      const idx = toasts.findIndex(t => t.id === id)
      if (idx !== -1) toasts.splice(idx, 1)
    }, 3000)
  }
})
</script>

<style scoped>
.toast-enter-active,
.toast-leave-active {
  transition: all 0.3s ease;
}
.toast-enter-from {
  opacity: 0;
  transform: translateY(-20px);
}
.toast-leave-to {
  opacity: 0;
  transform: translateY(-20px);
}
</style>
