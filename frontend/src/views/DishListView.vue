<script setup lang="ts">
import { computed, onMounted, reactive, ref, watch } from 'vue'
import { showToast } from 'vant'
import { useRouter } from 'vue-router'
import {
  getRandomDish,
  listCanteens,
  listDishes,
  listRestaurants,
  listShops,
  listTags,
  searchByNaturalLanguage,
} from '../api/data'
import type { Canteen, Dish, DishFilters, Restaurant, SearchIntent, Shop, Tag } from '../api/data'
import { useAuthStore } from '../stores/auth'
import { useFavorites } from '../composables/useFavorites'

const categories = ['主食', '荤菜', '素菜', '汤羹', '小吃', '饮品', '甜点']
const mealPeriods = [
  { value: 1, label: '早餐' },
  { value: 2, label: '午餐' },
  { value: 4, label: '晚餐' },
  { value: 8, label: '夜宵' },
]
const canteens = ref<Canteen[]>([])
const restaurants = ref<Restaurant[]>([])
const shops = ref<Shop[]>([])
const tags = ref<Tag[]>([])
const auth = useAuthStore()
const router = useRouter()
const favorites = useFavorites(1, auth, router)
const dishes = ref<Dish[]>([])
const total = ref(0)
const pickingRandom = ref(false)
const randomDish = ref<Dish | null>(null)
const decisionHero = ref<{ scrollIntoView: () => void } | null>(null)
const state = ref<'loading' | 'ready' | 'empty' | 'error'>('loading')
const naturalQuery = ref('')
const naturalIntent = ref<SearchIntent | null>(null)
const naturalNotice = ref('')
const naturalLoading = ref(false)
const filters = reactive({
  canteenId: '',
  restaurantId: '',
  shopId: '',
  category: '',
  spiceLevel: '',
  mealTypes: [] as number[],
  tagId: '',
  minPrice: '',
  maxPrice: '',
})
const page = ref(1)
const size = 12
const availableRestaurants = computed(() =>
  filters.canteenId
    ? restaurants.value.filter((r) => r.canteenId === Number(filters.canteenId))
    : restaurants.value,
)
const availableShops = computed(() => {
  if (filters.restaurantId) {
    return shops.value.filter((shop) => shop.restaurantId === Number(filters.restaurantId))
  }
  if (filters.canteenId) {
    return shops.value.filter((shop) => shop.canteenId === Number(filters.canteenId))
  }
  return shops.value
})

async function loadOptions() {
  try {
    const [canteenResult, restaurantResult, shopResult, tagResult] = await Promise.all([
      listCanteens(),
      listRestaurants(),
      listShops(),
      listTags(),
    ])
    canteens.value = canteenResult.records
    restaurants.value = restaurantResult.records
    shops.value = shopResult.records
    tags.value = tagResult.records
  } catch {
    showToast('筛选项加载失败，请稍后重试')
  }
}

function toggleMeal(value: number) {
  const idx = filters.mealTypes.indexOf(value)
  if (idx >= 0) {
    filters.mealTypes.splice(idx, 1)
  } else {
    filters.mealTypes.push(value)
  }
}

async function search(reset = true) {
  if (reset) {
    page.value = 1
    naturalIntent.value = null
    naturalNotice.value = ''
  }
  state.value = 'loading'
  const params: DishFilters = { page: page.value, size }
  if (filters.canteenId) params.canteenId = Number(filters.canteenId)
  if (filters.restaurantId) params.restaurantId = Number(filters.restaurantId)
  if (filters.shopId) params.shopId = Number(filters.shopId)
  if (filters.category) params.category = Number(filters.category)
  if (filters.spiceLevel) params.spiceLevel = Number(filters.spiceLevel)
  if (filters.mealTypes.length) params.mealTypes = [...filters.mealTypes]
  if (filters.tagId) params.tagId = Number(filters.tagId)
  if (filters.minPrice) params.minPrice = Number(filters.minPrice)
  if (filters.maxPrice) params.maxPrice = Number(filters.maxPrice)
  try {
    const result = await listDishes(params)
    dishes.value = result.records || []
    total.value = result.total
    state.value = dishes.value.length ? 'ready' : 'empty'
  } catch (error) {
    state.value = 'error'
    showToast(error instanceof Error ? error.message : '菜品加载失败')
  }
}

