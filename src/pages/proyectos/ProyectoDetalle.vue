<script setup lang="ts">
import { computed } from "vue";
import { useRoute } from "vue-router";
import {
  Carousel,
  CarouselContent,
  CarouselItem,
  CarouselNext,
  CarouselPrevious,
} from "@/components/ui/carousel";

const route = useRoute();

const toPublicUrl = (path: string) => encodeURI(path);

const proyectos = [
  {
    id: "1",
    titulo: "Ilustracion narrativa",
    texto: [
      "Este proyecto forma parte de la asignatura Ilustración, lenguajes y técnicas de segundo curso. El encargo consistía en desarrollar una propuesta completa de ilustración narrativa a partir de una selección de libros. Cada estudiante debía elegir una obra y crear su interpretación visual del universo del libro.",
      "En mi caso, elegí Mujercitas, una de mis novelas favoritas, porque me interesaba trabajar desde un vínculo personal con la historia y sus personajes. El proyecto incluía el diseño integral de la cubierta (portada, contraportada y lomo), las guardas y dos ilustraciones interiores: una a doble página y otra a página completa.",
      "A lo largo del proceso trabajé la coherencia visual entre todos los elementos, buscando que cada pieza formara parte de un mismo lenguaje gráfico y reforzara el tono narrativo de la obra. Mi intención fue capturar la sensibilidad de la historia y trasladarla a una propuesta visual que acompañara el ritmo y la emoción del relato.",
    ],
    imagenes: [
      "/imagenes/proyectos/ilustracion narrativa/doblepagina real mockup bueno.png",
      "/imagenes/proyectos/ilustracion narrativa/doblepaginamockup.png",
      "/imagenes/proyectos/ilustracion narrativa/guarda mockup bueno.png",
      "/imagenes/proyectos/ilustracion narrativa/mockupportada desde arriba.png",
      "/imagenes/proyectos/ilustracion narrativa/portada y pagina simple.png",
      "/imagenes/proyectos/ilustracion narrativa/portadacontraportada mockup.png",
    ],
  },
  {
    id: "2",
    titulo: "Campana intergeneracional",
    texto: [
      "Este proyecto grupal consistía en desarrollar una campaña intergeneracional con el objetivo de conectar a jóvenes y personas mayores, fomentando el diálogo y el intercambio de experiencias entre ambas generaciones.",
      "Trabajamos en un equipo de cuatro personas y desarrollamos la campaña de manera integral, adaptándola a distintos formatos y soportes: cartelería, folletos informativos, contenido para redes sociales (posts y reels de Instagram), un vídeo promocional y una pieza audiovisual pensada para una parada de autobús, entre otros.",
      "Dentro del equipo, me encargué principalmente de realizar las ilustraciones de todo el proyecto. También fui la productora del video promocional y desarrollé el marco teórico del proyecto. Además, participé activamente en la composición de los carteles, la selección tipográfica y las decisiones generales de diseño, asegurando una línea visual consistente en todos los formatos.",
      "Este proyecto me permitió trabajar desde una perspectiva más estratégica, entendiendo la importancia del concepto y del mensaje, pero también del diseño como herramienta para generar conexión emocional entre públicos muy distintos.",
    ],
    imagenes: [
      "/imagenes/proyectos/campaña intergeneracional/Cartel.png",
      "/imagenes/proyectos/campaña intergeneracional/Mockup Folleto portada y parte de atrás.png",
      "/imagenes/proyectos/campaña intergeneracional/Mupi.png",
      "/imagenes/proyectos/campaña intergeneracional/Post campaña intergeneracional-01.png",
    ],
  },
  {
    id: "3",
    titulo: "Cortometraje ODS",
    texto: [
      "Este proyecto se desarrolló en la asignatura de Medios Audiovisuales y consistía en la creación de un cortometraje vinculado a uno de los Objetivos de Desarrollo Sostenible.",
      "Nuestro equipo decidió trabajar en torno al trabajo digno y la precariedad laboral, mostrando cómo las expectativas sobre el futuro muchas veces chocan con una realidad económica compleja. La historia sigue a una niña que imagina su vida adulta y cómo esa visión se contrapone con la realidad marcada por la inestabilidad laboral, la dificultad de acceso a la vivienda y la frustración de no cumplir sus sueños.",
      "Fue un proyecto grupal en el que asumí el rol de actriz y directora creativa, trabajando en la construcción del enfoque narrativo y visual, así como en transmitir emocionalmente el contraste entre ilusión y realidad.",
    ],
    imagenes: ["/imagenes/home/3.png", "/imagenes/home/6.png", "/imagenes/home/7.png"],
  },
  {
    id: "4",
    titulo: "Encargos",
    texto: [
      "A lo largo de varios años he trabajado realizando encargos personales de ilustración a lápiz.",
      "Cada proyecto nace de la idea o concepto del cliente, y mi objetivo es transformarlo en una pieza única, ya sea a partir de fotografías o de descripciones e ideas que me envían.",
      "Estos encargos me han permitido explorar distintos estilos y temas, y aprender a adaptar mi proceso creativo a las necesidades de cada cliente, manteniendo siempre un lenguaje visual propio y cuidado.",
    ],
    imagenes: ["/imagenes/home/4.png", "/imagenes/home/8.png", "/imagenes/home/9.png"],
  },
  {
    id: "5",
    titulo: "Kaoka brand",
    texto: [
      "Este proyecto se realizó en mi primer año de carrera y consistía en la creación de una marca de chocolate. Trabajamos en grupo de cuatro personas y desarrollamos la identidad de una marca ilustrativa y divertida llamada Kaoka.",
      "La propuesta giraba en torno a un personaje central que reflejaba la esencia de cada sabor, aportando coherencia y personalidad a toda la línea de productos. Diseñamos tanto las tabletas de chocolate como diversos mockups, materiales promocionales (carteles, bolsa, stories de Instagram) y elementos digitales, creando una experiencia de marca consistente y atractiva.",
      "El proyecto me permitió combinar creatividad e ilustración con diseño aplicado al branding, explorando cómo un concepto divertido puede trasladarse de manera profesional a distintos formatos.",
    ],
    imagenes: ["/imagenes/home/5.png", "/imagenes/home/10.png", "/imagenes/home/1.png"],
  },
  {
    id: "6",
    titulo: "Ilustracion secuencial",
    texto: [
      "Proyecto individual de la asignatura Ilustración, lenguajes y técnicas, centrado en la creación de un cómic a partir de una anécdota personal. La propuesta incluía desarrollar todo el proceso creativo: desde el storyboard y la hoja de personajes hasta la narrativa visual final.",
      "Mi cómic parte de una experiencia propia, reinterpretada y ampliada para construir una historia coherente y emotiva. El trabajo combina el dibujo en papel en blanco y negro con la pintura digital, permitiendo explorar distintos recursos visuales y estilos narrativos.",
      "Este proyecto me permitió profundizar en la ilustración secuencial y en cómo transformar vivencias personales en relatos visuales, trabajando tanto la narrativa como la estética de cada viñeta.",
    ],
    imagenes: [
      "/imagenes/proyectos/ilustración secuencial/Ilustración_sin_título.png",
      "/imagenes/proyectos/ilustración secuencial/secuencial_bn_Beniel_Grau_Berta ocupa menos.png",
    ],
  },
];

