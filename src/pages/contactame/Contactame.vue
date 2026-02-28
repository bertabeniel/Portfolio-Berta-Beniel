<script setup lang="ts">
</script>

<template>
  <section class="contactame">
    <h2 class="title">Contactame</h2>
    <p class="intro">Escribe aqui para hablar sobre proyectos o colaboraciones.</p>

    <form class="form">
      <label>
        Nombre
        <input type="text" placeholder="Tu nombre" />
      </label>
      <label>
        Email
        <input type="email" placeholder="tu@email.com" />
      </label>
      <label>
        Mensaje
        <textarea rows="5" placeholder="Cuentame tu idea"></textarea>
      </label>
      <button type="button">Enviar</button>
    </form>
  </section>
</template>

<style scoped>
.contactame {
  width: min(900px, 100%);
  margin: 0 auto;
  padding: 2rem;
}

.title {
  font-size: 2rem;
  margin-bottom: 0.5rem;
}

.intro {
  margin-bottom: 1.25rem;
}

.form {
  display: grid;
  gap: 1rem;
}

label {
  display: grid;
  gap: 0.35rem;
  font-weight: 600;
}

input,
textarea {
  border: 1px solid #b17f95;
  border-radius: 10px;
  padding: 0.7rem 0.8rem;
  background: #fff9dc;
}

button {
  width: fit-content;
  border: 1px solid #43282e;
  border-radius: 10px;
  padding: 0.55rem 1rem;
  background: #efbdd1;
  color: #43282e;
  font-weight: 700;
}
</style>
