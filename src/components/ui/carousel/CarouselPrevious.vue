<script setup lang="ts">
import { ChevronLeft } from "lucide-vue-next";
import { Button } from "@/components/ui/button";
import { useCarousel } from "./useCarousel";

const { api } = useCarousel();

const onClick = () => {
  api.value?.scrollPrev();
};
</script>

<template>
  <Button
    variant="outline"
    size="icon"
    class="absolute -left-4 top-1/2 -translate-y-1/2 z-10"
    @click="onClick"
  >
    <ChevronLeft />
    <span class="sr-only">Previous slide</span>
  </Button>
</template>

