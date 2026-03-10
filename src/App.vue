<script setup lang="ts">
import { Instagram, Mail, Music2 } from 'lucide-vue-next';
import { RouterLink, RouterView } from 'vue-router';
</script>

<template>
  <div class="min-h-screen flex flex-col bg-[#F4F1EC] text-[#33131A]">
    <header class="w-full p-4 bg-[#E89EBA] text-[#290F15]">
      <nav class="grid grid-cols-[1fr_auto_1fr] items-center">
        <div class="justify-self-start">
          <RouterLink
            to="/sobre-mi"
            class="inline-flex items-center justify-center rounded-[14px] px-[0.8rem] py-[0.35rem] text-inherit no-underline transition-colors duration-200 hover:bg-[#4f1f32]/40"
            active-class="is-active"
          >
            Sobre mí
          </RouterLink>
        </div>

        <div class="justify-self-center">
          <RouterLink
            to="/"
            class="inline-flex items-center justify-center rounded-[14px] px-[0.8rem] py-[0.35rem] text-inherit no-underline transition-colors duration-200 hover:bg-[#4f1f32]/40"
            exact-active-class="is-active"
          >
            Home
          </RouterLink>
        </div>

        <div class="justify-self-end flex gap-4">
          <RouterLink
            to="/proyectos"
            class="inline-flex items-center justify-center rounded-[14px] px-[0.8rem] py-[0.35rem] text-inherit no-underline transition-colors duration-200 hover:bg-[#4f1f32]/40"
            active-class="is-active"
          >
            Proyectos
          </RouterLink>
          <RouterLink
            to="/contactame"
            class="inline-flex items-center justify-center rounded-[14px] px-[0.8rem] py-[0.35rem] text-inherit no-underline transition-colors duration-200 hover:bg-[#4f1f32]/40"
            active-class="is-active"
          >
            Contáctame
          </RouterLink>
        </div>
      </nav>
    </header>

    <main class="flex flex-1 p-0">
      <RouterView />
    </main>

    <footer class="flex items-center justify-between gap-4 bg-[#E89EBA] px-8 py-4 text-[#290F15] flex-wrap">
      <div class="flex items-center gap-4 flex-wrap">
        <a
          href="https://instagram.com/bertadibuixa"
          target="_blank"
          rel="noopener noreferrer"
          class="inline-flex items-center gap-1.5 text-inherit no-underline text-[0.95rem] transition-opacity duration-200 hover:opacity-75"
        >
          <Instagram :size="18" />
          <span>@bertadibuixa</span>
        </a>
        <a
          href="https://www.tiktok.com/@bertabenieel_"
          target="_blank"
          rel="noopener noreferrer"
          class="inline-flex items-center gap-1.5 text-inherit no-underline text-[0.95rem] transition-opacity duration-200 hover:opacity-75"
        >
          <Music2 :size="18" />
          <span>@bertabenieel_</span>
        </a>
        <a
          href="mailto:bertabeniel@gmail.com"
          class="inline-flex items-center gap-1.5 text-inherit no-underline text-[0.95rem] transition-opacity duration-200 hover:opacity-75"
        >
          <Mail :size="18" />
          <span>bertabeniel@gmail.com</span>
        </a>
      </div>
      <span>Portfolio creativo - 2026</span>
    </footer>
  </div>
</template>

<style scoped>
.is-active {
  font-family: "NeueHaas65", sans-serif;
  font-weight: 600;
  background: #4F1F32;
  color: #FCF4E3;
}
</style>
