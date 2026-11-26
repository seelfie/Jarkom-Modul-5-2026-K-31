#!/bin/sh
export DEBIAN_FRONTEND=noninteractive
apt update
apt install -y iptables netcat-traditional

nohup sh -c 'while true; do nc.traditional -l -p 5000 >> /root/port5000.log; done' > /dev/null 2>&1 &
nohup sh -c 'while true; do nc.traditional -l -p 5001 >> /root/port5001.log; done' > /dev/null 2>&1 &
