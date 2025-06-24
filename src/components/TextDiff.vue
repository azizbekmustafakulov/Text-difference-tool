<script setup>
import { ref } from 'vue';
import { diffWords } from 'diff';

const textA = ref('');
const textB = ref('');
const diffResult = ref('');

function computeDiff() {
  const diff = diffWords(textA.value, textB.value);
  diffResult.value = diff
    .map((part) => {
      const color = part.added
        ? 'green'
        : part.removed
          ? 'red'
          : 'black';
      return `<span style="color: ${color}">${part.value}</span>`;
    })
    .join('');
}
</script>

<template>
  <div class="text-diff">
    <h1>Text Diff Tool</h1>
    <div class="inputs">
      <textarea v-model="textA" placeholder="Original Text" />
      <textarea v-model="textB" placeholder="Modified Text" />
    </div>
    <button @click="computeDiff">
      Compare
    </button>
    <div class="diff-output" v-html="diffResult" />
  </div>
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
