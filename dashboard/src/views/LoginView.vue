<script setup lang="ts">
import { ref } from 'vue';
import { getAuth, signInWithPopup, GoogleAuthProvider } from 'firebase/auth';
import { useRouter } from 'vue-router';

const router = useRouter();
const loading = ref(false);
const error = ref('');

const handleGoogleSignIn = async () => {
  loading.value = true;
  error.value = '';

  try {
    const auth = getAuth();
    const provider = new GoogleAuthProvider();
    await signInWithPopup(auth, provider);
    router.push('/');
  } catch (err: any) {
    error.value = err.message || 'Sign-in failed';
    console.error('Sign-in error:', err);
  } finally {
    loading.value = false;
  }
};
</script>

<template>
  <div class="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 flex items-center justify-center p-4">
    <div class="bg-white rounded-lg shadow-xl p-8 w-full max-w-md">
      <h1 class="text-3xl font-bold text-center mb-2 text-gray-900">Discover</h1>
      <p class="text-center text-gray-600 mb-8">Admin Dashboard</p>

      <button
        @click="handleGoogleSignIn"
        :disabled="loading"
        class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-4 rounded-lg mb-4 disabled:opacity-50 transition"
      >
        {{ loading ? 'Signing in...' : 'Sign in with Google' }}
      </button>

      <div v-if="error" class="bg-red-50 border border-red-200 text-red-800 px-4 py-3 rounded">
        {{ error }}
      </div>

      <p class="text-center text-sm text-gray-600 mt-6">
        Admin access only. Ensure your account has admin privileges in Firebase.
      </p>
    </div>
  </div>
</template>

<style scoped></style>
