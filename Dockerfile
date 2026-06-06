FROM node:20 AS kohe
WORKDIR /app
COPY . .
RUN npm install
RUN npm run build

FROM httpd:2.4
COPY --from=kohe /app/dist /usr/local/apache2/htdocs
EXPOSE 80

