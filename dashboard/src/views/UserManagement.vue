<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { collection, getDocs, getFirestore } from 'firebase/firestore';

interface User {
  id: string;
  email?: string;
  displayName?: string;
  createdAt?: any;
  pinCount?: number;
}

const firestore = getFirestore();
const users = ref<User[]>([]);
const loading = ref(true);

onMounted(async () => {
  try {
    const querySnapshot = await getDocs(collection(firestore, 'users'));
    users.value = querySnapshot.docs.map((doc) => ({
      id: doc.id,
      ...doc.data(),
    })) as User[];
  } catch (error) {
    console.error('Failed to load users:', error);
  } finally {
    loading.value = false;
  }
});
</script>

<template>
  <div class="p-8">
    <h2 class="text-3xl font-bold mb-8 text-gray-900">User Management</h2>

    <div v-if="loading" class="text-center py-8">
      <p class="text-gray-600">Loading users...</p>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Name</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Email</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Pins</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Joined</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="user in users" :key="user.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ user.displayName || 'Unnamed' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">{{ user.email }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">{{ user.pinCount || 0 }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">
              {{ user.createdAt ? new Date(user.createdAt?.toDate()).toLocaleDateString() : 'N/A' }}
            </td>
          </tr>
        </tbody>
      </table>

      <div v-if="users.length === 0" class="text-center py-8 text-gray-600">
        No users found yet.
      </div>
    </div>
  </div>
</template>

<style scoped></style>
