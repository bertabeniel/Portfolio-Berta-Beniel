<script setup lang="ts">
import type { HTMLAttributes } from "vue";
import type { ComponentPublicInstance } from "vue";
import { cn } from "@/lib/utils";
import { useCarousel } from "./useCarousel";

interface Props {
  class?: HTMLAttributes["class"];
}

const props = defineProps<Props>();
const { carouselRef } = useCarousel();

const setCarouselRef = (
  el: Element | ComponentPublicInstance | null,
  _refs: Record<string, unknown>,
) => {
  carouselRef.value = (el as HTMLElement) ?? undefined;
};
</script>

<template>
  <div :ref="setCarouselRef" class="overflow-hidden" data-slot="carousel-content">
    <div :class="cn('flex', props.class)">
      <slot />
    </div>
  </div>
</template>
