import Home from "../pages/home/Home.vue";
import Proyectos from "../pages/proyectos/Proyectos.vue";
import ProyectosLayout from "../pages/proyectos/ProyectosLayout.vue";
import ProyectoDetalle from "../pages/proyectos/ProyectoDetalle.vue";
import SobreMi from "../pages/sobre-mi/SobreMi.vue";
import Contactame from "../pages/contactame/Contactame.vue";
import { createRouter, createWebHashHistory } from "vue-router";



export const router = createRouter({
  history: createWebHashHistory(import.meta.env.BASE_URL),

  routes: [
    {
      path: '/',
      name: 'home',
      component: Home
    },
    {
      path: '/proyectos',
      component: ProyectosLayout,
      children: [
        {
          path: '',
          name: 'proyectos',
          component: Proyectos
        },
        {
          path: ':id',
          name: 'proyecto-detalle',
          component: ProyectoDetalle
        }
      ]
    },
    {
      path: '/sobre-mi',
      name: 'sobre-mi',
      component: SobreMi
    },
    {
      path: '/contactame',
      name: 'contactame',
      component: Contactame
    },
    {
      path: '/:pathMatch(.*)*',
      redirect: '/'
    }
  ]
})
