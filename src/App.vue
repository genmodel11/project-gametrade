<script setup>
import { ref } from 'vue'
import MarketplaceView from './components/MarketplaceView.vue'
import SellerView from './components/SellerView.vue'
import OrdersView from './components/OrdersView.vue'
import BlacklistView from './components/BlacklistView.vue'
import AdminView from './components/AdminView.vue'
import AuthView from './components/AuthView.vue'

const currentUser = ref(null)
const page = ref('market') // 'market' | 'seller' | 'orders' | 'blacklist' | 'admin' | 'auth'

const onLoginSuccess = (u) => {
  currentUser.value = u
  page.value = u.role === 'admin' ? 'admin' : 'market'
}

const logout = () => {
  currentUser.value = null
  page.value = 'market'
}
</script>

<template>
  <nav class="navbar navbar-expand-lg navbar-dark gt-nav">
    <div class="container">
      <a class="navbar-brand gt-brand" href="#" @click.prevent="page = 'market'">
        <span class="gt-brand-logo">🎮</span>
        <span>Game<span class="accent">Trade</span></span>
      </a>
      <div class="collapse navbar-collapse show">
        <ul class="navbar-nav me-auto ms-lg-3">
          <li class="nav-item">
            <a href="#" class="nav-link" :class="{ active: page === 'market' }" @click.prevent="page = 'market'">
              ตลาดไอเทม
            </a>
          </li>
          <li class="nav-item">
            <a href="#" class="nav-link" :class="{ active: page === 'blacklist' }" @click.prevent="page = 'blacklist'">
              ตรวจสอบ Blacklist
            </a>
          </li>
          <li v-if="currentUser && (currentUser.role === 'seller' || currentUser.role === 'admin')" class="nav-item">
            <a href="#" class="nav-link" :class="{ active: page === 'seller' }" @click.prevent="page = 'seller'">
              จัดการประกาศขาย
            </a>
          </li>
          <li v-if="currentUser" class="nav-item">
            <a href="#" class="nav-link" :class="{ active: page === 'orders' }" @click.prevent="page = 'orders'">
              ประวัติการซื้อขาย
            </a>
          </li>
          <li v-if="currentUser && currentUser.role === 'admin'" class="nav-item">
            <a href="#" class="nav-link" :class="{ active: page === 'admin' }" @click.prevent="page = 'admin'">
              Admin Dashboard
            </a>
          </li>
        </ul>

        <div class="d-flex align-items-center gap-2">
          <template v-if="currentUser">
            <div class="gt-user-chip">
              <span class="gt-avatar">{{ (currentUser.fullname || currentUser.username || '?').charAt(0) }}</span>
              <div class="lh-sm">
                <div class="text-white">{{ currentUser.fullname }}</div>
                <div class="gt-role">{{ currentUser.role }}</div>
              </div>
            </div>
            <button class="btn btn-outline-light btn-sm" @click="logout">ออกจากระบบ</button>
          </template>
          <button v-else class="btn btn-primary btn-sm px-3" @click="page = 'auth'">เข้าสู่ระบบ / สมัครสมาชิก</button>
        </div>
      </div>
    </div>
  </nav>

  <MarketplaceView v-if="page === 'market'" :user="currentUser" />
  <BlacklistView v-else-if="page === 'blacklist'" />
  <SellerView v-else-if="page === 'seller' && currentUser" :user="currentUser" />
  <OrdersView v-else-if="page === 'orders' && currentUser" :user="currentUser" />
  <AdminView v-else-if="page === 'admin' && currentUser" :user="currentUser" />
  <AuthView v-else @login-success="onLoginSuccess" />

  <footer class="gt-footer">
    <div class="container d-flex flex-wrap justify-content-between gap-2">
      <span>© GameTrade — ระบบซื้อขายไอเทมเกมออนไลน์ พร้อมระบบตรวจสอบผู้ขาย</span>
      <span>ICT12367</span>
    </div>
  </footer>
</template>

<style>
body {
  font-family: 'Kanit', 'Leelawadee UI', Tahoma, sans-serif;
}
</style>
