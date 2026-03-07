<script setup lang="ts">
import { ref } from "vue";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";

const tipoEncargoAbierto = ref(false);
const opcionesTipoEncargo = [
  "Ilustración",
  "Diseño gráfico",
  "Fotografía",
  "Otros",
];

const formData = ref({
  nombre: "",
  email: "",
  tipoEncargo: "",
  descripcion: "",
});

const errores = ref({
  nombre: "",
  email: "",
  tipoEncargo: "",
  descripcion: "",
});
const envioExitoso = ref("");

const emailValido = (email: string) =>
  /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);

const validarFormulario = () => {
  errores.value = {
    nombre: "",
    email: "",
    tipoEncargo: "",
    descripcion: "",
  };

  if (!formData.value.nombre.trim()) {
    errores.value.nombre = "Este campo es obligatorio.";
  }

  if (!formData.value.email.trim()) {
    errores.value.email = "Este campo es obligatorio.";
  } else if (!emailValido(formData.value.email.trim())) {
    errores.value.email = "Introduce un email válido.";
  }

  if (!formData.value.tipoEncargo.trim()) {
    errores.value.tipoEncargo = "Selecciona un tipo de encargo.";
  }

  if (!formData.value.descripcion.trim()) {
    errores.value.descripcion = "Este campo es obligatorio.";
  }

  return !Object.values(errores.value).some(Boolean);
};

const seleccionarTipoEncargo = (opcion: string) => {
  formData.value.tipoEncargo = opcion;
  if (errores.value.tipoEncargo) {
    errores.value.tipoEncargo = "";
  }
  tipoEncargoAbierto.value = false;
};

const onSubmit = (event: Event) => {
  event.preventDefault();
  envioExitoso.value = "";

  if (!validarFormulario()) return;

  envioExitoso.value = "He recibido tu solicitud. ¡Te responderé pronto!";
  formData.value = {
    nombre: "",
    email: "",
    tipoEncargo: "",
    descripcion: "",
  };
  tipoEncargoAbierto.value = false;
};
</script>

<template>
  <section class="contactame">
    <div class="contact-layout">
      <aside class="side-stack side-stack-left" aria-hidden="true">
        <img src="/imagenes/home/1.png" alt="" class="deco-photo deco-photo-top" />
        <img src="/imagenes/home/2.png" alt="" class="deco-photo deco-photo-bottom" />
      </aside>

      <div class="contact-main">
        <h2 class="title">¿Tienes un proyecto en mente? ¡Escríbeme!</h2>

        <form class="form" novalidate @submit="onSubmit">
          <label class="field">
            <span>Nombre</span>
            <Input
              v-model="formData.nombre"
              type="text"
              name="nombre"
              placeholder="Tu nombre"
              required
              class="form-control"
            />
            <small v-if="errores.nombre" class="field-error">{{ errores.nombre }}</small>
          </label>

          <label class="field">
            <span>Email</span>
            <Input
              v-model="formData.email"
              type="email"
              name="email"
              placeholder="tu@email.com"
              required
              class="form-control"
            />
            <small v-if="errores.email" class="field-error">{{ errores.email }}</small>
          </label>

          <label class="field">
            <span>Tipo de encargo</span>
            <div class="custom-select">
              <button
                type="button"
                class="select-field"
                :class="{ open: tipoEncargoAbierto }"
                @click="tipoEncargoAbierto = !tipoEncargoAbierto"
              >
                {{ formData.tipoEncargo || "Selecciona una opción" }}
              </button>

              <Transition name="dropdown">
                <ul v-if="tipoEncargoAbierto" class="select-options">
                  <li v-for="opcion in opcionesTipoEncargo" :key="opcion">
                    <button
                      type="button"
                      class="select-option"
                      @click="seleccionarTipoEncargo(opcion)"
                    >
                      {{ opcion }}
                    </button>
                  </li>
                </ul>
              </Transition>

              <input v-model="formData.tipoEncargo" name="tipo-encargo" readonly class="required-proxy" />
            </div>
            <small v-if="errores.tipoEncargo" class="field-error">{{ errores.tipoEncargo }}</small>
          </label>

          <label class="field">
            <span>Describe brevemente tu proyecto</span>
            <Textarea
              v-model="formData.descripcion"
              name="descripcion"
              rows="5"
              placeholder="Cuéntame tu idea"
              required
              class="form-control"
            />
            <small v-if="errores.descripcion" class="field-error">{{ errores.descripcion }}</small>
          </label>

          <Button type="submit" class="submit-btn">Enviar</Button>
          <p v-if="envioExitoso" class="submit-success">{{ envioExitoso }}</p>
        </form>
      </div>

      <aside class="side-stack side-stack-right" aria-hidden="true">
        <img src="/imagenes/home/5.png" alt="" class="deco-photo deco-photo-top" />
        <img src="/imagenes/home/6.png" alt="" class="deco-photo deco-photo-bottom" />
      </aside>
    </div>
  </section>
</template>

