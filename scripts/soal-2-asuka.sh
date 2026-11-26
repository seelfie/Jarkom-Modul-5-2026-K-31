echo "===ip -br addr==="
ip -br addr

echo ""
echo "===IP Forwarding==="
cat /proc/sys/net/ipv4/ip_forward

echo ""
echo "===Test Ping==="
for ip in 10.79.4.153 10.79.4.154 10.79.4.157 10.79.4.158; do ping -c 2 $ip; done