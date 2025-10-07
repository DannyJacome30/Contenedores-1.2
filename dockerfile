# Daniela Jacome

# 1. Construir la aplicación React
FROM node:16 AS build

# Definir el directorio de trabajo 
WORKDIR /app

# Copiar los archivos de la aplicación al contenedor
COPY package*.json ./

# Instalar las dependencias
RUN npm install

# Copiar los otrosarchivos de la aplicación al contenedor
COPY . .

# Construir la aplicación React
RUN npm run build

# 2. Servir la aplicación construida con un servidor estático
FROM nginx:alpine

# Copiar los archivos construidos de 1 al contenedor de nginx
COPY --from=build /app/build /usr/share/nginx/html

# Exponer el puerto 80 para acceder a la aplicación
EXPOSE 80

# Comando para ejecutar nginx
CMD ["nginx", "-g", "daemon off;"]
