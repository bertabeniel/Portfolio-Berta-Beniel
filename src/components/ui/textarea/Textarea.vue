<script setup lang="ts">
import { useAttrs } from "vue";
import type { HTMLAttributes, TextareaHTMLAttributes } from "vue";
import { cn } from "@/lib/utils";

interface Props {
  modelValue?: string;
  class?: HTMLAttributes["class"];
}

const props = defineProps<Props>();
const attrs = useAttrs() as TextareaHTMLAttributes;
const emit = defineEmits<{
  (e: "update:modelValue", value: string): void;
}>();

const onInput = (event: Event) => {
  emit("update:modelValue", (event.target as HTMLTextAreaElement).value);
};
</script>

<template>
  <textarea
    v-bind="attrs"
    :value="props.modelValue ?? ''"
    data-slot="textarea"
    :class="
      cn(
        'flex min-h-[120px] w-full rounded-md border border-input bg-transparent px-3 py-2 text-sm shadow-xs transition-colors outline-none placeholder:text-muted-foreground focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] disabled:cursor-not-allowed disabled:opacity-50',
        props.class,
      )
    "
    @input="onInput"
  />
</template>

