#!/usr/bin/env bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
[[ $EUID -eq 0 ]] || { echo "Run with sudo"; exit 1; }
image="mbentley/omada-controller:${OMADA_TAG:-6.2}"
name="omada-controller"

apt-get update
apt-get install -y docker.io ca-certificates curl
systemctl enable --now docker
docker pull "$image"
arch=$(docker image inspect "$image" --format '{{.Architecture}}')
if [[ $(uname -m) == aarch64 && $arch != arm64 ]]; then
   echo "Select an ARM64 image tag with OMADA_TAG."
   exit 1
fi

if docker container inspect "$name" >/dev/null 2>&1; then
   docker start "$name"
else
   docker run -d --name "$name" --restart unless-stopped \
   --network host --ulimit nofile=4096:8192 \
   -e "TZ=${TZ_VALUE:-Europe/Paris}" \
   -v omada-data:/opt/tplink/EAPController/data \
   -v omada-logs:/opt/tplink/EAPController/logs "$image"
fi

for ((i=0; i<60; i++)); do
 if curl -fkSs --max-time 2 -o /dev/null https://localhost:8043; then
    echo "Open HTTPS on port 8043 at the VM LAN IP:"
    hostname -I
    exit 0
 fi
 sleep 3

done
docker logs --tail 100 "$name"
exit 1
