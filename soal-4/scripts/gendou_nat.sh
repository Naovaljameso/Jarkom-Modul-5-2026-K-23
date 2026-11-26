#!/bin/sh
# Soal 4: NAT di Gendou (bagian dari /root/gendou.sh)
# -s 10.75.0.0/16 : hanya prefix internal yang diterjemahkan
# -o eth0         : hanya traffic yang keluar lewat NAT1 (antar-LAN tetap alamat asli)
# MASQUERADE      : tidak perlu diubah walaupun IP NAT1 (DHCP) berganti
iptables -t nat -C POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE 2>/dev/null || \
    iptables -t nat -A POSTROUTING -s 10.75.0.0/16 -o eth0 -j MASQUERADE
