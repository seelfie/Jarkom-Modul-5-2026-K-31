echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo ""
echo "===Test Ping==="
for ip in 10.79.4.161 10.79.4.162; do ping -c 2 $ip; done