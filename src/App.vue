<script setup lang="ts">
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
  <div class="layout">
    <header class="header">
      <nav class="nav">
        <div class="nav-left">
          <RouterLink to="/sobre-mi" class="nav-link" active-class="is-active">About me</RouterLink>
        </div>

        <div class="nav-center">
          <RouterLink to="/" class="nav-link" exact-active-class="is-active">Home</RouterLink>
        </div>

        <div class="nav-right">
          <RouterLink to="/proyectos" class="nav-link" active-class="is-active">Proyectos</RouterLink>
          <RouterLink to="/contactame" class="nav-link" active-class="is-active">Contáctame</RouterLink>
        </div>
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
  background: #FFF1DF;
  color: #43282e;
}

.header {
  width: 100%;
  padding: 2rem;
  background: #C793AA;
}

.footer {
  padding: 1rem 2rem;
  background: #C793AA;
}

.nav {
  display: grid;
  grid-template-columns: 1fr auto 1fr;
  align-items: center;
}

.nav-left {
  justify-self: start;
}

.nav-center {
  justify-self: center;
}

.nav-right {
  justify-self: end;
  display: flex;
  gap: 1rem;
}

.nav-link {
  text-decoration: none;
  color: inherit;
}

.is-active {
  font-weight: 700;
}

.main {
  flex: 1;
  display: flex;
  padding: 0;
}
</style>