async function searchNaturally(reset = true) {
  if (!naturalQuery.value.trim()) return
  if (reset) page.value = 1
  naturalLoading.value = true
  state.value = 'loading'
  try {
    const result = await searchByNaturalLanguage(naturalQuery.value.trim(), page.value)
    naturalIntent.value = result.conditions
    naturalNotice.value = result.notice
    dishes.value = result.result.records
    total.value = result.result.total
    state.value = dishes.value.length ? 'ready' : 'empty'
  } catch {
    state.value = 'error'
    naturalNotice.value = '自然语言筛选暂时不可用，请检查网络或重试。'
  } finally {
    naturalLoading.value = false
  }
}

async function pickRandomDish() {
  if (pickingRandom.value) return
  pickingRandom.value = true
  randomDish.value = null
  try {
    const params: DishFilters = {}
    if (filters.canteenId) params.canteenId = Number(filters.canteenId)
    if (filters.restaurantId) params.restaurantId = Number(filters.restaurantId)
    if (filters.shopId) params.shopId = Number(filters.shopId)
    if (filters.category) params.category = Number(filters.category)
    if (filters.spiceLevel) params.spiceLevel = Number(filters.spiceLevel)
    if (filters.mealTypes.length) params.mealTypes = [...filters.mealTypes]
    if (filters.tagId) params.tagId = Number(filters.tagId)
    if (filters.minPrice) params.minPrice = Number(filters.minPrice)
    if (filters.maxPrice) params.maxPrice = Number(filters.maxPrice)
    randomDish.value = await getRandomDish(params)
  } catch (error) {
    showToast(error instanceof Error ? error.message : '暂时没有符合条件的菜品')
  } finally {
    pickingRandom.value = false
  }
}

function drawFromShortcut() {
  decisionHero.value?.scrollIntoView()
  void pickRandomDish()
}

function clearFilters() {
  naturalQuery.value = ''
  naturalIntent.value = null
  naturalNotice.value = ''
  Object.assign(filters, {
    canteenId: '',
    restaurantId: '',
    shopId: '',
    category: '',
    spiceLevel: '',
    mealTypes: [],
    tagId: '',
    minPrice: '',
    maxPrice: '',
  })
  void search()
}

function spiceLabel(level: number) {
  return ['不辣', '微辣', '中辣', '重辣'][level] ?? '不辣'
}

function mealLabel(mask: number) {
  const meals = [
    [1, '早餐'],
    [2, '午餐'],
    [4, '晚餐'],
    [8, '夜宵'],
  ] as const
  return meals
    .filter(([flag]) => (mask & flag) > 0)
    .map(([, label]) => label)
    .join(' · ')
}

function previousPage() {
  if (page.value > 1) {
    page.value -= 1
    void (naturalIntent.value ? searchNaturally(false) : search(false))
  }
}

function nextPage() {
  if (page.value < Math.ceil(total.value / size)) {
    page.value += 1
    void (naturalIntent.value ? searchNaturally(false) : search(false))
  }
}

onMounted(() => {
  void loadOptions()
  void search()
})
watch(() => auth.isLoggedIn, favorites.refresh, { immediate: true })
</script>

