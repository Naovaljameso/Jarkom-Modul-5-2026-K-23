#!/bin/sh
# Soal 6: IP statis permanen Tokyo3-Core (10.75.4.106/30, gateway 10.75.4.105)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.4.106
    netmask 255.255.255.252
    gateway 10.75.4.105
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.4.106/30 dev eth0
ip route replace default via 10.75.4.105
echo "nameserver 8.8.8.8" > /etc/resolv.conf
