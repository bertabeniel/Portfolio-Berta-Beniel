<script setup lang="ts">
import type { ComponentPublicInstance } from "vue";
import { nextTick, onBeforeUnmount, onBeforeUpdate, onMounted, ref } from "vue";

const trabajos = [
  { id: 1, titulo: "Ilustracion narrativa", foto: "/imagenes/home/1.png" },
  { id: 2, titulo: "Campana intergeneracional", foto: "/imagenes/home/2.png" },
  { id: 3, titulo: "Cortometraje ODS", foto: "/imagenes/home/3.png" },
  { id: 4, titulo: "Encargos", foto: "/imagenes/home/4.png" },
  { id: 5, titulo: "Kaoka brand", foto: "/imagenes/home/5.png" },
  { id: 6, titulo: "Ilustracion secuencial", foto: "/imagenes/home/6.png" },
];

const getPhotoTilt = (index: number) => {
  const pattern = [-4, 6, 0, -6, 4, 2];
  return pattern[index % pattern.length];
};

const titleRefs = ref<HTMLElement[]>([]);
const setTitleRef = (
  el: Element | ComponentPublicInstance | null,
  _refs: Record<string, unknown>,
) => {
  if (el instanceof HTMLElement) titleRefs.value.push(el);
};

const fitTitle = (el: HTMLElement) => {
  const maxSize = 14;
  const minSize = 8;
  let size = maxSize;
  el.style.fontSize = `${size}px`;

  while (size > minSize && el.scrollWidth > el.clientWidth) {
    size -= 0.5;
    el.style.fontSize = `${size}px`;
  }
};

const fitAllTitles = async () => {
  await nextTick();
  titleRefs.value.forEach(fitTitle);
};

const onResize = () => {
  fitAllTitles();
};

onBeforeUpdate(() => {
  titleRefs.value = [];
});

onMounted(() => {
  fitAllTitles();
  window.addEventListener("resize", onResize);
});

onBeforeUnmount(() => {
  window.removeEventListener("resize", onResize);
});
</script>

<template>
  <section class="proyectos">
    <h2 class="title">Proyectos</h2>

    <div class="grid">
      <article v-for="(trabajo, index) in trabajos" :key="trabajo.id" class="project-folder">
        <div class="paper paper-back"></div>
        <div class="paper paper-front"></div>
        <div class="inner-paper">
          <span>Proyecto personal</span>
        </div>

        <img
          :src="trabajo.foto"
          :alt="`Imagen de ${trabajo.titulo}`"
          class="project-photo"
          :style="{ '--photo-tilt': `${getPhotoTilt(index)}deg` }"
          draggable="false"
        />

        <div class="folder-body">
          <div class="folder-notch"></div>
          <div class="folder-sheet"></div>
          <div class="folder-label">
            <p :ref="setTitleRef" class="folder-title">{{ trabajo.titulo }}</p>
            <p class="folder-date">Mayo 2025</p>
          </div>
        </div>
      </article>
    </div>
  </section>
</template>

<style scoped>
.proyectos {
  width: min(1200px, 100%);
  margin: 0 auto;
  padding: 2rem 2rem 2.5rem;
  background: #f4f1ec;
  min-height: 100%;
}

.title {
  font-size: 2.2rem;
  margin-bottom: 2rem;
  color: #fcf4e3;
}

.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(330px, 1fr));
  gap: 2.1rem 1.8rem;
}

.project-folder {
  position: relative;
  min-height: 320px;
  padding-top: 1.8rem;
  transform: scale(0.84);
  transform-origin: top center;
}

.paper {
  position: absolute;
  left: 1.8rem;
  width: 54%;
  height: 106px;
  background: #f5f1ea;
  z-index: 0;
}

.paper-back {
  top: 0.4rem;
}

.paper-front {
  top: 1.2rem;
  left: 2.4rem;
}

.project-photo {
  position: absolute;
  top: 0;
  right: 1.8rem;
  width: 40%;
  aspect-ratio: 3 / 4;
  object-fit: cover;
  z-index: 1;
  transform: rotate(var(--photo-tilt));
  transition: top 0.28s ease, transform 0.28s ease;
  user-select: none;
  -webkit-user-drag: none;
}

.project-folder:hover .project-photo {
  top: -62px;
  transform: rotate(var(--photo-tilt)) scale(1.02);
}

.folder-body {
  position: absolute;
  inset: 5.2rem 2rem 1.6rem;
  background: #4f1f32;
  z-index: 2;
  overflow: visible;
}

.folder-notch {
  position: absolute;
  top: -1px;
  left: 48%;
  width: 58px;
  height: 26px;
  border-bottom-left-radius: 999px;
  border-bottom-right-radius: 999px;
  background: #f4f1ec;
  transform: translateX(-50%);
  z-index: 4;
}

.folder-sheet {
  position: absolute;
  inset: 14% -12% -18%;
  background: rgb(232 158 186 / 40%);
  box-shadow: 0 0 0 1px rgb(232 158 186 / 30%);
  z-index: 3;
}

.inner-paper {
  position: absolute;
  top: 2.9rem;
  left: 2.7rem;
  width: 70%;
  height: 32%;
  background: #fffdf9;
  z-index: 0;
}

.inner-paper span {
  position: absolute;
  top: 8px;
  left: 10px;
  font-size: 0.62rem;
  color: rgb(51 19 26 / 80%);
}

.folder-label {
  position: absolute;
  top: 66%;
  left: 50%;
  transform: translate(-50%, -50%);
  text-align: center;
  z-index: 5;
  width: 84%;
}

.folder-title {
  font-family: "NeueHaas65", sans-serif;
  font-size: 0.88rem;
  text-transform: uppercase;
  letter-spacing: 0.02em;
  color: #fcf4e3;
  line-height: 1.15;
  white-space: normal;
  overflow-wrap: normal;
  word-break: normal;
  max-width: 100%;
  margin: 0 auto;
}

.folder-date {
  margin-top: 0.4rem;
  font-size: 0.78rem;
  font-family: "Bethany", sans-serif;
  color: rgb(252 244 227 / 85%);
}

@media (min-width: 640px) {
  .project-folder {
    min-height: 390px;
  }
}
</style>
