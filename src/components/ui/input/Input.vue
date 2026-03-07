<script setup lang="ts">
import { useAttrs } from "vue";
import type { HTMLAttributes, InputHTMLAttributes } from "vue";
import { cn } from "@/lib/utils";

interface Props {
  modelValue?: string | number;
  class?: HTMLAttributes["class"];
}

const props = defineProps<Props>();
const attrs = useAttrs() as InputHTMLAttributes;
const emit = defineEmits<{
  (e: "update:modelValue", value: string): void;
}>();

const onInput = (event: Event) => {
  emit("update:modelValue", (event.target as HTMLInputElement).value);
};
</script>

<template>
  <input
    v-bind="attrs"
    :value="props.modelValue ?? ''"
    data-slot="input"
    :class="
      cn(
        'flex h-10 w-full rounded-md border border-input bg-transparent px-3 py-2 text-sm shadow-xs transition-colors outline-none file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] disabled:cursor-not-allowed disabled:opacity-50',
        props.class,
      )
    "
    @input="onInput"
  />
</template>