<template>
  <main class="page dining-home">
    <header
      id="meal-decision"
      ref="decisionHero"
      class="page-heading decision-hero"
    >
      <div>
        <span class="eyebrow">A GOOD MEAL STARTS HERE</span>
        <h1>今天到底<em>吃什么？</em></h1>
        <p>先选食堂、再选餐厅和档口，按需筛选；选择太多就抽一道试试。</p>
        <button
          class="button decision-button"
          type="button"
          :disabled="pickingRandom"
          @click="pickRandomDish"
        >
          {{ pickingRandom ? '正在抽取…' : randomDish ? '再来一份灵感' : '帮我决定吃什么' }}
        </button>
      </div>
      <div
        class="decision-stage"
        :aria-busy="pickingRandom"
      >
        <article
          v-if="randomDish"
          :key="randomDish.id"
          class="decision-result"
        >
          <img
            v-if="randomDish.imageUrl"
            :src="randomDish.imageUrl"
            :alt="randomDish.dishName"
          />
          <div>
            <p role="status">今日美味已揭晓</p>
            <h2>{{ randomDish.dishName }}</h2>
            <p>¥{{ Number(randomDish.price).toFixed(2) }} · {{ randomDish.shopName }}</p>
            <RouterLink :to="`/dishes/${randomDish.id}`">查看菜品详情 →</RouterLink>
          </div>
        </article>
        <svg
          v-else
          class="decision-bowl"
          :class="{ drawing: pickingRandom }"
          viewBox="0 0 280 195"
          aria-hidden="true"
        >
          <path
            d="M27 137h226M32 154h216M53 171h174"
            stroke="#292524"
            stroke-width="2"
            opacity=".2"
          />
          <path
            d="m104 91 119-66m-102 68 111-49"
            stroke="#292524"
            stroke-width="9"
            stroke-linecap="round"
          />
          <path
            d="M59 93h162c-5 43-29 65-81 65S65 136 59 93Z"
            fill="#ff6b35"
            stroke="#292524"
            stroke-width="4"
          />
          <ellipse
            cx="140"
            cy="91"
            rx="81"
            ry="22"
            fill="#fff8ed"
            stroke="#292524"
            stroke-width="4"
          />
          <path
            d="M85 94c17-20 31-20 46 0s32-18 46-4 22 7 28 2"
            fill="none"
            stroke="#a5421b"
            stroke-width="4"
            stroke-linecap="round"
          />
          <path
            d="m99 79 18 7m27-8 18 8m12-7 16 5"
            stroke="#337656"
            stroke-width="6"
            stroke-linecap="round"
          />
          <path
            d="M115 159h50l-7 12h-36Z"
            fill="#79c99e"
            stroke="#292524"
            stroke-width="4"
          />
          <path
            d="M54 32v27M41 46h26m172 46v22m-11-11h22"
            stroke="#292524"
            stroke-width="3"
            stroke-linecap="round"
          />
        </svg>
      </div>
    </header>

    <nav class="discovery-nav" aria-label="菜品功能导航">
      <a href="#natural-search">一句话找菜</a>
      <a href="#locations">按地点查看</a>
      <a href="#filters">筛选菜品</a>
      <a href="#menu">全部菜品</a>
      <button type="button" :disabled="pickingRandom" @click="drawFromShortcut">随机推荐</button>
      <RouterLink class="discovery-favorites-link" to="/favorites">我的收藏</RouterLink>
      <RouterLink v-if="auth.isAdmin" to="/admin">后台管理</RouterLink>
    </nav>

    <section
      class="natural-search surface"
      id="natural-search"
      aria-label="自然语言找菜"
    >
      <div>
        <h2>一句话找菜</h2>
      </div>
      <form
        class="natural-search-form"
        @submit.prevent="searchNaturally()"
      >
        <input
          v-model="naturalQuery"
          aria-label="用一句话描述筛选条件"
          maxlength="500"
          placeholder="例如：20 元以内、不辣的午餐"
        >
        <button
          class="button"
          type="submit"
          :disabled="naturalLoading"
        >
          {{ naturalLoading ? '正在理解…' : '帮我找菜' }}
        </button>
      </form>
      <p
        v-if="naturalNotice"
        class="natural-notice"
        aria-live="polite"
      >
        {{ naturalNotice }}
      </p>
      <div
        v-if="naturalIntent"
        class="intent-chips"
        aria-label="识别到的条件"
      >
        <span
          v-if="naturalIntent.budgetMax != null"
          class="pill"
        >预算 ≤ ¥{{ naturalIntent.budgetMax }}</span>
        <span
          v-if="naturalIntent.maxSpiceLevel != null"
          class="pill"
        >辣度 ≤ {{ ['不辣', '微辣', '中辣', '重辣'][naturalIntent.maxSpiceLevel] }}</span>
        <span
          v-if="naturalIntent.canteenKeyword"
          class="pill"
        >{{
          naturalIntent.canteenKeyword
        }}</span>
        <span
          v-if="naturalIntent.shopKeyword"
          class="pill"
        >{{ naturalIntent.shopKeyword }}</span>
        <span
          v-if="naturalIntent.mealType"
          class="pill"
        >{{
          { 1: '早餐', 2: '午餐', 4: '晚餐', 8: '夜宵' }[naturalIntent.mealType]
        }}</span>
        <span
          v-if="naturalIntent.keyword"
          class="pill"
        >关键词：{{ naturalIntent.keyword }}</span>
        <span
          v-if="naturalIntent.nearby"
          class="pill"
        >优先附近</span>
      </div>
    </section>

    <section
      v-if="canteens.length"
      class="canteen-strip"
      id="locations"
      aria-label="按食堂浏览"
    >
      <div class="canteen-strip-heading">
        <span class="eyebrow">按地点探索</span><span>食堂 · 门店 · 菜品</span>
      </div>
      <div class="canteen-strip-list">
        <RouterLink
          v-for="canteen in canteens"
          :key="canteen.id"
          :to="`/canteens/${canteen.id}`"
          class="canteen-chip"
        >
          <span aria-hidden="true">🏫</span><span><strong>{{ canteen.canteenName }}</strong><small>{{ canteen.campus }}</small></span><span aria-hidden="true">→</span>
        </RouterLink>
      </div>
    </section>

    <section
      class="filter-panel surface"
      id="filters"
      aria-label="菜品筛选"
    >
      <div class="filter-group">
        <span class="group-title">地点</span>
        <div class="field">
          <label for="canteen-filter">食堂</label>
          <select
            id="canteen-filter"
            v-model="filters.canteenId"
            @change="filters.restaurantId = ''; filters.shopId = ''"
          >
            <option value="">
              全部食堂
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
          <label for="restaurant-filter">餐厅</label>
          <select
            id="restaurant-filter"
            v-model="filters.restaurantId"
            :disabled="!filters.canteenId"
            @change="filters.shopId = ''"
          >
            <option value="">
              全部餐厅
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
        <div class="field">
          <label for="shop-filter">档口</label>
          <select
            id="shop-filter"
            v-model="filters.shopId"
          >
            <option value="">
              全部档口
            </option>
            <option
              v-for="shop in availableShops"
              :key="shop.id"
              :value="String(shop.id)"
            >
              {{ shop.shopName }}
            </option>
          </select>
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">用餐时段</span>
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
        <span class="group-title">口味</span>
        <div class="field">
          <label for="spice-filter">辣度上限</label>
          <select
            id="spice-filter"
            v-model="filters.spiceLevel"
          >
            <option value="">
              不限辣度
            </option>
            <option value="0">
              不辣
            </option>
            <option value="1">
              微辣及以下
            </option>
            <option value="2">
              中辣及以下
            </option>
            <option value="3">
              重辣及以下
            </option>
          </select>
        </div>
        <div class="field">
          <label for="tag-filter">口味标签</label>
          <select
            id="tag-filter"
            v-model="filters.tagId"
          >
            <option value="">
              全部标签
            </option>
            <option
              v-for="tag in tags"
              :key="tag.id"
              :value="String(tag.id)"
            >
              {{ tag.tagName }}
            </option>
          </select>
        </div>
      </div>

      <div class="filter-group">
        <span class="group-title">菜品分类与价格</span>
        <div class="field">
          <label for="category-filter">菜品分类</label>
          <select
            id="category-filter"
            v-model="filters.category"
          >
            <option value="">
              全部分类
            </option>
            <option
              v-for="(name, index) in categories"
              :key="name"
              :value="String(index + 1)"
            >
              {{ name }}
            </option>
          </select>
        </div>
        <div class="field">
          <label for="min-price">最低价格</label>
          <input
            id="min-price"
            v-model="filters.minPrice"
            type="number"
            min="0"
            step="0.5"
            placeholder="不限"
          >
        </div>
        <div class="field">
          <label for="max-price">最高价格</label>
          <input
            id="max-price"
            v-model="filters.maxPrice"
            type="number"
            min="0"
            step="0.5"
            placeholder="不限"
          >
        </div>
      </div>

      <div class="filter-actions">
        <button
          class="button"
          type="button"
          @click="search()"
        >
          筛选菜品
        </button>
        <button
          class="button secondary"
          type="button"
          @click="clearFilters"
        >
          重置
        </button>
        <button
          class="button random-dish-button"
          :disabled="pickingRandom"
          type="button"
          @click="drawFromShortcut"
        >
          {{ pickingRandom ? '正在挑选…' : '帮我随机挑一份' }}
        </button>
      </div>
    </section>

    <div class="result-line">
      <span id="menu">全部菜品 · 今日菜单</span><span>共 {{ total }} 道</span>
    </div>
    <div
      v-if="state === 'loading'"
      class="loading-note"
    >
      正在寻找合适的菜品…
    </div>
    <section
      v-else-if="state === 'error'"
      class="surface empty-state"
    >
      <span class="emoji">🥲</span>
      <h2>菜单暂时没有连上</h2>
      <p>检查网络后再试一次。</p>
      <button
        class="button small"
        type="button"
        @click="search(false)"
      >
        重新加载
      </button>
    </section>
    <section
      v-else-if="state === 'empty'"
      class="surface empty-state"
    >
      <span class="emoji">🍽️</span>
      <h2>没有找到匹配的菜品</h2>
      <p>放宽价格或口味条件，再看看吧。</p>
      <button
        class="button secondary small"
        type="button"
        @click="clearFilters"
      >
        清除筛选
      </button>
    </section>
    <section
      v-else
      class="dish-grid"
      aria-label="菜品列表"
    >
      <article
        v-for="dish in dishes"
        :key="dish.id"
        class="dish-card"
        :data-category="dish.category"
      >
        <RouterLink class="dish-visual" :to="`/dishes/${dish.id}`" :aria-label="`查看${dish.dishName}详情`">
          <img
            v-if="dish.imageUrl"
            :src="dish.imageUrl"
            :alt="dish.dishName"
            loading="lazy"
          >
          <span
            v-else
            aria-hidden="true"
          >{{
            ['🍜', '🥘', '🥗', '🍲', '🥟', '🧋', '🍮'][dish.category - 1] || '🍽️'
          }}</span>
        </RouterLink>
        <div class="dish-body">
          <div class="dish-topline">
            <h2>
              <RouterLink :to="`/dishes/${dish.id}`">
                {{ dish.dishName }}
              </RouterLink>
            </h2>
            <div class="dish-card-actions">
              <span class="price">¥{{ Number(dish.price).toFixed(2) }}</span>
              <button
                class="favorite-icon-button"
                :class="{ saved: favorites.isSaved(dish.id) }"
                :aria-label="favorites.isSaved(dish.id) ? '取消收藏' : '收藏菜品'"
                :aria-pressed="favorites.isSaved(dish.id)"
                :disabled="favorites.isBusy(dish.id)"
                type="button"
                @click.stop="favorites.toggle(dish.id)"
              >
                {{ favorites.isSaved(dish.id) ? '♥' : '♡' }}
              </button>
            </div>
          </div>
          <div class="dish-meta">
            <span class="pill">{{ categories[dish.category - 1] }}</span>
            <span class="pill">{{ spiceLabel(dish.spiceLevel) }}</span>
            <span
              v-if="dish.isSignature"
              class="pill"
            >招牌</span>
          </div>
          <p
            v-if="dish.description"
            class="dish-description"
          >
            {{ dish.description }}
          </p>
          <div class="dish-location">
            <RouterLink :to="`/shops/${dish.shopId}`">
              {{ dish.shopName }}
            </RouterLink>
            <RouterLink :to="`/canteens/${dish.canteenId}`">
              {{ dish.canteenName }}
            </RouterLink>
            <span>{{ mealLabel(dish.mealType) }}</span>
          </div>
        </div>
      </article>
    </section>
    <div
      v-if="state === 'ready' && total > size"
      class="pagination"
    >
      <button
        class="button secondary small"
        :disabled="page <= 1"
        type="button"
        @click="previousPage"
      >
        上一页
      </button>
      <span>第 {{ page }} 页 · 共 {{ Math.ceil(total / size) }} 页</span>
      <button
        class="button secondary small"
        :disabled="page >= Math.ceil(total / size)"
        type="button"
        @click="nextPage"
      >
        下一页
      </button>
    </div>
  </main>
</template>

<style scoped>
.filter-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  padding: 0.5rem 0;
  border-top: 1px solid rgba(0, 0, 0, 0.05);
}
.filter-group:first-child {
  border-top: none;
}
.group-title {
  font-size: 0.8rem;
  font-weight: 600;
  color: #8a6d3b;
  letter-spacing: 0.04em;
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
</style>
