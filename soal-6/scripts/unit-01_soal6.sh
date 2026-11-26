#!/bin/sh
# Soal 6: IP statis permanen Unit-01 (10.75.4.66/29, gateway 10.75.4.65)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.4.66
    netmask 255.255.255.248
    gateway 10.75.4.65
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.4.66/29 dev eth0
ip route replace default via 10.75.4.65
echo "nameserver 8.8.8.8" > /etc/resolv.conf
