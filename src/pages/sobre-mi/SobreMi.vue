<script setup lang="ts">
</script>

<template>
  <section class="sobre-mi">
    <div class="photo-placeholder">Foto</div>

    <div class="info">
      <h2 class="title">Sobre mi</h2>
      <p>
        Soy una persona creativa con interes en diseno web, identidad visual y
        experiencias interactivas.
      </p>
      <p>
        Estoy desarrollando proyectos personales para mejorar mis habilidades en Vue,
        maquetacion responsive y diseno centrado en usuario.
      </p>
      <p>
        Me gusta combinar estetica y funcionalidad para crear paginas claras, utiles
        y con personalidad.
      </p>
    </div>
  </section>
</template>

<style scoped>
.sobre-mi {
  width: min(1200px, 100%);
  margin: 0 auto;
  padding: 2rem;
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.8rem;
}

.photo-placeholder {
  min-height: 420px;
  border: 2px dashed #b17f95;
  border-radius: 18px;
  background: #f0dae4;
  display: grid;
  place-items: center;
  font-size: 1.1rem;
  font-weight: 600;
  color: #43282e;
}

.info {
  display: grid;
  gap: 1rem;
  align-content: start;
}

.title {
  font-size: 2rem;
  font-weight: 700;
}

@media (min-width: 900px) {
  .sobre-mi {
    grid-template-columns: 1.15fr 1fr;
    gap: 2.2rem;
  }
}
</style>
