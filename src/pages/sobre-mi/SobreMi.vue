<script setup lang="ts">
import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion"

const aboutSections = [
  {
    id: "quien-soy",
    title: "¿Quién soy?",
    paragraphs: [
      "Soy estudiante de segundo año del grado en Diseño y Tecnologías Creativas en la Universitat Politècnica de València. Desde pequeña he sentido curiosidad por las formas de expresar ideas a través de lo visual, lo que me ha llevado a explorar distintas disciplinas dentro del diseño.",
      "Me considero una persona soñadora, curiosa y atrevida, siempre dispuesta a probar cosas nuevas y salir de mi zona de confort para aprender. Crecí en una familia muy grande y soy la mayor de tres hermanos, algo que me ha enseñado a ser responsable, creativa y a buscar siempre nuevas maneras de comunicar y compartir ideas.",
      "Actualmente estoy construyendo mi camino dentro del mundo del diseño, experimentando con diferentes herramientas y lenguajes visuales para encontrar mi propia voz creativa.",
    ],
  },
  {
    id: "intereses",
    title: "Intereses",
    paragraphs: [
      "Dentro del diseño, siento una especial atracción por el diseño gráfico y la ilustración, ya que me fascina la capacidad que tienen las imágenes para contar historias y transmitir emociones.",
      "También me interesa el mundo de la animación, especialmente cómo el movimiento puede dar vida a personajes, ideas y conceptos visuales. Me gusta explorar diferentes estilos y procesos creativos, desde la conceptualización hasta el desarrollo visual de una pieza.",
      "Siempre estoy buscando inspiración en libros, ilustraciones, proyectos creativos y en todo aquello que pueda aportar nuevas perspectivas a mi forma de crear.",
    ],
  },
  {
    id: "habilidades",
    title: "Habilidades",
    paragraphs: [
      "Trabajo principalmente con herramientas de diseño como Photoshop, Illustrator e InDesign, que utilizo para desarrollar proyectos gráficos, composiciones visuales e ilustraciones.",
      "También tengo algunos conocimientos de Blender y Premiere, y actualmente estoy empezando a explorar After Effects para introducirme en el ámbito de la animación y el motion design.",
      "Además del trabajo digital, disfruto mucho de las técnicas manuales, especialmente el dibujo con grafito y la acuarela, ya que me permiten experimentar con texturas, formas y procesos más orgánicos dentro de mi práctica creativa.",
    ],
  },
  {
    id: "objetivos",
    title: "Objetivos",
    paragraphs: [
      "Mi objetivo personal y profesional es poder dedicarme al mundo del diseño y la ilustración, desarrollando proyectos que me permitan seguir aprendiendo, experimentando y creciendo creativamente.",
      "Uno de mis sueños sería ilustrar un libro infantil, ya que me encanta la idea de crear imágenes que acompañen historias y que puedan despertar la imaginación de los lectores más pequeños.",
      "A largo plazo, me gustaría seguir explorando diferentes áreas del diseño y encontrar proyectos que me permitan combinar ilustración, narrativa visual y creatividad.",
    ],
  },
]
</script>

<template>
  <section class="w-full m-0 p-0 grid grid-cols-1 gap-0 lg:min-h-screen lg:grid-cols-2">
    <div class="min-h-[50vh] w-full lg:min-h-screen">
      <img
        src="/imagenes/about me/about me.png"
        alt="Foto de Berta Beniel"
        class="block w-full h-full object-contain"
      />
    </div>

    <div class="grid gap-4 content-start py-8 lg:py-9">
      <h2 class="px-[1.1rem] text-[2.25rem] font-bold">Sobre mí</h2>
      <Accordion type="single" collapsible class="w-full">
        <AccordionItem
          v-for="section in aboutSections"
          :key="section.id"
          :value="section.id"
          class="accordion-item"
        >
          <AccordionTrigger class="accordion-trigger">
            {{ section.title }}
          </AccordionTrigger>
          <AccordionContent class="accordion-content">
            <p
              v-for="(paragraph, paragraphIndex) in section.paragraphs"
              :key="`${section.id}-${paragraphIndex}`"
              class="accordion-paragraph"
            >
              {{ paragraph }}
            </p>
          </AccordionContent>
        </AccordionItem>
      </Accordion>
    </div>
  </section>
</template>

<style scoped>
.accordion-item {
  border-bottom-color: rgb(79 31 50 / 35%);
}

:deep(.accordion-trigger) {
  font-size: 1.38rem !important;
  font-weight: 400 !important;
  padding: 1rem 1.1rem !important;
  border-radius: 0 !important;
  text-decoration: none !important;
}

:deep(.accordion-trigger:hover) {
  background: #4f1f32 !important;
  color: #fcf4e3 !important;
  text-decoration: none !important;
}

:deep(.accordion-content) {
  padding: 0.7rem 1.1rem 1.25rem !important;
  line-height: 1.6;
}

.accordion-paragraph + .accordion-paragraph {
  margin-top: 0.9rem;
}
</style>
