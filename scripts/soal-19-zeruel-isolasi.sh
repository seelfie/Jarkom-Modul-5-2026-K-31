ARMI=10.79.4.83

for r in "INPUT -s $ARMI" "OUTPUT -d $ARMI"; do
  while iptables -C $r -j DROP 2>/dev/null; do iptables -D $r -j DROP; done
done

iptables -I INPUT  1 -s $ARMI -j DROP
iptables -I OUTPUT 1 -d $ARMI -j DROP