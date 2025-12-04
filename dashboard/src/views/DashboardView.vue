<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { collection, getDocs, getFirestore } from 'firebase/firestore';

interface Stat {
  label: string;
  value: number;
  change: number;
}

const firestore = getFirestore();
const stats = ref<Stat[]>([
  { label: 'Total Pins', value: 0, change: 12 },
  { label: 'Active Users', value: 0, change: 8 },
  { label: 'Boards Created', value: 0, change: 5 },
  { label: 'Engagements Today', value: 0, change: 23 },
]);

onMounted(async () => {
  try {
    // Fetch real stats from Firestore
    const pinsSnap = await getDocs(collection(firestore, 'pins'));
    const usersSnap = await getDocs(collection(firestore, 'users'));
    const boardsSnap = await getDocs(collection(firestore, 'boards'));

    stats.value[0].value = pinsSnap.size;
    stats.value[1].value = usersSnap.size;
    stats.value[2].value = boardsSnap.size;
  } catch (error) {
    console.error('Failed to load stats:', error);
  }
});
</script>

<template>
  <div class="p-8">
    <h2 class="text-3xl font-bold mb-8 text-gray-900">Dashboard</h2>

    <!-- Stats Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
      <div v-for="stat in stats" :key="stat.label" class="bg-white rounded-lg shadow p-6">
        <p class="text-gray-500 text-sm mb-2">{{ stat.label }}</p>
        <p class="text-3xl font-bold text-gray-900">{{ stat.value }}</p>
        <p :class="['text-sm', stat.change >= 0 ? 'text-green-600' : 'text-red-600']">
          {{ stat.change >= 0 ? '+' : '' }}{{ stat.change }}% from last week
        </p>
      </div>
    </div>

    <!-- Quick Actions -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <div class="bg-white rounded-lg shadow p-6">
        <h3 class="text-lg font-semibold mb-4">Quick Actions</h3>
        <router-link to="/content" class="block bg-blue-600 hover:bg-blue-700 text-white py-2 px-4 rounded mb-2">
          Manage Content
        </router-link>
        <router-link to="/users" class="block bg-green-600 hover:bg-green-700 text-white py-2 px-4 rounded mb-2">
          Manage Users
        </router-link>
        <router-link to="/analytics" class="block bg-purple-600 hover:bg-purple-700 text-white py-2 px-4 rounded">
          View Analytics
        </router-link>
      </div>

      <div class="bg-white rounded-lg shadow p-6 lg:col-span-2">
        <h3 class="text-lg font-semibold mb-4">Recent Activity</h3>
        <p class="text-gray-600 text-sm">Activity log will appear here as users interact with the app.</p>
      </div>
    </div>
  </div>
</template>

<style scoped></style>
