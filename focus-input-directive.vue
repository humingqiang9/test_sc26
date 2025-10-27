<template>
  <div>
    <h1>Vue Focus Input Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // Directive definition
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style>
input {
  padding: 10px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
</style>