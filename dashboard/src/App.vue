<script setup lang="ts">
import { computed, onMounted } from 'vue';
import { getAuth, onAuthStateChanged, signOut } from 'firebase/auth';
import { useRouter } from 'vue-router';
import Navbar from '@/components/Navbar.vue';
import Sidebar from '@/components/Sidebar.vue';

const router = useRouter();
const auth = getAuth();
const isAuthenticated = computed(() => !!auth.currentUser);

onMounted(() => {
  onAuthStateChanged(auth, (user) => {
    if (!user) {
      router.push('/login');
    }
  });
});

const handleLogout = async () => {
  try {
    await signOut(auth);
    router.push('/login');
  } catch (error) {
    console.error('Logout failed:', error);
  }
};
</script>

<template>
  <div class="flex h-screen bg-gray-100">
    <Sidebar v-if="isAuthenticated" />
    <div class="flex flex-col flex-1">
      <Navbar v-if="isAuthenticated" @logout="handleLogout" />
      <main class="flex-1 overflow-auto">
        <router-view />
      </main>
    </div>
  </div>
</template>

<style scoped></style>
