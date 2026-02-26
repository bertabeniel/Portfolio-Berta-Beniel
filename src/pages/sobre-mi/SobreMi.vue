<script setup lang="ts">
</script>

<template>
  <section class="sobre-mi">
    <div class="photo-placeholder">Foto</div>

    <div class="info">
      <h2 class="title">Sobre mi</h2>
      <p>
        Soy una persona creativa con interés en diseño web, identidad visual y
        experiencias interactivas.
      </p>
      <p>
        Actualmente estoy desarrollando proyectos personales para mejorar mis
        habilidades en Vue, maquetación responsive y diseño centrado en usuario.
      </p>
      <p>
        Me gusta combinar estética y funcionalidad para crear páginas claras,
        útiles y con personalidad.
      </p>
    </div>
  </section>
</template>

<style scoped>
.sobre-mi {
  max-width: 1100px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: 1fr;
  gap: 1.5rem;
}

.photo-placeholder {
  min-height: 420px;
  border: 2px dashed #a1a1aa;
  border-radius: 14px;
  background: #f4f4f5;
  display: grid;
  place-items: center;
  font-size: 1.1rem;
  font-weight: 600;
  color: #52525b;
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
    gap: 2rem;
  }
}
</style>
