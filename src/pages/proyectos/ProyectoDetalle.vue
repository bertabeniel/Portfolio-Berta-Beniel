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
    titulo: "Ilustración narrativa",
    texto: [
      "Este proyecto forma parte de la asignatura Ilustración, lenguajes y técnicas de segundo curso. El encargo consistía en desarrollar una propuesta completa de ilustración narrativa a partir de una selección de libros. Cada estudiante debía elegir una obra y crear su interpretación visual del universo del libro.",
      "En mi caso, elegí Mujercitas, una de mis novelas favoritas, porque me interesaba trabajar desde un vínculo personal con la historia y sus personajes. El proyecto incluía el diseño integral de la cubierta (portada, contraportada y lomo), las guardas y dos ilustraciones interiores: una a doble página y otra a página completa.",
      "A lo largo del proceso trabajé la coherencia visual entre todos los elementos, buscando que cada pieza formara parte de un mismo lenguaje gráfico y reforzara el tono narrativo de la obra. Mi intención fue capturar la sensibilidad de la historia y trasladarla a una propuesta visual que acompañara el ritmo y la emoción del relato.",
    ],
    imagenes: [
      "/imagenes/proyectos/ilustracion narrativa/mockupportada desde arriba.png",
      "/imagenes/proyectos/ilustracion narrativa/doblepagina real mockup bueno.png",
      "/imagenes/proyectos/ilustracion narrativa/doblepaginamockup.png",
      "/imagenes/proyectos/ilustracion narrativa/guarda mockup bueno.png",
      "/imagenes/proyectos/ilustracion narrativa/portada y pagina simple.png",
      "/imagenes/proyectos/ilustracion narrativa/portadacontraportada mockup.png",
    ],
  },
  {
    id: "2",
    titulo: "Campaña intergeneracional",
    texto: [
      "Este proyecto grupal consistía en desarrollar una campaña intergeneracional con el objetivo de conectar a jóvenes y personas mayores, fomentando el diálogo y el intercambio de experiencias entre ambas generaciones.",
      "Trabajamos en un equipo de cuatro personas y desarrollamos la campaña de manera integral, adaptándola a distintos formatos y soportes: cartelería, folletos informativos, contenido para redes sociales (posts y reels de Instagram), un vídeo promocional y una pieza audiovisual pensada para una parada de autobús, entre otros.",
      "Dentro del equipo, me encargué principalmente de realizar las ilustraciones de todo el proyecto. También fui la productora del video promocional y desarrollé el marco teórico del proyecto. Además, participé activamente en la composición de los carteles, la selección tipográfica y las decisiones generales de diseño, asegurando una línea visual consistente en todos los formatos.",
      "Este proyecto me permitió trabajar desde una perspectiva más estratégica, entendiendo la importancia del concepto y del mensaje, pero también del diseño como herramienta para generar conexión emocional entre públicos muy distintos.",
    ],
    imagenes: [
      "/imagenes/proyectos/campaña intergeneracional/Cartel animado Grupo 6.png",
      "/imagenes/proyectos/campaña intergeneracional/Post campaña intergeneracional-01.png",
      "/imagenes/proyectos/campaña intergeneracional/Cartel Grupo 6.png",
      "/imagenes/proyectos/campaña intergeneracional/Mockup Folleto portada y parte de atrás.png",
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
    videoUrl: "https://www.youtube.com/embed/9U0Chy5nyZ4",
    imagenes: ["/imagenes/home/3.png", "/imagenes/home/6.png", "/imagenes/home/7.png"],
  },
  {
    id: "4",
    titulo: "Encargos",
    texto: [
      "Desde hace varios años realizo encargos personales de ilustración a lápiz, trabajando de manera directa con cada cliente para crear piezas únicas y personalizadas. La mayoría de los encargos parten de fotografías, aunque en muchos casos también desarrollo la ilustración a partir de ideas o conceptos que me proponen.",
      "Me encargo de todo el proceso: desde la interpretación de la referencia hasta el acabado final, cuidando especialmente los detalles, las texturas y la expresión. Al tratarse de trabajos personalizados, cada ilustración implica una adaptación distinta, tanto a nivel técnico como creativo.",
      "Estos encargos me han permitido consolidar mi estilo y, al mismo tiempo, aprender a escuchar y traducir visualmente lo que cada persona quiere transmitir. Además, trabajar con clientes reales me ha dado experiencia en gestión, comunicación y responsabilidad profesional.",
    ],
    imagenes: [
      "/imagenes/proyectos/encargos/IMG_6783.png",
      "/imagenes/proyectos/encargos/IMG_5204.png",
      "/imagenes/proyectos/encargos/IMG_5461.png",
    ],
  },
  {
    id: "5",
    titulo: "Kaoka brand",
    texto: [
      "Este proyecto se realizó en mi primer año de carrera y consistía en la creación de una marca de chocolate. Trabajamos en grupo de cuatro personas y desarrollamos la identidad de una marca ilustrativa y divertida llamada Kaoka.",
      "La propuesta giraba en torno a un personaje central que reflejaba la esencia de cada sabor, aportando coherencia y personalidad a toda la línea de productos. Diseñamos tanto las tabletas de chocolate como diversos mockups, materiales promocionales (carteles, bolsa, stories de Instagram) y elementos digitales, creando una experiencia de marca consistente y atractiva.",
      "El proyecto me permitió combinar creatividad e ilustración con diseño aplicado al branding, explorando cómo un concepto divertido puede trasladarse de manera profesional a distintos formatos.",
    ],
    imagenes: [
      "/imagenes/proyectos/kaoka brand/mockup-Pacdora copia.png",
      "/imagenes/proyectos/kaoka brand/Historia bus.png",
      "/imagenes/proyectos/kaoka brand/Historia muchas tabletas.JPG",
      "/imagenes/proyectos/kaoka brand/mockup-Pacdora (3) copia.png",
      "/imagenes/proyectos/kaoka brand/mockup-Pacdora (4).png",
      "/imagenes/proyectos/kaoka brand/mockup-Pacdora 3.png",
      "/imagenes/proyectos/kaoka brand/mockup-Pacdora.png",
    ],
  },
  {
    id: "6",
    titulo: "Ilustración secuencial",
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
          <div v-if="proyecto.id === '3' && proyecto.videoUrl" class="video-wrap">
            <iframe
              :src="proyecto.videoUrl"
              :title="`Video de ${proyecto.titulo}`"
              loading="lazy"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
              referrerpolicy="strict-origin-when-cross-origin"
              allowfullscreen
            ></iframe>
          </div>

          <Carousel v-else class="carousel-wrap" :opts="{ align: 'start', duration: 24 }">
            <CarouselContent>
              <CarouselItem v-for="(imagen, index) in proyecto.imagenes" :key="index">
                <img
                  :src="toPublicUrl(imagen)"
                  :alt="`${proyecto.titulo} ${index + 1}`"
                  :loading="index <= 1 ? 'eager' : 'lazy'"
                  :fetchpriority="index === 0 ? 'high' : 'auto'"
                  decoding="async"
                  class="cover"
                />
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
  width: 100%;
  margin: 0;
  padding: 2rem 1.2rem 2rem 0.9rem;
}

.card {
  background: #f4f1ec;
  border-radius: 14px;
}

.cover {
  width: 100%;
  max-height: 520px;
  object-fit: contain;
  display: block;
  border-radius: 12px;
  will-change: transform;
  background: #f4f1ec;
}

.content {
  padding: 1.2rem 1.1rem 1.4rem 0.6rem;
  display: grid;
  grid-template-columns: minmax(0, 1.2fr) minmax(0, 0.9fr);
  gap: 2.2rem;
  align-items: start;
}

.left {
  padding-top: 2.2rem;
  padding-left: 3.2rem;
  text-align: left;
  max-width: 700px;
  justify-self: start;
}

.right {
  min-width: 0;
  width: min(560px, 100%);
  justify-self: end;
  align-self: center;
  margin-top: 1.6rem;
  margin-right: 2rem;
}

.carousel-wrap {
  width: 100%;
}

.video-wrap {
  width: 100%;
  aspect-ratio: 16 / 9;
  border-radius: 12px;
  overflow: hidden;
  background: #000;
}

.video-wrap iframe {
  width: 100%;
  height: 100%;
  border: 0;
  display: block;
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
  max-width: 60ch;
}

.description:last-child {
  margin-bottom: 0;
}

@media (max-width: 1200px) {
  .content {
    grid-template-columns: 1fr;
    gap: 1.4rem;
    padding: 1rem;
  }

  .left {
    max-width: none;
    padding-top: 1rem;
    padding-left: 1rem;
  }

  .right {
    width: 100%;
    justify-self: stretch;
    align-self: stretch;
    margin-top: 0;
    margin-right: 0;
  }
}

@media (max-width: 900px) {
  .content {
    gap: 1.2rem;
    padding: 0.9rem;
  }

  .left {
    padding-left: 0.5rem;
  }
}
</style>
