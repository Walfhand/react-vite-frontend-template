FROM node:24-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --chmod=755 entrypoint.sh /docker-entrypoint.d/15-runtime-config.sh

ENV API_UPSTREAM=http://api:8080 \
    APP_API_URL=/api/v1 \
    NGINX_ENVSUBST_FILTER=^API_UPSTREAM$

EXPOSE 3000
