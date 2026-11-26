#!/bin/sh
# Penjaga di Gendou: setiap 15 detik, kalau IP eth1 atau IP internet (eth0, DHCP dari NAT1) hilang,
# jalankan ulang gendou.sh (termasuk DHCP). Dinyalakan dari akhir gendou.sh dengan setsid.
while true; do
  if ! ip -4 addr show eth1 | grep -q inet || ! ip -4 addr show eth0 | grep -q inet; then sh /root/gendou.sh >/dev/null 2>&1; fi
  sleep 15
done
