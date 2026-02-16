# nginx-reverse-proxy-docker
A **reverse proxy server** running in docker.\
In this example it is configured to handle HTTP requests but nginx is not limited to that.

# build and run
`sudo docker compose up [-d]`

# concept
This docker compose implements the compose in the mid, the nginx-reverse-proxy.\
All composes/containers must be within the same docker network to enable container name resolution.

## Example: http-proxy
<img src="docs/concept_nginx-reverse.jpeg"></img>\
<footnote style="font-size: 9px;">created with <a href=https://www.drawio.com>Draw.io</a></footnote>


# configuration
The configuration will be bind-mounted into the container along with the TLS keys and the access.log The advantage is that the server does not have to be fully restarted on changes.
<br>
To change configuration

- Edit entries in `.env` (until now, it only defines the IP-address on which the server is listening)

- Execute `bash init.sh` to create TLS-key-pair, access.log and the docker-network.

- Adapt `conf/servers.conf` to <br>
    - create virtual endpoints with the `server` directive<br>
    - specify web routing via request path matching to internal upstream docker containers

#### Example servers.conf:
The following example configuration shows how to tell nginx to listen on port 80 and port 443.\
To enable name resolution of docker container names containers/composes should be in the same docker network (look in [compose.yml](compose.yml) and [init.sh](init.sh) ). <br>

On port 80 all requests will be upgraded to https.
```
server {
    listen 80;
    server_tokens off;

    # Redirect all HTTP traffic to HTTPS
    return 301 https://$host$request_uri;
}
```

On port 443 all requests whose path starts with `/api` will be forwarded to the container with the name `api-handler` and port 8080.
```
server {
    listen 443 ssl;
    ...
    location /api {    
        set $upstream api-handler:8080;  # Use a variable for proxy_pass
        proxy_pass http://$upstream;  # Forces runtime DNS resolution
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    ...
}
```

For more details look into [servers.conf](config/conf/conf.d/servers.conf).

# reload configuration
Whenever the nginx-configruation is changed while the compose is up, nginx inside the container has to be reloaded to ingest the new configuration changes (pseudo-hot-reload). <br>
`bash utils/reload_nginx.sh`