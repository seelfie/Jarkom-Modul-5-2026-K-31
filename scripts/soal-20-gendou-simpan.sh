#!/bin/bash
# pemakaian: bash /root/20-simpan.sh Gendou
NAMA=${1:?"isi nama node, contoh: bash 20-simpan.sh Gendou"}
ROUTE=/root/soal-3-routing.sh
[ "$(id -u)" = 0 ] || { echo "Harus root"; exit 1; }
[ -s "$ROUTE" ] || { echo "GAGAL: $ROUTE tidak ada"; exit 1; }

statis() { ip route show | grep -v 'proto kernel' | grep -v 'proto dhcp' | grep -v '^default'; }

iptables-save > /root/$NAMA.rules
[ -s /root/$NAMA.rules ] || { echo "GAGAL: .rules kosong"; exit 1; }
[ "$(statis | wc -l)" -gt 0 ] || { echo "GAGAL: tidak ada rute statis, jalankan sh $ROUTE dulu"; exit 1; }

A=$(iptables -S | wc -l); B=$(iptables -t nat -S | wc -l); R=$(statis | wc -l)
echo "$A $B $R" > /root/$NAMA.base
statis | sort > /root/$NAMA.rute.awal

echo "=== KONDISI AWAL ($NAMA) ==="
echo "iptables -S       : $A baris"
echo "iptables -t nat -S: $B baris"
echo "rute statis       : $R baris"
echo "--- /root/$NAMA.rules ($(wc -l < /root/$NAMA.rules) baris) tersimpan"
echo "--- pemulihan rute memakai: $ROUTE"

