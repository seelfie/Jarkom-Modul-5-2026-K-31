echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo "===Test PING==="
for ip in 10.79.4.109 10.79.4.110 10.79.4.113 10.79.4.114 10.79.4.117 10.79.4.118 10.79.4.121 10.79.4.122 10.79.4.125 10.79.4.126 10.79.4.129 10.79.4.130 10.79.4.133 10.79.4.134; do ping -c 2 $ip; done
