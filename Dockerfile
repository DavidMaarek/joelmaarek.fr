# =============================================================================
# joelmaarek.fr — site statique flat (HTML/CSS/JS, pas de build step)
# Servi par nginx. Image finale ~12 MB.
# =============================================================================
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY ./public /usr/share/nginx/html

EXPOSE 80
