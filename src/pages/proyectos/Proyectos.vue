<script setup lang="ts">
const trabajos = [1, 2, 3, 4, 5, 6];
</script>

<template>
  <section class="proyectos">
    <h2 class="title">Proyectos</h2>

    <div class="grid">
      <article v-for="trabajo in trabajos" :key="trabajo" class="card">
        <div class="image-placeholder">Foto</div>
        <p class="card-title">Trabajo {{ trabajo }}</p>
      </article>
    </div>
  </section>
</template>

<style scoped>
.proyectos {
  width: min(1200px, 100%);
  margin: 0 auto;
  padding: 2rem;
}

.title {
  font-size: 2rem;
  font-weight: 700;
  margin-bottom: 1.5rem;
}

.grid {
  display: grid;
  grid-template-columns: repeat(1, minmax(0, 1fr));
  gap: 1rem;
}

.card {
  border: 1px solid #d4d4d8;
  border-radius: 16px;
  overflow: hidden;
  background: #fff9dc;
}

.image-placeholder {
  height: 230px;
  background: #f0dae4;
  display: grid;
  place-items: center;
  color: #43282e;
  font-weight: 600;
}

.card-title {
  padding: 0.9rem 1rem;
  font-weight: 600;
}

@media (min-width: 640px) {
  .grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (min-width: 900px) {
  .grid {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
}
</style>
