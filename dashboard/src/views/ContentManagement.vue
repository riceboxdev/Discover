<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { collection, getDocs, deleteDoc, doc, getFirestore } from 'firebase/firestore';

interface Pin {
  id: string;
  title: string;
  description: string;
  userId: string;
  createdAt: any;
}

const firestore = getFirestore();
const pins = ref<Pin[]>([]);
const loading = ref(true);

onMounted(async () => {
  try {
    const querySnapshot = await getDocs(collection(firestore, 'pins'));
    pins.value = querySnapshot.docs.map((doc) => ({
      id: doc.id,
      ...doc.data(),
    })) as Pin[];
  } catch (error) {
    console.error('Failed to load pins:', error);
  } finally {
    loading.value = false;
  }
});

const handleDelete = async (pinId: string) => {
  if (confirm('Are you sure you want to delete this pin?')) {
    try {
      await deleteDoc(doc(firestore, 'pins', pinId));
      pins.value = pins.value.filter((p) => p.id !== pinId);
    } catch (error) {
      console.error('Failed to delete pin:', error);
    }
  }
};
</script>

<template>
  <div class="p-8">
    <h2 class="text-3xl font-bold mb-8 text-gray-900">Content Management</h2>

    <div v-if="loading" class="text-center py-8">
      <p class="text-gray-600">Loading pins...</p>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Title</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">User</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Created</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="pin in pins" :key="pin.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ pin.title }}</div>
              <div class="text-sm text-gray-500">{{ pin.description }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">{{ pin.userId }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">
              {{ new Date(pin.createdAt?.toDate()).toLocaleDateString() }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm">
              <button
                @click="handleDelete(pin.id)"
                class="text-red-600 hover:text-red-900 font-semibold"
              >
                Delete
              </button>
            </td>
          </tr>
        </tbody>
      </table>

      <div v-if="pins.length === 0" class="text-center py-8 text-gray-600">
        No pins found. Upload some content from the iOS app!
      </div>
    </div>
  </div>
</template>

<style scoped></style>
