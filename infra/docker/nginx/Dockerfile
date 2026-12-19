FROM nginx:latest AS production

ENV PHP_FPM_HOST=127.0.0.1

COPY infra/docker/nginx/default.conf.template /etc/nginx/templates/default.conf.template
COPY backend/public /var/www/html/public
