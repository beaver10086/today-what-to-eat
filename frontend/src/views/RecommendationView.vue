<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue'
import { showToast } from 'vant'
import { useRouter } from 'vue-router'
import {
  listCanteens,
  listDishes,
  listRestaurants,
  type Canteen,
  type Dish,
  type DishFilters,
  type Restaurant,
} from '../api/data'
import { createRecommendation, getNextRecommendation, sendRecommendationFeedback } from '../api/recommendation'
import type { RecommendationResult } from '../api/recommendation'
import { useAuthStore } from '../stores/auth'
import { useFavorites } from '../composables/useFavorites'

const router = useRouter()
const auth = useAuthStore()
const favorites = useFavorites(1, auth, router)

const mealPeriods = [
  { value: 1, label: '早餐' },
  { value: 2, label: '午餐' },
  { value: 4, label: '晚餐' },
  { value: 8, label: '夜宵' },
]
const spiceOptions = [
  { value: 0, label: '不辣' },
  { value: 1, label: '微辣' },
  { value: 2, label: '中辣' },
  { value: 3, label: '重辣' },
]
const wheelPalette = ['#ff7a45', '#ffa940', '#ffd666', '#95de64', '#36cfc9', '#85a5ff', '#b37feb', '#ff9c6e']

const canteens = ref<Canteen[]>([])
const restaurants = ref<Restaurant[]>([])
const availableRestaurants = computed(() =>
  filters.canteenId
    ? restaurants.value.filter((r) => r.canteenId === Number(filters.canteenId))
    : restaurants.value,
)

const filters = reactive({
  canteenId: '' as string,
  restaurantId: '' as string,
  mealTypes: [] as number[],
  spiceLevel: '' as string,
  budgetMax: '' as string,
  note: '',
})

const result = ref<RecommendationResult | null>(null)
const loading = ref(false)
const busyDishId = ref<number | null>(null)

// ----- wheel state -----
const showWheel = ref(false)
const spinning = ref(false)
const rotation = ref(0)
const wheelItems = ref<Dish[]>([])
const wheelResult = ref<Dish | null>(null)
const wheelSize = 300
const wheelRadius = 140
const center = wheelSize / 2

function toggleMeal(value: number) {
  const idx = filters.mealTypes.indexOf(value)
  if (idx >= 0) filters.mealTypes.splice(idx, 1)
  else filters.mealTypes.push(value)
}

function polarToCartesian(cx: number, cy: number, r: number, angleDeg: number) {
  const a = ((angleDeg - 90) * Math.PI) / 180
  return { x: cx + r * Math.cos(a), y: cy + r * Math.sin(a) }
}

function slicePath(i: number, n: number) {
  const slice = 360 / n
  const start = i * slice
  const end = start + slice
  const startP = polarToCartesian(center, center, wheelRadius, start)
  const endP = polarToCartesian(center, center, wheelRadius, end)
  const largeArc = slice > 180 ? 1 : 0
  return `M ${center} ${center} L ${startP.x} ${startP.y} A ${wheelRadius} ${wheelRadius} 0 ${largeArc} 1 ${endP.x} ${endP.y} Z`
}

const slices = computed(() => {
  const n = wheelItems.value.length
  if (n === 0) return []
  const slice = 360 / n
  return wheelItems.value.map((dish, i) => {
    const mid = i * slice + slice / 2
    const labelPoint = polarToCartesian(center, center, wheelRadius * 0.62, mid)
    return {
      path: slicePath(i, n),
      color: wheelPalette[i % wheelPalette.length],
      label: dish.dishName,
      x: labelPoint.x,
      y: labelPoint.y,
      rotate: mid,
    }
  })
})

async function loadOptions() {
  try {
    const [canteenResult, restaurantResult] = await Promise.all([listCanteens(), listRestaurants()])
    canteens.value = canteenResult.records
    restaurants.value = restaurantResult.records
  } catch {
    showToast('筛选地点加载失败')
  }
}

function buildQuery(): DishFilters {
  const params: DishFilters = { size: 100 }
  if (filters.canteenId) params.canteenId = Number(filters.canteenId)
  if (filters.restaurantId) params.restaurantId = Number(filters.restaurantId)
  if (filters.mealTypes.length) params.mealTypes = [...filters.mealTypes]
  if (filters.spiceLevel !== '') params.spiceLevel = Number(filters.spiceLevel)
  if (filters.budgetMax) params.maxPrice = Number(filters.budgetMax)
  return params
}

