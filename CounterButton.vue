<template>
  <div class="counter-container">
    <h2>Click Counter</h2>
    <p>Button has been clicked {{ count }} times</p>
    <button @click="incrementCount" class="counter-button">
      Click Me!
    </button>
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
    incrementCount() {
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
  margin-top: 10px;
}

.counter-button:hover {
  background-color: #359c6d;
}
</style>