<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { showConfirmDialog, showToast } from 'vant'
import { request } from '../api/request'
import type { PageResult } from '../api/data'

interface Account {
  id: number
  username: string
  nickname?: string
  role: number
  status: number
}

const result = ref<PageResult<Account>>()
const keyword = ref('')
const status = ref('')
const busy = ref(false)
const errorMessage = ref('')

async function load(page = 1) {
  busy.value = true
  errorMessage.value = ''
  try {
    result.value = await request.get<never, PageResult<Account>>('/admin/users', {
      params: { page, keyword: keyword.value.trim(), status: status.value || undefined },
    })
  } catch (error) {
    errorMessage.value = error instanceof Error ? error.message : '加载账号失败'
  } finally {
    busy.value = false
  }
}

async function changeStatus(account: Account) {
  const next = account.status === 1 ? 0 : 1
  const action = next ? '启用' : '禁用'
  try {
    await showConfirmDialog({ title: action + '账号', message: account.username })
    busy.value = true
    await request.patch('/admin/users/' + account.id + '/status', { status: next })
    showToast(action + '成功')
    await load(result.value?.page)
  } catch (error) {
    if (error !== 'cancel') showToast(error instanceof Error ? error.message : '更新失败')
  } finally {
    busy.value = false
  }
}

onMounted(() => load())
</script>

<template>
  <section class="surface account-panel">
    <h2>用户账号</h2>
    <form
      class="admin-toolbar"
      @submit.prevent="load()"
    >
      <input
        v-model="keyword"
        maxlength="32"
        aria-label="用户名或昵称"
        placeholder="用户名或昵称"
      >
      <select
        v-model="status"
        aria-label="账号状态"
      >
        <option value="">
          全部状态
        </option>
        <option value="1">
          正常
        </option>
        <option value="0">
          禁用
        </option>
      </select>
      <button
        class="button small"
        :disabled="busy"
      >
        查询
      </button>
    </form>
    <p
      v-if="errorMessage"
      role="alert"
    >
      {{ errorMessage }}
    </p>
    <p
      v-else-if="busy"
      role="status"
    >
      正在处理…
    </p>
    <p v-else-if="!result?.records.length">
      没有匹配的账号
    </p>
    <div
      v-if="result?.records.length"
      class="admin-list"
    >
      <article
        v-for="account in result.records"
        :key="account.id"
        class="admin-row"
      >
        <div>
          <strong>{{ account.username }}</strong>
          <small>
            {{ account.nickname }} · {{ account.role === 2 ? '管理员' : '普通用户' }}
            · {{ account.status === 1 ? '正常' : '禁用' }}
          </small>
        </div>
        <button
          v-if="account.role === 1"
          class="button small secondary"
          :disabled="busy"
          @click="changeStatus(account)"
        >
          {{ account.status === 1 ? '禁用' : '启用' }}
        </button>
      </article>
    </div>
    <div
      v-if="result"
      class="admin-toolbar"
    >
      <button
        class="button small secondary"
        :disabled="busy || result.page <= 1"
        @click="load(result.page - 1)"
      >
        上一页
      </button>
      <span>第 {{ result.page }} 页 · 共 {{ result.total }} 条</span>
      <button
        class="button small secondary"
        :disabled="busy || result.page * result.size >= result.total"
        @click="load(result.page + 1)"
      >
        下一页
      </button>
    </div>
  </section>
</template>

<style scoped>
.account-panel { padding: 18px; }
.admin-toolbar { flex-wrap: wrap; }
.admin-row { border-bottom: 1px solid #dedbd5; }
input, select { max-width: 100%; padding: 8px; border: 1px solid #a8a39b; border-radius: 8px; }
</style>
