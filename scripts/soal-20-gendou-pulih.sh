#!/bin/bash
# pemakaian: bash /root/20-pulih.sh Gendou   (jalankan 2x berturut-turut)
NAMA=${1:?"isi nama node"}
ROUTE=/root/Gendou.sh
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
[ -s /root/$NAMA.rules ] || { echo "GAGAL: .rules tidak ada/kosong"; exit 1; }

statis() { ip route show | grep -v 'proto kernel' | grep -v 'proto dhcp' | grep -v '^default'; }

iptables-restore < /root/$NAMA.rules      # tanpa --noflush
sh $ROUTE

A=$(iptables -S | wc -l); B=$(iptables -t nat -S | wc -l); R=$(statis | wc -l)
read A0 B0 R0 < /root/$NAMA.base

echo "=== SESUDAH PEMULIHAN ($NAMA) ==="
printf "%-20s %-8s %-8s\n" "" awal sekarang
printf "%-20s %-8s %-8s\n" "iptables -S" $A0 $A
printf "%-20s %-8s %-8s\n" "iptables -t nat -S" $B0 $B
printf "%-20s %-8s %-8s\n" "rute statis" $R0 $R
if [ "$A0 $B0 $R0" = "$A $B $R" ] && statis | sort | diff -q /root/$NAMA.rute.awal - >/dev/null; then
  echo "HASIL: SAMA dengan kondisi awal (tidak dobel)"
else
  echo "HASIL: BEDA, cek output"
fi
ip route