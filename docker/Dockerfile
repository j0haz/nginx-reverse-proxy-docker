FROM nginx:latest

# copy startup-script.sh and set it executable
COPY startup-script.sh /docker-entrypoint.d/
RUN chmod +x /docker-entrypoint.d/startup-script.sh

# create directories
RUN mkdir -p /etc/nginx/ssl
RUN mkdir -p /home/nginx

# copy tls-keys
COPY config/ssl /etc/nginx/ssl

# change ownership & permission for nginx standard directories/files 
RUN chown -R nginx:nginx /var/cache/nginx /var/log/nginx /etc/nginx /home/nginx && \
    chmod -R 755 /var/cache/nginx /var/log/nginx /etc/nginx /home/nginx

# disable site default.conf
RUN mv /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf.disabled

# restart nginx
RUN service nginx restart

# disable root login
RUN chsh -s /sbin/nologin root

# drop privs to nginx user
USER nginx