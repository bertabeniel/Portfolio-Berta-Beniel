<script lang="ts" setup>
import Autoplay from "embla-carousel-autoplay";
import { Carousel, CarouselContent, CarouselItem } from "../../components/ui/carousel";

const images = [
  "/imagenes/carousel/82aba22a960903ef75b384780a91c4dc.jpg",
  "/imagenes/carousel/chicas.jpg",
  "/imagenes/carousel/descarga%20(2).jpg",
  "/imagenes/carousel/limones.jpg",
  "/imagenes/carousel/mar.jpg",
  "/imagenes/carousel/vinos.jpg",
];

const autoplayPlugin = Autoplay({
  delay: 6000,
  stopOnInteraction: false,
});
</script>

<template>
  <section class="home">
    <Carousel
      class="carousel"
      :opts="{
        align: 'start',
        loop: true,
        dragFree: true,
      }"
      :plugins="[autoplayPlugin]"
    >
      <CarouselContent class="-ml-3">
        <CarouselItem
          v-for="(image, index) in images"
          :key="index"
          class="pl-3 basis-[40%]"
        >
          <img :src="image" alt="Slide del portfolio" class="slide-image" draggable="false" />
        </CarouselItem>
      </CarouselContent>
    </Carousel>

    <h1 class="title">Portfolio creativo</h1>
  </section>
</template>

<style scoped>
.home {
  min-height: 100%;
  display: flex;
  flex-direction: column;
  padding: 1.5rem 0 1.25rem;
}

.carousel {
  margin-top: 1.6rem;
  width: min(1560px, 100%);
  padding-left: 2rem;
  padding-right: 2rem;
}

.slide-image {
  width: 100%;
  aspect-ratio: 16 / 9;
  object-fit: cover;
  border-radius: 16px;
  display: block;
  user-select: none;
  -webkit-user-drag: none;
}

.title {
  margin-top: auto;
  padding-left: 2rem;
  padding-bottom: 1.25rem;
  font-size: clamp(2.2rem, 5.3vw, 4rem);
  line-height: 1;
}

@media (max-width: 700px) {
  .carousel {
    padding-left: 1rem;
    padding-right: 1rem;
  }

  .title {
    padding-left: 1rem;
  }
}
</style>
