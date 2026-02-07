<template>
  <div class="disc-chart-container relative group">
    <!-- Glass Background Effect -->
    <div class="absolute inset-0 bg-gradient-to-br from-white/40 to-white/10 rounded-xl backdrop-blur-sm -z-10 border border-white/20 shadow-xl group-hover:shadow-2xl transition-all duration-500"></div>

    <svg viewBox="0 0 340 550" xmlns="http://www.w3.org/2000/svg" class="w-full h-auto drop-shadow-lg mx-auto max-w-[340px]">
      <defs>
        <!-- Gradients -->
        <linearGradient id="barGradient" x1="0" y1="0" x2="0" y2="1">
           <stop offset="0%" stop-color="#E7E5E4" />
           <stop offset="100%" stop-color="#F5F5F4" />
        </linearGradient>
        <filter id="glow" x="-20%" y="-20%" width="140%" height="140%">
          <feGaussianBlur stdDeviation="2" result="coloredBlur"/>
          <feMerge>
            <feMergeNode in="coloredBlur"/>
            <feMergeNode in="SourceGraphic"/>
          </feMerge>
        </filter>
      </defs>

      <g class="layer">
        <title>{{ title }}</title>
        
        <!-- Header Panel with Gradient Stroke -->
        <g id="panel_top">
          <rect id="box_title" fill="#1C1917" x="20" y="15" width="310" height="38" rx="6" stroke="none" />
          <text id="title_text" fill="#FDE68A" stroke="none" x="175" y="41" font-size="15"
            font-family="system-ui, sans-serif" text-anchor="middle" font-weight="700" letter-spacing="1.5">{{ title.toUpperCase() }}</text>
        </g>

        <!-- Chart Grid Area -->
        <g id="horizontal_line">
          <!-- Center highlight zone -->
          <rect id="shadow_center" fill="#FEF3C7" fill-opacity="0.3" x="20" y="252.25" width="310" height="44" rx="4" />
          
          <!-- Grid Lines -->
          <line stroke="#E7E5E4" stroke-width="1" stroke-dasharray="4,4" x1="30" y1="378.25" x2="310" y2="378.25" />
          <line stroke="#E7E5E4" stroke-width="1" stroke-dasharray="4,4" x1="30" y1="336.25" x2="310" y2="336.25" />
          <line stroke="#E7E5E4" stroke-width="1" stroke-dasharray="4,4" x1="30" y1="294.25" x2="310" y2="294.25" />
          
          <!-- Center Axis -->
          <line stroke="#57534E" stroke-width="2" x1="25" y1="252.25" x2="315" y2="252.25" opacity="0.8" />
          
          <line stroke="#E7E5E4" stroke-width="1" stroke-dasharray="4,4" x1="30" y1="210.25" x2="310" y2="210.25" />
          <line stroke="#E7E5E4" stroke-width="1" stroke-dasharray="4,4" x1="30" y1="168.25" x2="310" y2="168.25" />
        </g>

        <!-- Segment Info Panel -->
        <g id="panel_segment">
          <rect id="box_segment" fill="#292524" x="20" y="428" width="310" height="44" rx="8" />
          <text text-anchor="middle" font-family="system-ui, sans-serif" font-size="9" font-weight="600" y="445" x="305" fill="#A8A29E">区间</text>
          <text text-anchor="middle" font-family="system-ui, sans-serif" font-size="9" font-weight="600" y="460" x="305" fill="#A8A29E">数值</text>
          
          <rect fill="#ffffff" x="35" y="433" width="45" height="34" rx="6" />
          <rect fill="#ffffff" x="97" y="433" width="45" height="34" rx="6" />
          <rect fill="#ffffff" x="159" y="433" width="45" height="34" rx="6" />
          <rect fill="#ffffff" x="221" y="433" width="45" height="34" rx="6" />
          
          <text fill="#1C1917" x="57.5" y="457" font-size="18" font-family="system-ui, sans-serif" font-weight="800" text-anchor="middle">{{ segments.d }}</text>
          <text fill="#1C1917" x="119.5" y="457" font-size="18" font-family="system-ui, sans-serif" font-weight="800" text-anchor="middle">{{ segments.i }}</text>
          <text fill="#1C1917" x="181.5" y="457" font-size="18" font-family="system-ui, sans-serif" font-weight="800" text-anchor="middle">{{ segments.s }}</text>
          <text fill="#1C1917" x="243.5" y="457" font-size="18" font-family="system-ui, sans-serif" font-weight="800" text-anchor="middle">{{ segments.c }}</text>
        </g>

        <!-- Result Pattern Panel -->
        <template v-if="resultType">
            <g id="panel_pattern">
            <rect fill="#1C1917" x="20" y="488" width="310" height="44" rx="8" />
            <text text-anchor="middle" font-family="system-ui, sans-serif" font-size="9" font-weight="600" y="505" x="305" fill="#A8A29E">典型</text>
            <text text-anchor="middle" font-family="system-ui, sans-serif" font-size="9" font-weight="600" y="520" x="305" fill="#A8A29E">模式</text>
            
            <rect fill="#ffffff" x="35" y="493" width="231" height="34" rx="6" />
            <text fill="#D97706" x="150" y="516" font-size="18" font-family="system-ui, sans-serif" font-weight="900" text-anchor="middle" letter-spacing="1">{{ resultType }}</text>
            </g>
        </template>

        <!-- Vertical Scale Bar -->
        <g id="segment_number">
             <text font-weight="700" text-anchor="middle" font-family="system-ui, sans-serif" font-size="10" y="110" x="319" fill="#78716C">范围</text>
             <rect fill="url(#barGradient)" x="308" y="118" width="22" height="301" rx="4" />
             
             <text fill="#57534E" x="319" y="147" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">7</text>
             <text fill="#57534E" x="319" y="190" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">6</text>
             <text fill="#57534E" x="319" y="233" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">5</text>
             <text fill="#57534E" x="319" y="276" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">4</text>
             <text fill="#57534E" x="319" y="319" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">3</text>
             <text fill="#57534E" x="319" y="362" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">2</text>
             <text fill="#57534E" x="319" y="405" font-size="14" font-weight="600" font-family="system-ui, sans-serif" text-anchor="middle">1</text>
        </g>

        <!-- Top Labels (D I S C) -->
        <g id="label">
             <text fill="#1C1917" x="78.5" y="105" font-size="20" font-family="system-ui, sans-serif" text-anchor="middle" font-weight="900">D</text>
             <text fill="#1C1917" x="138.5" y="105" font-size="20" font-family="system-ui, sans-serif" text-anchor="middle" font-weight="900">I</text>
             <text fill="#1C1917" x="198.5" y="105" font-size="20" font-family="system-ui, sans-serif" text-anchor="middle" font-weight="900">S</text>
             <text fill="#1C1917" x="258.5" y="105" font-size="20" font-family="system-ui, sans-serif" text-anchor="middle" font-weight="900">C</text>
             
             <!-- Vertical Axis Lines -->
             <rect fill="#E7E5E4" x="77.5" y="118" width="2" height="300" opacity="0.5" />
             <rect fill="#E7E5E4" x="137.5" y="118" width="2" height="300" opacity="0.5" />
             <rect fill="#E7E5E4" x="197.5" y="118" width="2" height="300" opacity="0.5" />
             <rect fill="#E7E5E4" x="257.5" y="118" width="2" height="300" opacity="0.5" />
        </g>

        <!-- Plot Data Points & Lines -->
        <g id="plot" filter="url(#glow)">
             <!-- Connecting Lines -->
             <polyline 
                :points="`78.5,${coords.d} 138.5,${coords.i} 198.5,${coords.s} 258.5,${coords.c}`"
                fill="none" 
                :stroke="color" 
                stroke-width="6" 
                stroke-linecap="round" 
                stroke-linejoin="round"
             />

             <!-- Points with white border -->
             <circle :cx="78.5" :cy="coords.d" r="7" :fill="color" stroke="white" stroke-width="3" />
             <circle :cx="138.5" :cy="coords.i" r="7" :fill="color" stroke="white" stroke-width="3" />
             <circle :cx="198.5" :cy="coords.s" r="7" :fill="color" stroke="white" stroke-width="3" />
             <circle :cx="258.5" :cy="coords.c" r="7" :fill="color" stroke="white" stroke-width="3" />
        </g>

      </g>
    </svg>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  title: { type: String, required: true },
  coords: { 
      type: Object, 
      required: true,
      default: () => ({ d: 0, i: 0, s: 0, c: 0 }) 
  },
  segments: {
      type: Object,
      required: true,
      default: () => ({ d: 0, i: 0, s: 0, c: 0 })
  },
  resultType: { type: String, default: '' },
  color: { type: String, default: '#d03536' }
})
</script>

<style scoped>
.disc-chart-container {
    width: 100%;
    overflow: hidden;
    display: flex;
    justify-content: center;
}
</style>
