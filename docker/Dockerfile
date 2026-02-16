FROM nginx:latest

RUN mkdir -p /etc/nginx/ssl

# disable site default.conf
RUN mv /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf.disabled

RUN service nginx restart