const proyecto = computed(() =>
  proyectos.find((item) => item.id === String(route.params.id)),
);
</script>

<template>
  <section class="detalle">
    <article v-if="proyecto" class="card">
      <div class="content">
        <div class="left">
          <h2 class="title">{{ proyecto.titulo }}</h2>
          <p v-for="(parrafo, i) in proyecto.texto" :key="i" class="description">{{ parrafo }}</p>
        </div>

        <div class="right">
          <Carousel class="carousel-wrap">
            <CarouselContent>
              <CarouselItem v-for="(imagen, index) in proyecto.imagenes" :key="index">
                <img :src="toPublicUrl(imagen)" :alt="`${proyecto.titulo} ${index + 1}`" class="cover" />
              </CarouselItem>
            </CarouselContent>
            <CarouselPrevious />
            <CarouselNext />
          </Carousel>
        </div>
      </div>
    </article>

    <article v-else class="card">
      <h2 class="title">Proyecto no encontrado</h2>
      <p class="description">No existe un proyecto con ese identificador.</p>
    </article>
  </section>
</template>

<style scoped>
.detalle {
  width: min(1180px, 100%);
  margin: 0 auto;
  padding: 2rem;
}

.card {
  background: #f4f1ec;
  border-radius: 14px;
}

.cover {
  width: 100%;
  max-height: 520px;
  object-fit: cover;
  display: block;
  border-radius: 12px;
}

.content {
  padding: 1.4rem;
  display: grid;
  grid-template-columns: minmax(320px, 1fr) minmax(380px, 1.1fr);
  gap: 1.8rem;
  align-items: start;
}

.left {
  padding-top: 0.1rem;
  text-align: left;
}

.right {
  min-width: 0;
}

.carousel-wrap {
  width: 100%;
}

.title {
  font-size: 2rem;
  color: #4f1f32;
  margin-bottom: 0.85rem;
}

.description {
  margin-top: 0;
  margin-bottom: 0.8rem;
  line-height: 1.55;
  color: #4f1f32;
}

.description:last-child {
  margin-bottom: 0;
}

@media (max-width: 900px) {
  .content {
    grid-template-columns: 1fr;
  }
}
</style>
