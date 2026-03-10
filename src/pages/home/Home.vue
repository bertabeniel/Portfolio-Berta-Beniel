<script lang="ts" setup>
const fotos = [
  "/imagenes/home/1.png",
  "/imagenes/home/2.png",
  "/imagenes/home/3.png",
  "/imagenes/home/4.png",
  "/imagenes/home/5.png",
  "/imagenes/home/6.png",
  "/imagenes/home/7.png",
  "/imagenes/home/8.png",
  "/imagenes/home/9.png",
  "/imagenes/home/10.png",
];

const getTilt = (index: number) => {
  const pattern = [-6, 4, 0, -3, 6, 1];
  return pattern[index % pattern.length];
};

const getShiftY = (index: number) => {
  const pattern = [6, 0, 10, 2, 8, 0];
  return pattern[index % pattern.length];
};
</script>

<template>
  <section class="home flex min-h-full flex-col items-start justify-between px-8 pt-6 pb-5 max-[700px]:px-4">
    <div class="gallery-wrap w-[calc(100%+4rem)] -ml-[calc(50vw-50%)] overflow-x-hidden overflow-y-visible py-4">
      <div class="gallery-track flex items-start pl-1">
        <img
          v-for="(foto, index) in fotos"
          :key="foto"
          :src="foto"
          :alt="`Imagen ${index + 1}`"
          class="photo relative h-auto w-[clamp(210px,22vw,350px)] aspect-[3/4] object-cover transition-transform duration-200 ease-out max-[700px]:w-[clamp(180px,42vw,260px)]"
          :style="{
            '--tilt': `${getTilt(index)}deg`,
            '--shift-y': `${getShiftY(index)}px`,
          }"
          draggable="false"
        />
      </div>
    </div>

    <h1 class="title leading-none text-[clamp(4rem,8vw,8.2rem)]">Portfolio creativo</h1>
  </section>
</template>

<style scoped>
.home {
  --gallery-shift: 1.6rem;
  --gallery-end-space: 1.2rem;
  min-height: 100%;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  align-items: flex-start;
  padding: 1.5rem 2rem 1.25rem;
}

.gallery-wrap {
  width: calc(100% + 4rem);
  margin-left: calc(50% - 50vw);
  overflow-x: hidden;
  overflow-y: visible;
  padding-top: 1rem;
  padding-bottom: 1rem;
}

.gallery-track {
  display: flex;
  align-items: flex-start;
  gap: 0;
  padding-left: 0.2rem;
  transform: translateX(calc(var(--gallery-shift) * -1));
}

.gallery-track::after {
  content: "";
  flex: 0 0 calc(var(--gallery-shift) + var(--gallery-end-space));
}

.photo {
  width: clamp(210px, 22vw, 350px);
  height: auto;
  aspect-ratio: 3 / 4;
  object-fit: cover;
  border-radius: 0;
  user-select: none;
  -webkit-user-drag: none;
  margin-left: -40px;
  transition: transform 0.22s ease, z-index 0.22s ease;
  transform-origin: center center;
  position: relative;
  transform: rotate(var(--tilt)) translateY(var(--shift-y)) scale(1);
}

.photo:first-child {
  margin-left: 0;
}

.photo:hover {
  transform: rotate(var(--tilt)) translateY(var(--shift-y)) scale(1.1);
  z-index: 3;
}

.title {
  font-size: clamp(4rem, 8vw, 8.2rem);
  line-height: 1;
}

@media (max-width: 700px) {
  .home {
    padding-left: 1rem;
    padding-right: 1rem;
  }

  .photo {
    width: clamp(180px, 42vw, 260px);
    margin-left: -26px;
  }
}
</style>
