<template>
  <div class="disc-chart-container">
    <svg width="340" height="550" viewBox="0 0 340 550" xmlns="http://www.w3.org/2000/svg">
      <g class="layer">
        <title>{{ title }}</title>
        <!-- Title Panel -->
        <g id="panel_top">
          <!-- Dark Gray Header -->
          <rect id="box_title" fill="#1C1917" x="20" y="15" width="310" height="35" stroke="#1C1917" />
          <text id="title_text" fill="#ffffff" stroke="none" x="175" y="40" font-size="16"
            font-family="Inter, sans-serif" text-anchor="middle" font-weight="600" letter-spacing="1">{{ title.toUpperCase() }}</text>
        </g>

        <!-- Horizontal Lines (Grid) -->
        <g id="horizontal_line">
          <!-- Center highlight -->
          <rect id="shadow_center" fill="#F5F5F4" stroke="#E7E5E4" x="18.39" y="252.25" width="310" height="44" />
          
          <!-- Dashed Lines (Darker for visibility on white) -->
          <line fill="none" stroke="#D6D3D1" stroke-dasharray="4,4" x1="25" y1="378.25" x2="320" y2="378.25" />
          <line fill="none" stroke="#D6D3D1" stroke-dasharray="4,4" x1="25" y1="336.25" x2="320" y2="336.25" />
          <line fill="none" stroke="#D6D3D1" stroke-dasharray="4,4" x1="25" y1="294.25" x2="320" y2="294.25" />
          <line fill="none" stroke="#474749" stroke-width="1.5" x1="25" y1="252.25" x2="320" y2="252.25" /> <!-- Center Line (Bold) -->
          <line fill="none" stroke="#D6D3D1" stroke-dasharray="4,4" x1="25" y1="210.25" x2="320" y2="210.25" />
          <line fill="none" stroke="#D6D3D1" stroke-dasharray="4,4" x1="25" y1="168.25" x2="320" y2="168.25" />
        </g>

        <!-- Segment & Numbers Panel (Bottom) -->
        <g id="panel_segment">
          <rect id="box_segment" fill="#1C1917" stroke="#1C1917" x="20" y="428" width="310" height="44" />
          <text xml:space="preserve" text-anchor="middle" font-family="Inter, sans-serif" font-size="9" y="445" x="300" stroke="none" fill="#A8A29E">SEGMENT</text>
          <text xml:space="preserve" text-anchor="middle" font-family="Inter, sans-serif" font-size="9" y="460" x="300" stroke="none" fill="#A8A29E">NUMBERS</text>
          
          <rect fill="#ffffff" stroke="#E7E5E4" x="39" y="433" width="40" height="35" rx="4" />
          <rect fill="#ffffff" stroke="#E7E5E4" x="99" y="433" width="40" height="35" rx="4" />
          <rect fill="#ffffff" stroke="#E7E5E4" x="159" y="433" width="40" height="35" rx="4" />
          <rect fill="#ffffff" stroke="#E7E5E4" x="219" y="433" width="40" height="35" rx="4" />
          
          <text fill="#1C1917" stroke="none" x="60" y="458" font-size="18" font-family="Inter, sans-serif" font-weight="bold" text-anchor="middle">{{ segments.d }}</text>
          <text fill="#1C1917" stroke="none" x="120" y="458" font-size="18" font-family="Inter, sans-serif" font-weight="bold" text-anchor="middle">{{ segments.i }}</text>
          <text fill="#1C1917" stroke="none" x="180" y="458" font-size="18" font-family="Inter, sans-serif" font-weight="bold" text-anchor="middle">{{ segments.s }}</text>
          <text fill="#1C1917" stroke="none" x="240" y="458" font-size="18" font-family="Inter, sans-serif" font-weight="bold" text-anchor="middle">{{ segments.c }}</text>
        </g>

        <!-- Pattern Panel (Result Type) -->
        <template v-if="resultType">
            <g id="panel_pattern">
            <rect id="box_pattern" fill="#1C1917" stroke="#1C1917" x="20" y="488" width="310" height="44" />
            <text xml:space="preserve" text-anchor="middle" font-family="Inter, sans-serif" font-size="9" y="505" x="300" stroke="none" fill="#A8A29E">CLASSICAL</text>
            <text xml:space="preserve" text-anchor="middle" font-family="Inter, sans-serif" font-size="9" y="520" x="300" stroke="none" fill="#A8A29E">PATTERNS</text>
            <rect stroke="#E7E5E4" fill="#ffffff" x="39" y="493" width="220" height="35" rx="4" />
            <text fill="#1C1917" stroke="none" x="142.5" y="516" font-size="18" font-family="Inter, sans-serif" font-weight="bold" text-anchor="middle">{{ resultType }}</text>
            </g>
        </template>

        <!-- Side Bars (Segment/Intensity Indicators) -->
        <!-- Just static visuals from original SVG -->
        <g id="segment_number">
             <text font-weight="bold" text-anchor="middle" font-family="Inter, sans-serif" font-size="9" y="110" x="310" fill="#78716C">RANGE</text>
             <rect fill="#E7E5E4" x="308" y="118" width="22" height="301" rx="4" />
             <!-- Numbers 7 to 1 descending -->
             <text fill="#78716C" x="320" y="147" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">7</text>
             <text fill="#78716C" x="320" y="190" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">6</text>
             <text fill="#78716C" x="320" y="233" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">5</text>
             <text fill="#78716C" x="320" y="276" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">4</text>
             <text fill="#78716C" x="320" y="319" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">3</text>
             <text fill="#78716C" x="320" y="362" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">2</text>
             <text fill="#78716C" x="320" y="405" font-size="16" font-family="Inter, sans-serif" text-anchor="middle">1</text>
        </g>

        <!-- Axes and Labels -->
        <g id="label">
             <!-- Top Triangles (Background decoration) -->
             <path fill="#1C1917" d="m57,78l23,0l19,21l-19,21l-23,0l0,-43z" transform="rotate(90 78.5,99.5)" />
             <path fill="#1C1917" d="m117,78l23,0l19,21l-19,21l-23,0l0,-43z" transform="rotate(90 138.5,99.5)" />
             <path fill="#1C1917" d="m177,78l23,0l19,21l-19,21l-23,0l0,-43z" transform="rotate(90 198.5,99.5)" />
             <path fill="#1C1917" d="m237,78l23,0l19,21l-19,21l-23,0l0,-43z" transform="rotate(90 258.5,99.5)" />
             
             <!-- D Label -->
             <text fill="#ffffff" stroke="#000000" stroke-width="0" x="78.5" y="105" font-size="18" font-family="Inter, sans-serif" text-anchor="middle" font-weight="bold">D</text>
             <rect fill="#E7E5E4" x="77" y="118" width="3" height="300" />
        </g>

        <!-- Plot Data Points & Lines -->
        <g id="plot">
             <!-- Lines connecting points -->
             <line :x1="78.5" :y1="coords.d" :x2="138.5" :y2="coords.i" stroke-width="5" :stroke="color" fill="none" />
             <line :x1="138.5" :y1="coords.i" :x2="198.5" :y2="coords.s" stroke-width="5" :stroke="color" fill="none" />
             <line :x1="198.5" :y1="coords.s" :x2="258.5" :y2="coords.c" stroke-width="5" :stroke="color" fill="none" />

             <!-- Points -->
             <ellipse ry="8" rx="8" :cx="78.5" :cy="coords.d" stroke="#b3d2f2" fill="#898989" />
             <ellipse ry="8" rx="8" :cx="138.5" :cy="coords.i" stroke="#b3d2f2" fill="#898989" />
             <ellipse ry="8" rx="8" :cx="198.5" :cy="coords.s" stroke="#b3d2f2" fill="#898989" />
             <ellipse ry="8" rx="8" :cx="258.5" :cy="coords.c" stroke="#b3d2f2" fill="#898989" />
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
