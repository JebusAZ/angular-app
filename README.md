# Angular + Docker Development Environment

Este repositorio contiene un entorno de desarrollo para aplicaciones Angular completamente contenido en Docker. No necesitas instalar Node.js, Angular CLI ni dependencias en tu máquina local. Todo se ejecuta dentro de contenedores Docker.

---

## Características

- Proyecto Angular generado dentro del contenedor usando Angular CLI.
- Servidor de desarrollo con hot reload accesible desde `localhost:4200`.
- Persistencia del código fuente mediante volúmenes Docker.
- Configuración lista para desarrollo rápido sin instalaciones locales.
- Desactivación de Analytics de Angular CLI para evitar prompts.

---

## Requisitos

- [Docker](https://docs.docker.com/get-docker/) instalado y funcionando.
- [Docker Compose](https://docs.docker.com/compose/install/) (si usas `docker-compose.yml`).

---
## Construye la aplicación con el siguiente comando:

- docker run -it --rm   -v ${PWD}:/app   -w /app   node:current-alpine3.22   sh -c "npm install -g @angular/cli && ng new angular-app --directory . --defaults --skip-git"

## Al finalizar la construcción del contenedor, deberás de ejecutarlo con el siguiente comando:
- docker-compose up --build -d

## Ahora verifica que la aplicación se esté ejecutando en tu http://localhost:4200
