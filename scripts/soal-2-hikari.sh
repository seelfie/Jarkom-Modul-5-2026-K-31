echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo "===Test PING==="
for ip in 10.79.4.149 10.79.4.150; do ping -c 2 $ip; done