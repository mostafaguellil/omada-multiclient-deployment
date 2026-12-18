#!/usr/bin/env bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
[[ $EUID -eq 0 ]] || { echo "Run with sudo"; exit 1; }
deb=${1:-}
[[ $deb == *.deb && -f $deb ]] || {
 echo "Pass the path to the official Linux x64 .deb"; exit 1;
}
deb=$(realpath -- "$deb")
. /etc/os-release
[[ $ID == ubuntu && $(uname -m) == x86_64 ]] || exit 1
case "$VERSION_CODENAME" in
 jammy|noble) ;;
 *) echo "Use Ubuntu 22.04 or 24.04"; exit 1 ;;
esac
grep -qw avx /proc/cpuinfo || { echo "AVX required"; exit 1; }

apt-get update
apt-get install -y openjdk-21-jre-headless jsvc \
 curl gnupg ca-certificates
key=/usr/share/keyrings/mongodb-server-8.0.gpg
curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc \
 | gpg --dearmor --yes -o "$key"
repo=https://repo.mongodb.org/apt/ubuntu
suite="$VERSION_CODENAME/mongodb-org/8.0"
echo "deb [arch=amd64 signed-by=$key] $repo $suite multiverse" \
 > /etc/apt/sources.list.d/mongodb-org-8.0.list
apt-get update
apt-get install -y mongodb-org
java -version
mongod --version
apt-get install -y "$deb"

for ((i=0; i<60; i++)); do
 if curl -fkSs --max-time 2 -o /dev/null https://localhost:8043; then
    echo "Open HTTPS on port 8043 at the controller LAN IP:"
    hostname -I
    exit 0
 fi
 sleep 3
done
tpeap status
exit 1
