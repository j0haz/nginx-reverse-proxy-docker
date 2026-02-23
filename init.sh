#!/bin/bash

echo "[*] create key-pair if not existing"
cd docker/config/ssl
if [[ ! -f tls.crt ]]; then
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout tls.key -out tls.crt -subj /C=DE/ST=/L=/O=/OU=Die\ Informalogen/CN=spielwiese
fi
cd ../../..

echo "[*] creating docker network if not existing"
docker network create web-backbone 2>/dev/null

echo "[*] ready to be composed!"
