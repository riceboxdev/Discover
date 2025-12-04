<script setup lang="ts">
import { useRouter } from 'vue-router';

const router = useRouter();

const navItems = [
  { label: 'Dashboard', path: '/' },
  { label: 'Content', path: '/content' },
  { label: 'Users', path: '/users' },
  { label: 'Analytics', path: '/analytics' },
];
</script>

<template>
  <nav class="bg-gray-800 text-white w-64 min-h-screen">
    <div class="p-6">
      <h2 class="text-2xl font-bold mb-8">Discover</h2>
      <ul class="space-y-4">
        <li v-for="item in navItems" :key="item.path">
          <router-link
            :to="item.path"
            :class="[
              'block px-4 py-2 rounded transition',
              $route.path === item.path
                ? 'bg-blue-600 text-white'
                : 'hover:bg-gray-700'
            ]"
          >
            {{ item.label }}
          </router-link>
        </li>
      </ul>
    </div>
  </nav>
</template>

<style scoped></style>
