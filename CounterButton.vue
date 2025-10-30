<template>
  <div class="counter-container">
    <h2>Click Counter</h2>
    <button @click="incrementCounter" class="counter-button">
      Click me! Count: {{ count }}
    </button>
    <p v-if="count > 0" class="counter-message">
      You've clicked the button {{ count }} time(s)!
    </p>
  </div>
</template>

<script>
export default {
  name: 'CounterButton',
  data() {
    return {
      count: 0
    }
  },
  methods: {
    incrementCounter() {
      this.count++
    }
  }
}
</script>

<style scoped>
.counter-container {
  text-align: center;
  padding: 20px;
}

.counter-button {
  background-color: #42b983;
  color: white;
  border: none;
  padding: 10px 20px;
  font-size: 16px;
  border-radius: 4px;
  cursor: pointer;
  margin: 10px;
}

.counter-button:hover {
  background-color: #359c6d;
}

.counter-message {
  margin-top: 15px;
  color: #666;
}
</style>