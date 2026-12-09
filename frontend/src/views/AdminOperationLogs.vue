<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue'
import { request } from '../api/request'
import type { PageResult } from '../api/data'

interface Operation {
  id: number
  operatorId: number
  operatorName?: string
  module: string
  action: number
  targetId: number
  createTime: string
}

const modules: Record<string, string> = {
  user: '用户', canteen: '食堂', shop: '档口', dish: '菜品', tag: '标签',
}
const actions: Record<number, string> = { 1: '新增', 2: '编辑', 3: '删除', 4: '批量导入' }
const filters = reactive({ module: '', action: '', targetId: '' })
let applied = { ...filters }
const result = ref<PageResult<Operation>>()
const loading = ref(false)
const error = ref('')

async function load(page: number) {
  loading.value = true
  error.value = ''
  try {
    result.value = await request.get<never, PageResult<Operation>>('/admin/operation-logs', {
      params: {
        page,
        module: applied.module || undefined,
        action: applied.action || undefined,
        targetId: applied.targetId.trim() || undefined,
      },
    })
  } catch (failure) {
    error.value = failure instanceof Error ? failure.message : '操作日志加载失败'
  } finally {
    loading.value = false
  }
}

function search() {
  applied = { ...filters }
  void load(1)
}

onMounted(() => load(1))
</script>

<template>
  <section class="surface operation-panel">
    <h2>操作日志</h2>
    <form
      class="admin-toolbar"
      @submit.prevent="search"
    >
      <div class="filter-field">
        <label for="audit-module">模块</label>
        <select
          id="audit-module"
          v-model="filters.module"
        >
          <option value="">
            全部模块
          </option>
          <option
            v-for="(label, code) in modules"
            :key="code"
            :value="code"
          >
            {{ label }}
          </option>
        </select>
      </div>
      <div class="filter-field">
        <label for="audit-action">操作</label>
        <select
          id="audit-action"
          v-model="filters.action"
        >
          <option value="">
            全部操作
          </option>
          <option
            v-for="(label, code) in actions"
            :key="code"
            :value="String(code)"
          >
            {{ label }}
          </option>
        </select>
      </div>
      <label>
        对象 ID
        <input
          v-model="filters.targetId"
          inputmode="numeric"
          pattern="[1-9][0-9]*"
          maxlength="19"
        >
      </label>
      <button
        class="button small"
        :disabled="loading"
      >
        查询
      </button>
    </form>
    <p
      v-if="loading"
      role="status"
    >
      正在加载操作日志…
    </p>
    <p
      v-else-if="error"
      role="alert"
    >
      {{ error }}
    </p>
    <p v-else-if="!result?.records.length">
      没有匹配的操作记录
    </p>
    <template v-else>
      <div class="admin-list">
        <article
          v-for="entry in result.records"
          :key="entry.id"
          class="admin-row"
        >
          <div>
            <strong>{{ modules[entry.module] ?? entry.module }} · {{ actions[entry.action] ?? entry.action }}</strong>
            <small>
              {{ entry.createTime.replace('T', ' ') }} ·
              操作人 {{ entry.operatorName ?? ('#' + entry.operatorId) }} · 对象 #{{ entry.targetId }}
            </small>
          </div>
        </article>
      </div>
    </template>
    <div
      v-if="result && !error"
      class="admin-toolbar"
    >
      <button
        class="button small secondary"
        :disabled="loading || result.page <= 1"
        @click="load(result.page - 1)"
      >
        上一页
      </button>
      <span>第 {{ result.page }} 页 · 共 {{ result.total }} 条</span>
      <button
        class="button small secondary"
        :disabled="loading || result.page * result.size >= result.total"
        @click="load(result.page + 1)"
      >
        下一页
      </button>
    </div>
  </section>
</template>

<style scoped>
.operation-panel { padding: 18px; }
.admin-toolbar { flex-wrap: wrap; justify-content: flex-start; margin: 12px 0; }
.admin-toolbar .filter-field, .admin-toolbar > label { display: grid; gap: 4px; }
input, select { max-width: 100%; padding: 8px; border: 1px solid #a8a39b; border-radius: 8px; }
input { width: 10rem; }
.admin-row { border-bottom: 1px solid #dedbd5; }
</style>