<style scoped>
.contactame {
  width: min(1400px, 100%);
  margin: 0 auto;
  padding: 2rem;
}

.contact-layout {
  display: grid;
  grid-template-columns: 280px minmax(0, 900px) 280px;
  align-items: start;
  justify-content: center;
  gap: 1.8rem;
}

.contact-main {
  width: min(900px, 100%);
}

.title {
  font-size: 2rem;
  margin-bottom: 1.25rem;
  color: #4f1f32;
}

.side-stack {
  position: relative;
  height: 520px;
}

.deco-photo {
  position: absolute;
  width: 300px;
  aspect-ratio: 4 / 5;
  object-fit: contain;
  transition: transform 0.28s ease;
}

.side-stack-left .deco-photo-top {
  top: 4px;
  left: -26px;
  transform: rotate(-7deg);
  z-index: 2;
}

.side-stack-left .deco-photo-top:hover {
  transform: rotate(-7deg) scale(1.05);
  z-index: 4;
}

.side-stack-left .deco-photo-bottom {
  top: 150px;
  left: -4px;
  transform: rotate(6deg);
  z-index: 1;
}

.side-stack-left .deco-photo-bottom:hover {
  transform: rotate(6deg) scale(1.05);
  z-index: 4;
}

.side-stack-right .deco-photo-top {
  top: 4px;
  right: -26px;
  transform: rotate(7deg);
  z-index: 2;
}

.side-stack-right .deco-photo-top:hover {
  transform: rotate(7deg) scale(1.05);
  z-index: 4;
}

.side-stack-right .deco-photo-bottom {
  top: 150px;
  right: -4px;
  transform: rotate(-6deg);
  z-index: 1;
}

.side-stack-right .deco-photo-bottom:hover {
  transform: rotate(-6deg) scale(1.05);
  z-index: 4;
}

.form {
  display: grid;
  gap: 1rem;
}

.field {
  display: grid;
  gap: 0.4rem;
}

.field span {
  font-weight: 600;
  color: #4f1f32;
}

.field-error {
  color: #9b2948;
  font-size: 0.8rem;
  line-height: 1.2;
}

.submit-success {
  color: #2a6a42;
  font-size: 0.9rem;
  margin-top: 0.2rem;
}

.select-field {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 2.5rem;
  width: 100%;
  border-radius: 0.75rem;
  border: 1px solid #c4a8b3;
  background: #f8f3ea;
  padding: 0.5rem 0.75rem;
  font-size: 0.875rem;
  outline: none;
  color: #4f1f32;
  cursor: pointer;
}

.select-field::after {
  content: "";
  width: 7px;
  height: 7px;
  border-right: 2px solid #4f1f32;
  border-bottom: 2px solid #4f1f32;
  transform: rotate(45deg);
  transition: transform 0.18s ease;
}

.select-field.open::after {
  transform: rotate(-135deg);
}

.select-field:focus-visible {
  border-color: #8e5b70;
  box-shadow: 0 0 0 3px rgb(142 91 112 / 25%);
}

.custom-select {
  position: relative;
}

.select-options {
  position: absolute;
  top: calc(100% + 0.45rem);
  left: 0;
  right: 0;
  z-index: 20;
  border: 1px solid #c4a8b3;
  border-radius: 0.75rem;
  background: #f8f3ea;
  box-shadow: 0 12px 22px rgb(79 31 50 / 14%);
  padding: 0.3rem;
}

.select-option {
  width: 100%;
  text-align: left;
  border: 0;
  background: transparent;
  color: #4f1f32;
  font-size: 0.9rem;
  border-radius: 0.55rem;
  padding: 0.5rem 0.55rem;
  cursor: pointer;
}

.select-option:hover {
  background: #f2e7dd;
}

.required-proxy {
  position: absolute;
  opacity: 0;
  pointer-events: none;
  width: 1px;
  height: 1px;
}

.dropdown-enter-active,
.dropdown-leave-active {
  transition: all 0.2s ease;
}

.dropdown-enter-from,
.dropdown-leave-to {
  opacity: 0;
  transform: translateY(-8px);
}

.submit-btn {
  width: fit-content;
  background: #4f1f32;
  color: #f4f1ec;
  border: 1px solid #4f1f32;
}

.submit-btn:hover {
  background: #612a40;
  border-color: #612a40;
}

.form :deep(.form-control) {
  border: 1px solid #c4a8b3;
  border-radius: 0.75rem;
  background: #f8f3ea;
  color: #4f1f32;
}

.form :deep(.form-control::placeholder) {
  color: #8d6b79;
}

.form :deep(.form-control:focus-visible) {
  border-color: #8e5b70;
  box-shadow: 0 0 0 3px rgb(142 91 112 / 25%);
}

@media (max-width: 1180px) {
  .contact-layout {
    grid-template-columns: 1fr;
    gap: 0;
  }

  .side-stack {
    display: none;
  }

  .contact-main {
    width: min(900px, 100%);
    margin: 0 auto;
  }
}
</style>
