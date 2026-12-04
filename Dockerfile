FROM nginx:alpine

LABEL maintainer="TechSolutions"
LABEL description="Aplicacao web do projeto DevOps"

COPY app/ /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q --spider http://localhost/ || exit 1
