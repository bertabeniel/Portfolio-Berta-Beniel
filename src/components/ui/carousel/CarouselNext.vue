<script setup lang="ts">
import { onBeforeUnmount, ref, watch } from "vue";
import { ChevronRight } from "lucide-vue-next";
import { Button } from "@/components/ui/button";
import { useCarousel } from "./useCarousel";

const { api } = useCarousel();
const canScrollNext = ref(false);

const updateScrollState = () => {
  canScrollNext.value = api.value?.canScrollNext() ?? false;
};

watch(
  api,
  (emblaApi, previousApi) => {
    previousApi?.off("select", updateScrollState);
    previousApi?.off("reInit", updateScrollState);

    if (!emblaApi) {
      canScrollNext.value = false;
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
  api.value?.scrollNext();
};
</script>

<template>
  <Button
    v-if="canScrollNext"
    variant="outline"
    size="icon"
    class="absolute -right-4 top-1/2 z-10 -translate-y-1/2 text-[#4f1f32] hover:border-[#4f1f32] hover:bg-[#4f1f32] hover:text-[#fcf4e3]"
    @click="onClick"
  >
    <ChevronRight />
    <span class="sr-only">Next slide</span>
  </Button>
</template>

