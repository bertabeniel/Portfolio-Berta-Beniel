<script setup lang="ts">
import { Instagram, Mail, Music2 } from 'lucide-vue-next';
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
  <div class="layout">
    <header class="header">
      <nav class="nav">
        <div class="nav-left">
          <RouterLink to="/sobre-mi" class="nav-link" active-class="is-active">Sobre mí</RouterLink>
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

    <footer class="footer">
      <div class="footer-social">
        <a href="https://instagram.com/bertadibuixa" target="_blank" rel="noopener noreferrer" class="social-link">
          <Instagram :size="18" />
          <span>@bertadibuixa</span>
        </a>
        <a href="https://www.tiktok.com/@bertabenieel_" target="_blank" rel="noopener noreferrer" class="social-link">
          <Music2 :size="18" />
          <span>@bertabenieel_</span>
        </a>
        <a href="mailto:bertabeniel@gmail.com" class="social-link">
          <Mail :size="18" />
          <span>bertabeniel@gmail.com</span>
        </a>
      </div>
      <span>Portfolio creativo - 2026</span>
    </footer>
  </div>
</template>

<style scoped>
.layout {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: #F4F1EC;
  color: #33131A;
}

.header {
  width: 100%;
  padding: 1rem;
  background: #E89EBA;
  color: #290F15;
}

.footer {
  padding: 1rem 2rem;
  background: #E89EBA;
  color: #290F15;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 1rem;
  flex-wrap: wrap;
}

.footer-social {
  display: flex;
  align-items: center;
  gap: 1rem;
  flex-wrap: wrap;
}

.social-link {
  display: inline-flex;
  align-items: center;
  gap: 0.4rem;
  color: inherit;
  text-decoration: none;
  font-size: 0.95rem;
  transition: opacity 0.18s ease;
}

.social-link:hover {
  opacity: 0.75;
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
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 0.35rem 0.8rem;
  border-radius: 14px;
  text-decoration: none;
  color: inherit;
  transition: background-color 0.18s ease, color 0.18s ease;
}

.nav-link:not(.is-active):hover {
  background: rgb(79 31 50 / 40%);
}

.is-active {
  font-family: "NeueHaas65", sans-serif;
  font-weight: 600;
  background: #4F1F32;
  color: #FCF4E3;
}

.main {
  flex: 1;
  display: flex;
  padding: 0;
}
</style>
