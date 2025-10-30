<template>
  <div>
    <h1>Componente de Datos</h1>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  created() {
    // Simulando la carga de datos en el gancho created
    this.fetchData();
  },
  methods: {
    async fetchData() {
      try {
        // Simulando una llamada API
        const response = await fetch('https://jsonplaceholder.typicode.com/users');
        const result = await response.json();
        this.data = result;
        this.loading = false;
      } catch (err) {
        this.error = err.message;
        this.loading = false;
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
</style>