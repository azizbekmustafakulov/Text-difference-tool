<script setup>
import { ref } from 'vue';

defineProps({
  msg: String,
});

const count = ref(0);
</script>

<template>
  <h1>{{ msg }}</h1>

  <div class="card">
    <button type="button" @click="count++">
      count is {{ count }}
    </button>
    <p>
      Edit
      <code>components/HelloWorld.vue</code> to test HMR
    </p>
  </div>

  <p>
    Check out
    <a href="https://vuejs.org/guide/quick-start.html#local" target="_blank">create-vue</a>, the official Vue + Vite starter
  </p>
  <p>
    Learn more about IDE Support for Vue in the
    <a
      href="https://vuejs.org/guide/scaling-up/tooling.html#ide-support"
      target="_blank"
    >Vue Docs Scaling up Guide</a>.
  </p>
  <p class="read-the-docs">
    Click on the Vite and Vue logos to learn more
  </p>
</template>

<style scoped>
.text-diff {
  padding: 2rem;
  max-width: 100%; /* remove hard limit */
  margin: auto;
  font-family: sans-serif;
  text-align: center;
}

.inputs {
  display: flex;
  flex-direction: row;
  gap: 1rem;
  margin-bottom: 1rem;
  width: 100%;
  justify-content: center;
}

textarea {
  width: 45vw; /* each box gets ~45% of viewport */
  height: 300px;
  padding: 1rem;
  font-family: monospace;
  font-size: 1rem;
  border: 1px solid #ccc;
  border-radius: 8px;
  resize: vertical;
}

button {
  padding: 0.6rem 1.2rem;
  font-size: 1rem;
  margin-top: 1rem;
  border: none;
  border-radius: 6px;
  background-color: #4f46e5;
  color: white;
  cursor: pointer;
}

button:hover {
  background-color: #4338ca;
}

.diff-output {
  margin-top: 2rem;
  border: 1px solid #ccc;
  padding: 1rem;
  background-color: #fdfdfd;
  border-radius: 8px;
  white-space: pre-wrap;
  word-break: break-word;
  font-family: monospace;
  font-size: 1rem;
  text-align: left;
  max-width: 90%;
  margin-left: auto;
  margin-right: auto;
}
</style>
