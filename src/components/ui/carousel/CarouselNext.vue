<script setup lang="ts">
import { ChevronRight } from "lucide-vue-next";
import { Button } from "@/components/ui/button";
import { useCarousel } from "./useCarousel";

const { api } = useCarousel();

const onClick = () => {
  api.value?.scrollNext();
};
</script>

<template>
  <Button
    variant="outline"
    size="icon"
    class="absolute -right-4 top-1/2 -translate-y-1/2 z-10"
    @click="onClick"
  >
    <ChevronRight />
    <span class="sr-only">Next slide</span>
  </Button>
</template>

