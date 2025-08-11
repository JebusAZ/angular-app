# Imagen base con Node para Angular CLI
FROM node:current-alpine3.22

# Instalar Angular CLI globalmente
RUN npm install -g @angular/cli

# Crear carpeta de trabajo
WORKDIR /app

# Instalar dependencias si existen
COPY package.json package-lock.json* ./
RUN npm install || true

# Copiar el resto del código (aunque será sobrescrito por volumen)
COPY . .

# Exponer puerto de Angular CLI
EXPOSE 4200

# Comando por defecto: iniciar el servidor de Angular con live reload
CMD ["ng", "serve", "--host", "0.0.0.0"]