async function loadRecommendation() {
  if (!filters.mealTypes.length) {
    showToast('先选一个用餐时段吧')
    return
  }
  loading.value = true
  try {
    result.value = await createRecommendation({
      mealTypes: filters.mealTypes,
      canteenId: filters.canteenId ? Number(filters.canteenId) : undefined,
      restaurantId: filters.restaurantId ? Number(filters.restaurantId) : undefined,
      budgetMax: filters.budgetMax ? Number(filters.budgetMax) : undefined,
      note: filters.note.trim() || undefined,
      limit: 5,
    })
  } catch (error) {
    const message = error instanceof Error ? error.message : '推荐暂时不可用'
    showToast(message)
    if (message.includes('口味问卷')) await router.push('/survey')
  } finally {
    loading.value = false
  }
}

async function spin() {
  if (spinning.value) return
  if (!filters.mealTypes.length) {
    showToast('先选一个用餐时段，转盘才有得转')
    return
  }
  spinning.value = true
  wheelResult.value = null
  try {
    const candidates = await listDishes(buildQuery())
    const pool = candidates.records || []
    if (pool.length < 2) {
      showToast('当前条件下菜品太少，先放宽筛选')
      spinning.value = false
      return
    }
    const sampled = pool.length > 24 ? pool.sort(() => Math.random() - 0.5).slice(0, 24) : pool
    wheelItems.value = sampled
    showWheel.value = true
    const n = sampled.length
    const slice = 360 / n
    const extraSpins = 360 * 5
    const current = ((rotation.value % 360) + 360) % 360
    const winner = Math.floor(Math.random() * n)
    const midWinner = winner * slice + slice / 2
    let targetMod = (360 - midWinner - current) % 360
    if (targetMod < 0) targetMod += 360
    rotation.value += extraSpins + targetMod
    globalThis.setTimeout(() => {
      spinning.value = false
      wheelResult.value = sampled[winner]
    }, 4300)
  } catch (error) {
    showToast(error instanceof Error ? error.message : '转盘加载失败')
    spinning.value = false
  }
}

function closeWheel() {
  showWheel.value = false
  wheelItems.value = []
  wheelResult.value = null
}

async function feedback(dishId: number, feedbackType: 1 | 2 | 4) {
  if (!result.value) return
  busyDishId.value = dishId
  try {
    await sendRecommendationFeedback(result.value.id, { dishId, feedbackType })
    showToast(feedbackType === 1 ? '已记录喜欢，画像已更新' : feedbackType === 2 ? '已记录偏好' : '已记为吃过')
  } catch (error) {
    showToast(error instanceof Error ? error.message : '操作失败')
  } finally {
    busyDishId.value = null
  }
}

async function nextGroup(dishId: number) {
  if (!result.value) return
  loading.value = true
  try {
    result.value = await getNextRecommendation(result.value.id, dishId)
  } catch (error) {
    showToast(error instanceof Error ? error.message : '暂时没有更多菜品')
  } finally {
    loading.value = false
  }
}

onMounted(loadOptions)
onMounted(favorites.refresh)
</script>

