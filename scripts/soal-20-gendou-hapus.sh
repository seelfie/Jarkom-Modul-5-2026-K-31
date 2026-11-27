#!/bin/bash
# pemakaian: bash /root/20-hapus.sh Gendou
NAMA=${1:?"isi nama node"}
ROUTE=/root/soal-3-routing.sh
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
[ -s /root/$NAMA.rules ] && [ -s "$ROUTE" ] || { echo "GAGAL: jalankan 20-simpan.sh dulu"; exit 1; }

statis() { ip route show | grep -v 'proto kernel' | grep -v 'proto dhcp' | grep -v '^default'; }

iptables -P INPUT ACCEPT; iptables -P FORWARD ACCEPT; iptables -P OUTPUT ACCEPT
iptables -F; iptables -X
iptables -t nat -F; iptables -t nat -X
# hapus rute statis saja; connected dan default DHCP dibiarkan
statis | while read r; do ip route del $r; done

echo "=== SESUDAH DIHAPUS ($NAMA) ==="
echo "iptables -S       : $(iptables -S | wc -l) baris"
echo "iptables -t nat -S: $(iptables -t nat -S | wc -l) baris"
echo "rute statis       : $(statis | wc -l) baris"
ip route
