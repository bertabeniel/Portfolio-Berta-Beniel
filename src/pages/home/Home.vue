<script lang="ts" setup>
</script>

<template>
  <section class="hero">
    <h1 class="title">Portfolio creativo</h1>
  </section>
</template>

<style scoped>
@font-face {
  font-family: "AlteHaasGroteskBold";
  src: url("/fonts/AlteHaasGroteskBold.ttf") format("truetype");
  font-weight: 700;
  font-style: normal;
}

.hero {
  min-height: 70vh;
  display: flex;
  align-items: flex-end;
  justify-content: flex-start;
}

.title {
  font-family: "AlteHaasGroteskBold", sans-serif;
  font-size: clamp(3rem, 8vw, 6rem);
  line-height: 1;
}
</style>