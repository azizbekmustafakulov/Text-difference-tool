<script setup>
import { ref } from 'vue';
import { diffChars } from 'diff';

const textA = ref('');
const textB = ref('');
const leftDiff = ref('');
const rightDiff = ref('');

function computeDiff() {
  const diff = diffChars(textA.value, textB.value);
  let leftHtml = '';
  let rightHtml = '';

  for (const part of diff) {
    if (part.added) {
      rightHtml += `<span style="background-color: #acf2bd; color: #24292f; font-weight: bold; padding: 2px 4px; border-radius: 3px; font-family: monospace;">${part.value}</span>`;
    } 
    else if (part.removed) {
      leftHtml += `<span style="background-color: #fdd; color: #24292f; font-weight: bold; padding: 2px 4px; border-radius: 3px; font-family: monospace;">${part.value}</span>`;
    } 
    else {
      leftHtml += `<span>${part.value}</span>`;
      rightHtml += `<span>${part.value}</span>`;
    }

  }

  leftDiff.value = leftHtml;
  rightDiff.value = rightHtml;
}
</script>

<template>
  <div class="text-diff">
    <h1>Text Diff Tool</h1>

    <!-- Top Inputs -->
    <div class="inputs">
      <textarea v-model="textA" placeholder="Original Text" />
      <textarea v-model="textB" placeholder="Modified Text" />
    </div>

    <!-- Compare Button -->
    <button @click="computeDiff">
      Compare
    </button>

    <!-- Diff Output -->
    <div class="diff-results">
      <div class="diff-box" v-html="leftDiff" />
      <div class="diff-box" v-html="rightDiff" />
    </div>
  </div>
</template>

<style scoped>
.text-diff {
  padding: 2rem;
  max-width: 1200px; /* previously 1000px */
  margin: auto;
  font-family: sans-serif;
  text-align: center;
}

.inputs {
  display: flex;
  justify-content: center;
  gap: 2rem;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

textarea {
  flex: 1;
  width: 25vw; /* fixed width relative to viewport */
  min-width: 400px;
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
}
.diff-results {
  display: flex;
  gap: 1rem;
  margin-top: 2rem;
}

.diff-box {
  flex: 1;
  min-height: 200px;
  border: 1px solid #ccc;
  padding: 1rem;
  border-radius: 8px;
  background-color: #f9fafb;
  white-space: pre-wrap;
  word-break: break-word;
  font-family: monospace;
  text-align: left;
}
</style>
