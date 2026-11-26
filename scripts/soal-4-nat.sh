# DNS 
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf

ip route show default
ping -c 2 8.8.8.8
ping -c 2 deb.debian.org

which iptables || (apt update && apt install -y iptables)

# Rule NAT
iptables -t nat -F POSTROUTING
iptables -t nat -A POSTROUTING -s 10.79.0.0/21 ! -d 10.79.0.0/21 -o eth0 -j MASQUERADE
iptables -t nat -Z POSTROUTING
iptables -t nat -L POSTROUTING -n -v