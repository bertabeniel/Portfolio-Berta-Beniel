import type emblaCarouselVue from "embla-carousel-vue";
import type { InjectionKey, Ref } from "vue";
import { inject } from "vue";

export type CarouselApi = ReturnType<typeof emblaCarouselVue>[1]["value"];

export interface CarouselContext {
  carouselRef: ReturnType<typeof emblaCarouselVue>[0];
  api: Ref<CarouselApi>;
}

export const carouselKey = Symbol("carousel") as InjectionKey<CarouselContext>;

export function useCarousel() {
  const context = inject(carouselKey);
  if (!context) {
    throw new Error("useCarousel must be used within <Carousel />");
  }
  return context;
}