<template>
  <main class="recommendation-page">
    <section class="recommendation-hero">
      <div>
        <p class="eyebrow">
          PERSONAL PICKS · 今日灵感
        </p>
        <h1>这一餐，交给好胃口</h1>
        <p>选好地点、时段和口味，让 AI 帮你挑，或者直接转转盘碰碰运气。</p>
      </div>
    </section>

    <section class="filter-panel surface">
      <div class="filter-group">
        <span class="group-title">地点</span>
        <div class="field">
          <label for="rec-canteen">食堂</label>
          <select
            id="rec-canteen"
            v-model="filters.canteenId"
            @change="filters.restaurantId = ''"
          >
            <option value="">
              不限食堂
            </option>
            <option
              v-for="canteen in canteens"
              :key="canteen.id"
              :value="String(canteen.id)"
            >
              {{ canteen.canteenName }}
            </option>
          </select>
        </div>
        <div class="field">
          <label for="rec-restaurant">餐厅</label>
          <select
            id="rec-restaurant"
            v-model="filters.restaurantId"
            :disabled="!filters.canteenId"
          >
            <option value="">
              不限餐厅
            </option>
            <option
              v-for="restaurant in availableRestaurants"
              :key="restaurant.id"
              :value="String(restaurant.id)"
            >
              {{ restaurant.restaurantName }}
            </option>
          </select>
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">用餐时段（可多选）</span>
        <div class="chip-row">
          <button
            v-for="period in mealPeriods"
            :key="period.value"
            type="button"
            class="chip"
            :class="{ active: filters.mealTypes.includes(period.value) }"
            @click="toggleMeal(period.value)"
          >
            {{ period.label }}
          </button>
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">辣度</span>
        <div class="chip-row">
          <button
            v-for="option in spiceOptions"
            :key="option.value"
            type="button"
            class="chip"
            :class="{ active: filters.spiceLevel === String(option.value) }"
            @click="filters.spiceLevel = filters.spiceLevel === String(option.value) ? '' : String(option.value)"
          >
            {{ option.label }}
          </button>
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">预算上限（元）</span>
        <div class="field">
          <input
            id="rec-budget"
            v-model="filters.budgetMax"
            type="number"
            min="0"
            step="1"
            placeholder="不限"
          >
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">想吃点什么？（可选，AI 会结合描述）</span>
        <textarea
          v-model="filters.note"
          rows="2"
          maxlength="500"
          placeholder="比如：今天降温想吃点热乎的、暖胃的，不要太辣"
        />
      </div>

      <div class="filter-actions">
        <button
          class="primary-button"
          :disabled="loading"
          @click="loadRecommendation"
        >
          {{ loading ? 'AI 正在挑选…' : 'AI 智能推荐' }}
        </button>
        <button
          class="button"
          :disabled="spinning"
          @click="spin"
        >
          🎯 帮我转一个
        </button>
      </div>
    </section>

    <section
      v-if="result && result.aiSummary"
      class="ai-summary surface"
    >
      <span class="ai-badge">AI 推荐官</span>
      <p>{{ result.aiSummary }}</p>
    </section>

    <section
      v-if="result"
      class="recommendation-results"
    >
      <header class="results-heading">
        <div>
          <span class="eyebrow">为你精选</span>
          <h2>今天可以试试这些</h2>
        </div>
        <span class="result-count">{{ result.items.length }} 道推荐</span>
      </header>
      <div
        v-if="result.items.length"
        class="recommendation-grid"
      >
        <article
          v-for="(item, index) in result.items"
          :key="item.dish.id"
          class="recommendation-card"
        >
          <div
            class="recommendation-image"
            :class="`tone-${index % 4}`"
          >
            <img
              v-if="item.dish.imageUrl"
              :src="item.dish.imageUrl"
              :alt="item.dish.dishName"
            >
            <span v-else>{{ item.dish.dishName.slice(0, 1) }}</span>
            <b>NO. {{ String(index + 1).padStart(2, '0') }}</b>
          </div>
          <div class="recommendation-body">
            <div class="dish-title-row">
              <h3><RouterLink :to="`/dishes/${item.dish.id}`">{{ item.dish.dishName }}</RouterLink></h3>
              <strong>¥{{ Number(item.dish.price).toFixed(2) }}</strong>
            </div>
            <p class="recommendation-location">
              {{ item.dish.canteenName }} · {{ item.dish.shopName }}
            </p>
            <p class="recommendation-reason">
              {{ item.reason }}
            </p>
            <div class="recommendation-meta">
              <span>★ {{ Number(item.dish.rating || 0).toFixed(1) }}</span>
              <span>{{ item.dish.spiceLevel === 0 ? '不辣' : `辣度 ${item.dish.spiceLevel}` }}</span>
            </div>
            <div class="recommendation-actions">
              <button
                :disabled="favorites.isBusy(item.dish.id)"
                @click="favorites.toggle(item.dish.id)"
              >
                {{ favorites.isSaved(item.dish.id) ? '已收藏' : '收藏' }}
              </button>
              <button
                :disabled="busyDishId === item.dish.id"
                @click="feedback(item.dish.id, 1)"
              >
                喜欢
              </button>
              <button
                :disabled="busyDishId === item.dish.id"
                @click="feedback(item.dish.id, 2)"
              >
                不合口味
              </button>
              <button
                :disabled="loading"
                @click="nextGroup(item.dish.id)"
              >
                换一组
              </button>
            </div>
          </div>
        </article>
      </div>
      <div
        v-else
        class="recommendation-empty"
      >
        <h3>这次没找到合适的菜</h3>
        <p>可以放宽预算、辣度或饮食限制后重新推荐。</p>
        <RouterLink to="/survey">
          调整口味问卷
        </RouterLink>
      </div>
    </section>
    <section
      v-else-if="loading"
      class="recommendation-loading"
    >
      正在结合你的口味挑选菜品…
    </section>

    <div
      v-if="showWheel"
      class="wheel-overlay"
      @click.self="closeWheel"
    >
      <div class="wheel-modal surface">
        <button
          class="wheel-close"
          type="button"
          @click="closeWheel"
        >
          ✕
        </button>
        <h2>今日转盘</h2>
        <div class="wheel-stage">
          <div
            class="wheel"
            :style="{ transform: `rotate(${rotation}deg)`, transition: spinning ? 'transform 4.2s cubic-bezier(0.17, 0.67, 0.16, 1)' : 'none' }"
          >
            <svg
              :width="wheelSize"
              :height="wheelSize"
              viewBox="0 0 300 300"
            >
              <path
                v-for="(s, i) in slices"
                :key="i"
                :d="s.path"
                :fill="s.color"
                stroke="#fff"
                stroke-width="1"
              />
            </svg>
          </div>
          <div class="wheel-pointer" />
        </div>
        <p
          v-if="wheelResult"
          class="wheel-result"
        >
          🎉 今天就吃 <strong>{{ wheelResult.dishName }}</strong>
          （{{ wheelResult.canteenName }} · {{ wheelResult.shopName }} · ¥{{ Number(wheelResult.price).toFixed(2) }}）
        </p>
        <button
          class="button"
          type="button"
          :disabled="spinning"
          @click="spin"
        >
          {{ spinning ? '转动中…' : '再转一次' }}
        </button>
      </div>
    </div>
  </main>
