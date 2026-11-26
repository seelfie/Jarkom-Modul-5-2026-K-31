# dilakukan di Armisael, Zeruel, dan Lilith

#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update
apt install -y netcat-traditional
nohup sh -c 'while true; do nc.traditional -l -p 9000 > /dev/null; done' > /dev/null 2>&1 &

ss -ltn | grep 9000