FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
# nginx listens on 80 by default; fly.toml maps the public port to it.
