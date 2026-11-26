ARMI=10.79.4.83

for r in "FORWARD -s $ARMI" "FORWARD -d $ARMI" "INPUT -s $ARMI" "OUTPUT -d $ARMI"; do
  while iptables -C $r -j DROP 2>/dev/null; do iptables -D $r -j DROP; done
done

iptables -I FORWARD 1 -s $ARMI -j DROP
iptables -I FORWARD 2 -d $ARMI -j DROP
iptables -I INPUT   1 -s $ARMI -j DROP
iptables -I OUTPUT  1 -d $ARMI -j DROP