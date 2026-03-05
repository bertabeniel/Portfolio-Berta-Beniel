<script setup lang="ts">
import { onBeforeUnmount, ref, watch } from "vue";
import { ChevronLeft } from "lucide-vue-next";
import { Button } from "@/components/ui/button";
import { useCarousel } from "./useCarousel";

const { api } = useCarousel();
const canScrollPrev = ref(false);

const updateScrollState = () => {
  canScrollPrev.value = api.value?.canScrollPrev() ?? false;
};

watch(
  api,
  (emblaApi, previousApi) => {
    previousApi?.off("select", updateScrollState);
    previousApi?.off("reInit", updateScrollState);

    if (!emblaApi) {
      canScrollPrev.value = false;
      return;
    }

    updateScrollState();
    emblaApi.on("select", updateScrollState);
    emblaApi.on("reInit", updateScrollState);
  },
  { immediate: true },
);

onBeforeUnmount(() => {
  api.value?.off("select", updateScrollState);
  api.value?.off("reInit", updateScrollState);
});

const onClick = () => {
  api.value?.scrollPrev();
};
</script>

<template>
  <Button
    v-if="canScrollPrev"
    variant="outline"
    size="icon"
    class="absolute -left-4 top-1/2 z-10 -translate-y-1/2 text-[#4f1f32] hover:border-[#4f1f32] hover:bg-[#4f1f32] hover:text-[#fcf4e3]"
    @click="onClick"
  >
    <ChevronLeft />
    <span class="sr-only">Previous slide</span>
  </Button>
</template>

