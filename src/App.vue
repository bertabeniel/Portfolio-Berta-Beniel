<script setup lang="ts">
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
  <div class="layout">
    <header class="header">
      <nav class="nav">
        <RouterLink to="/" class="nav-link">Home</RouterLink>
        <RouterLink to="/proyectos" class="nav-link">Proyectos</RouterLink>
        <RouterLink to="/sobre-mi" class="nav-link">Sobre mi</RouterLink>
        <RouterLink to="/contactame" class="nav-link">Contactame</RouterLink>
      </nav>
    </header>

    <main class="main">
      <RouterView />
    </main>

    <footer class="footer">Portfolio creativo - 2026</footer>
  </div>
</template>

<style scoped>
.layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header,
.footer {
  padding: 1rem;
}

.nav {
  display: flex;
  gap: 1rem;
}

.nav-link {
  text-decoration: none;
  color: inherit;
}

.main {
  flex: 1;
  padding: 1rem;
}
</style>
