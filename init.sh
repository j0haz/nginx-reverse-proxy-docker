#!/bin/bash

echo "[*] create key-pair if not existing"
cd config/ssl
[[ ! -f tls.crt ]] && bash init_tls.sh
cd ../..

echo "[*] creating docker network if not existing"
docker network create web-backbone 2>/dev/null

echo "[*] ready to be composed!"
