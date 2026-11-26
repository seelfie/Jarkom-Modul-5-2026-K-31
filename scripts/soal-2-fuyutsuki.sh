echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo ""
echo "===Test Ping==="
for ip in 10.79.4.165 10.79.4.166 10.79.4.169 10.79.4.170; do ping -c 2 $ip; done