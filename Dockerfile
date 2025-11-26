
FROM node:18 AS builder

RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

ARG REPO_URL=https://github.com/george01prog/Curso_Miercoles_CtrlZ_Sep_Dic_2025.git

RUN git clone https://github.com/george01prog/Curso_Miercoles_CtrlZ_Sep_Dic_2025.git /app

WORKDIR /app/app-angular

# Instalar Angular CLI
RUN npm install -g @angular/cli

# Instalar dependencias y compilar Angular
RUN npm install
RUN ng build --configuration production

# --------- ETAPA 2: NGINX -----------
FROM nginx:stable-alpine

# Copiar el build final de Angular al servidor nginx
COPY --from=builder /app/app-angular/dist/app-angular/browser /usr/share/nginx/html


EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
