FROM postgres:15-alpine

# Etiquetas de metadatos
LABEL maintainer=""
LABEL version="1.0"
LABEL description="Base de Datos PostgreSQL para el Proyecto citas"


# Docker ejecutará automáticamente cualquier .sql en esta carpeta al arrancar
COPY init.sql /docker-entrypoint-initdb.d/

# Añadimos un Healthcheck
# Esto le dice a Docker (y al orquestador) si la DB está lista para recibir conexiones
HEALTHCHECK --interval=10s --timeout=5s --retries=5 \
  CMD pg_isready -U ${POSTGRES_USER:-postgres} -d ${POSTGRES_DB:-proyecto_db}

# Exponemos el puerto estándar de Postgres
EXPOSE 5432