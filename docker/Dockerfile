FROM nginx:1.27-alpine


# Copy custom nginx config
COPY app/nginx.conf /etc/nginx/nginx.conf


# Copy web assets
COPY app/ /usr/share/nginx/html/


# Healthcheck (simple TCP)
HEALTHCHECK CMD wget -qO- http://127.0.0.1/ || exit 1


EXPOSE 80