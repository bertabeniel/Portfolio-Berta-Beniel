<script setup lang="ts">
import type { ComponentPublicInstance } from "vue";
import { nextTick, onBeforeUnmount, onBeforeUpdate, onMounted, ref } from "vue";
import { RouterLink } from "vue-router";

const trabajos = [
  { id: 1, titulo: "ILUSTRACIÓN NARRATIVA", subtitulo: "Ilustración, lenguajes y técnicas", fecha: "Diciembre 2025", foto: "/imagenes/proyectos/ilustracion narrativa/mockupportada desde arriba.png" },
  { id: 2, titulo: "CAMPAÑA INTERGENERACIONAL", subtitulo: "Proyecto transversal", fecha: "Enero 2026", foto: "/imagenes/proyectos/campaña intergeneracional/Post campaña intergeneracional-01.png" },
  { id: 3, titulo: "CORTOMETRAJE ODS", subtitulo: "Medios audiovisuales", fecha: "Noviembre 2025", foto: "/imagenes/proyectos/corto/corto.jpeg" },
  { id: 4, titulo: "ENCARGOS PERSONALES", subtitulo: "Proyecto personal", fecha: "2022 - Hoy", foto: "/imagenes/proyectos/encargos/IMG_6783.png" },
  { id: 5, titulo: "KAOKA BRAND", subtitulo: "Fundamentos del diseño", fecha: "Abril 2025", foto: "/imagenes/proyectos/kaoka brand/mockup-Pacdora copia.png" },
  {
    id: 6,
    titulo: "ILUSTRACIÓN SECUENCIAL",
    subtitulo: "Ilustración, lenguajes y técnicas",
    fecha: "Noviembre 2025",
    foto: "/imagenes/proyectos/ilustración secuencial/Ilustración_sin_título.png",
    fotoVertical: true,
  },
];

const getPhotoTilt = (index: number) => {
  const pattern = [-4, 6, 0, -6, 4, 2];
  return pattern[index % pattern.length];
};

const getTitleLines = (title: string) => title.trim().split(/\s+/);

const titleRefs = ref<HTMLElement[]>([]);
const setTitleRef = (
  el: Element | ComponentPublicInstance | null,
  _refs: Record<string, unknown>,
) => {
  if (el instanceof HTMLElement) titleRefs.value.push(el);
};

const fitTitle = (el: HTMLElement) => {
  const maxSize = 18;
  const minSize = 11;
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
  <section class="proyectos mx-auto min-h-full w-full max-w-[1200px] bg-[#f4f1ec] px-8 pt-8 pb-10">
    <h2 class="title mb-8 text-[2.2rem] text-[#fcf4e3]">Proyectos</h2>

    <div class="grid grid-cols-[repeat(auto-fit,minmax(330px,1fr))] gap-y-8 gap-x-7">
      <RouterLink
        v-for="(trabajo, index) in trabajos"
        :key="trabajo.id"
        :to="`/proyectos/${trabajo.id}`"
        class="project-folder-link text-inherit no-underline"
      >
        <article class="project-folder relative min-h-[320px] origin-top scale-[0.84] pt-7 min-[640px]:min-h-[390px]">
          <div class="paper paper-back absolute left-7 h-[106px] w-[54%] bg-[#f5f1ea]"></div>
          <div class="paper paper-front absolute left-10 h-[106px] w-[54%] bg-[#f5f1ea]"></div>
          <div class="inner-paper absolute left-11 top-12 h-[32%] w-[70%] bg-[#fffdf9]">
            <span>{{ trabajo.subtitulo }}</span>
          </div>

          <img
            :src="trabajo.foto"
            :alt="`Imagen de ${trabajo.titulo}`"
            :class="[
              'project-photo absolute right-7 top-0 z-[1] w-[40%] aspect-[3/4] bg-[#f4f1ec] object-contain transition-transform duration-300',
              { 'project-photo-vertical': trabajo.fotoVertical },
            ]"
            :style="{
              '--photo-tilt': `${getPhotoTilt(index)}deg`,
              '--photo-rotation': trabajo.fotoVertical ? '90deg' : '0deg',
            }"
            draggable="false"
          />

          <div class="folder-body">
            <div class="folder-notch"></div>
            <div class="folder-sheet"></div>
            <div class="folder-label">
              <p :ref="setTitleRef" class="folder-title">
                <span
                  v-for="(line, i) in getTitleLines(trabajo.titulo)"
                  :key="`${trabajo.id}-${i}`"
                  class="title-line"
                >
                  {{ line }}
                </span>
              </p>
              <p class="folder-date">{{ trabajo.fecha }}</p>
              <span class="folder-date-line"></span>
            </div>
          </div>
        </article>
      </RouterLink>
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

.project-folder-link {
  text-decoration: none;
  color: inherit;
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
  object-fit: contain;
  background: #f4f1ec;
  z-index: 1;
  transform: rotate(calc(var(--photo-tilt) + var(--photo-rotation, 0deg)));
  transition: top 0.28s ease, transform 0.28s ease;
  user-select: none;
  -webkit-user-drag: none;
}

.project-photo-vertical {
  width: 35%;
  aspect-ratio: 3 / 4;
  object-fit: contain;
  background: #f4f1ec;
}

.project-folder:hover .project-photo {
  top: -62px;
  transform: rotate(calc(var(--photo-tilt) + var(--photo-rotation, 0deg)))
    scale(1.02);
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
  font-family: "NeueHaas55", sans-serif;
  font-size: 1.48rem;
  letter-spacing: 0.02em;
  color: #fcf4e3;
  line-height: 1.15;
  white-space: normal;
  overflow-wrap: normal;
  word-break: normal;
  max-width: 100%;
  margin: 0 auto;
}

.title-line {
  display: block;
}

.folder-date {
  margin-top: 0.75rem;
  font-size: 0.78rem;
  font-family: "Bethany", sans-serif;
  color: rgb(252 244 227 / 85%);
}

.folder-date-line {
  display: block;
  width: 78%;
  margin: 0.35rem auto 0;
  border-top: 1px solid rgb(252 244 227 / 55%);
}

@media (min-width: 640px) {
  .project-folder {
    min-height: 390px;
  }
}
</style>
