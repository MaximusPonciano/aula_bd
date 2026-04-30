FROM mongo:latest

EXPOSE 27017

ENV MONGO_INITDB_ROOT_USERNAME=admin
ENV MONGO_INITDB_ROOT_PASSWORD=admin123

ENV MONGO_INITDB_DATABASE=loja_virtual

COPY init-data.js /docker-entrypoint-initdb.d/