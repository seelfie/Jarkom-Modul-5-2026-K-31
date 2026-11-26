#!/bin/sh

# ===== Soal 2: IP interface dan forwarding =====
ip link set eth0 up
ip -4 addr show dev eth0 | grep -q "inet " || dhclient eth0 || udhcpc -i eth0
ip addr replace 10.79.4.109/30 dev eth1
ip addr replace 10.79.4.113/30 dev eth2
ip addr replace 10.79.4.117/30 dev eth3
ip addr replace 10.79.4.121/30 dev eth4
ip addr replace 10.79.4.125/30 dev eth5
ip addr replace 10.79.4.129/30 dev eth6
ip addr replace 10.79.4.133/30 dev eth7
ip addr replace 10.79.4.105/30 dev eth8
for i in 1 2 3 4 5 6 7 8; do ip link set eth$i up; done
sysctl -w net.ipv4.ip_forward=1

# ===== Soal 3: routing statis (default route dari DHCP ke NAT1) =====
# ke Yui
ip route replace 10.79.0.0/23    via 10.79.4.110
ip route replace 10.79.3.0/25    via 10.79.4.110
ip route replace 10.79.4.0/27    via 10.79.4.110
ip route replace 10.79.4.32/28   via 10.79.4.110
ip route replace 10.79.4.136/29  via 10.79.4.110
ip route replace 10.79.4.144/30  via 10.79.4.110
# ke Hikari
ip route replace 10.79.2.0/24    via 10.79.4.114
ip route replace 10.79.3.224/27  via 10.79.4.114
ip route replace 10.79.4.148/30  via 10.79.4.114
# ke Asuka
ip route replace 10.79.3.128/26  via 10.79.4.118
ip route replace 10.79.4.48/29   via 10.79.4.118
ip route replace 10.79.4.96/30   via 10.79.4.118
ip route replace 10.79.4.152/29  via 10.79.4.118
# ke Kaji
ip route replace 10.79.4.100/30  via 10.79.4.122
# ke Misato
ip route replace 10.79.4.64/29   via 10.79.4.126
# ke Shigeru
ip route replace 10.79.4.80/28   via 10.79.4.130
ip route replace 10.79.4.160/30  via 10.79.4.130
# ke Fuyutsuki
ip route replace 10.79.3.192/27  via 10.79.4.134
ip route replace 10.79.4.56/29   via 10.79.4.134
ip route replace 10.79.4.72/29   via 10.79.4.134
ip route replace 10.79.4.164/30  via 10.79.4.134
ip route replace 10.79.4.168/30  via 10.79.4.134

# ===== Soal 4: DNS dan NAT =====
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf

iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F
iptables -X
iptables -t nat -F

iptables -t nat -A POSTROUTING -s 10.79.0.0/21 ! -d 10.79.0.0/21 -o eth0 -j MASQUERADE

# ===== Soal 5: firewall =====
# INPUT
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT ! -i eth0 -s 10.79.0.0/21 -j ACCEPT
# FORWARD
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.79.0.0/21 -d 10.79.0.0/21 -j ACCEPT
iptables -A FORWARD ! -i eth0 -s 10.79.0.0/21 -o eth0 -j ACCEPT
# Policy terakhir, supaya tidak terkunci saat rule belum terpasang
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT