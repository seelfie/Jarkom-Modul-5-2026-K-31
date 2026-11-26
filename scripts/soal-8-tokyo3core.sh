#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y netcat-traditional

nohup sh -c 'while true; do echo "Welcome to $(hostname)" | nc.traditional -l -p 80 -q 1 || sleep 1; done' > /dev/null 2>&1 &
nohup sh -c 'while true; do echo "syifa imutz" | nc.traditional -l -p 8080 -q 1 || sleep 1; done' > /dev/null 2>&1 &
