FROM node:22-bookworm-slim AS angular-build
WORKDIR /app
COPY services/web/angular/package.json ./
RUN npm install --no-audit --no-fund
COPY services/web/angular/ ./
RUN npm run build

FROM nginx:1.30.6-alpine3.24
RUN apk upgrade --no-cache
COPY services/web/public /usr/share/nginx/html
COPY services/web/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=angular-build /app/dist/cloudops/browser/ /usr/share/nginx/html/angular/
EXPOSE 80