</template>

<style scoped>
.filter-panel {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
  padding: 1rem 1.25rem;
  margin-bottom: 1.25rem;
}
.filter-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  padding: 0.6rem 0;
  border-top: 1px solid rgba(0, 0, 0, 0.05);
}
.filter-group:first-child {
  border-top: none;
}
.group-title {
  font-size: 0.8rem;
  font-weight: 600;
  color: #8a6d3b;
}
.chip-row {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
}
.chip {
  padding: 0.4rem 0.9rem;
  border-radius: 999px;
  border: 1px solid rgba(0, 0, 0, 0.12);
  background: #fff;
  cursor: pointer;
  font-size: 0.9rem;
}
.chip.active {
  background: #ff7a45;
  border-color: #ff7a45;
  color: #fff;
  font-weight: 600;
}
.field input,
.field select,
.filter-group textarea {
  width: 100%;
  padding: 0.5rem 0.6rem;
  border: 1px solid rgba(0, 0, 0, 0.12);
  border-radius: 8px;
  font-size: 0.95rem;
}
.filter-actions {
  display: flex;
  gap: 0.75rem;
  flex-wrap: wrap;
  margin-top: 0.5rem;
}
.primary-button {
  background: #ff7a45;
  color: #fff;
  border: none;
  border-radius: 999px;
  padding: 0.6rem 1.4rem;
  font-weight: 600;
  cursor: pointer;
}
.primary-button:disabled {
  opacity: 0.6;
}
.ai-summary {
  padding: 1rem 1.25rem;
  margin-bottom: 1.25rem;
  border-left: 4px solid #ff7a45;
}
.ai-badge {
  display: inline-block;
  background: #fff1e6;
  color: #d4380d;
  font-size: 0.75rem;
  font-weight: 700;
  padding: 0.15rem 0.6rem;
  border-radius: 999px;
  margin-bottom: 0.5rem;
}
.ai-summary p {
  margin: 0;
  line-height: 1.6;
}
.wheel-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.45);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 50;
}
.wheel-modal {
  position: relative;
  padding: 1.5rem;
  border-radius: 16px;
  width: min(92vw, 360px);
  text-align: center;
}
.wheel-close {
  position: absolute;
  top: 0.5rem;
  right: 0.75rem;
  border: none;
  background: transparent;
  font-size: 1.1rem;
  cursor: pointer;
}
.wheel-stage {
  position: relative;
  width: 300px;
  height: 300px;
  margin: 0.5rem auto;
}
.wheel {
  width: 300px;
  height: 300px;
}
.wheel-pointer {
  position: absolute;
  top: -6px;
  left: 50%;
  transform: translateX(-50%);
  width: 0;
  height: 0;
  border-left: 12px solid transparent;
  border-right: 12px solid transparent;
  border-top: 20px solid #d4380d;
  z-index: 2;
}
.wheel-result {
  margin: 0.75rem 0;
  line-height: 1.5;
}
</style>
