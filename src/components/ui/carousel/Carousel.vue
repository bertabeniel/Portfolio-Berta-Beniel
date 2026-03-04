<script setup lang="ts">
import emblaCarouselVue from "embla-carousel-vue";
import type { EmblaOptionsType, EmblaPluginType } from "embla-carousel";
import type { HTMLAttributes } from "vue";
import { provide } from "vue";
import { cn } from "@/lib/utils";
import { carouselKey } from "./useCarousel";

interface Props {
  opts?: EmblaOptionsType;
  plugins?: EmblaPluginType[];
  class?: HTMLAttributes["class"];
}

const props = withDefaults(defineProps<Props>(), {
  opts: () => ({ align: "start" }),
  plugins: () => [],
});

const [carouselRef, api] = emblaCarouselVue(props.opts, props.plugins);
provide(carouselKey, { carouselRef, api });
</script>

<template>
  <div
    role="region"
    aria-roledescription="carousel"
    data-slot="carousel"
    :class="cn('relative', props.class)"
  >
    <slot />
  </div>
</template>

