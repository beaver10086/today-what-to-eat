<script setup lang="ts">
import { computed, onMounted, reactive, ref, watch } from 'vue'
import { showToast } from 'vant'
import { useRouter } from 'vue-router'
import { listCanteens, listDishes, listRestaurants, listShops, listTags } from '../api/data'
import type { Canteen, Dish, DishFilters, Restaurant, Shop, Tag } from '../api/data'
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
const state = ref<'loading' | 'ready' | 'empty' | 'error'>('loading')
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
  if (reset) page.value = 1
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

function clearFilters() {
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
    void search(false)
  }
}

function nextPage() {
  if (page.value < Math.ceil(total.value / size)) {
    page.value += 1
    void search(false)
  }
}

onMounted(() => {
  void loadOptions()
  void search()
})
watch(() => auth.isLoggedIn, favorites.refresh, { immediate: true })
</script>

<template>
  <main class="page">
    <header class="page-heading">
      <div>
        <span class="eyebrow">A GOOD MEAL STARTS HERE</span>
        <h1>找一份合口味的</h1>
        <p>先选食堂、再选餐厅和档口，按需筛选今天想吃的那一餐。</p>
      </div>
      <div
        class="plate-badge"
        aria-hidden="true"
      >
        🥢
      </div>
    </header>

    <section
      class="filter-panel surface"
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
      </div>
    </section>

    <div class="result-line">
      <span>今日菜单</span><span>共 {{ total }} 道</span>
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
      >
        <div class="dish-visual">
          <img
            v-if="dish.imageUrl"
            :src="dish.imageUrl"
            :alt="dish.dishName"
          >
          <span
            v-else
            aria-hidden="true"
          >{{
            ['🍜', '🥘', '🥗', '🍲', '🥟', '🧋', '🍮'][dish.category - 1] || '🍽️'
          }}</span>
        </div>
        <div class="dish-body">
          <div class="dish-topline">
            <h2>{{ dish.dishName }}</h2>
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
          <div class="dish-location">
            <RouterLink :to="`/shops/${dish.shopId}`">
              {{ dish.shopName }} · {{ dish.canteenName }}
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
