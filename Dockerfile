FROM nginx:latest

COPY index.html /usr/share/nginx/html/index.html
COPY error.html /usr/share/nginx/html/error.html