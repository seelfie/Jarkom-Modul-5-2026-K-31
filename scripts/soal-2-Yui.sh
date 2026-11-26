echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo ""
echo "===Test Ping==="
for ip in 10.79.4.137 10.79.4.138 10.79.4.141 10.79.4.142 10.79.4.145 10.79.4.146; do ping -c 2 $ip; done