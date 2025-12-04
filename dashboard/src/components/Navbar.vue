<script setup lang="ts">
import { computed } from 'vue';
import { getAuth } from 'firebase/auth';
import { useRouter } from 'vue-router';

const auth = getAuth();
const user = computed(() => auth.currentUser);
const router = useRouter();

const emit = defineEmits(['logout']);

const handleLogout = () => {
  emit('logout');
};
</script>

<template>
  <header class="bg-white shadow">
    <div class="px-8 py-4 flex justify-between items-center">
      <h1 class="text-2xl font-bold text-gray-900">Discover Admin</h1>
      <div class="flex items-center gap-4">
        <span class="text-sm text-gray-600">{{ user?.email }}</span>
        <button
          @click="handleLogout"
          class="bg-red-600 hover:bg-red-700 text-white py-2 px-4 rounded"
        >
          Logout
        </button>
      </div>
    </div>
  </header>
</template>

<style scoped></style>
