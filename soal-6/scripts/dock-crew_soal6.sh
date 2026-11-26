#!/bin/sh
# Soal 6: IP statis permanen Dock-Crew (10.75.4.34/28, gateway 10.75.4.33)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.4.34
    netmask 255.255.255.240
    gateway 10.75.4.33
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.4.34/28 dev eth0
ip route replace default via 10.75.4.33
echo "nameserver 8.8.8.8" > /etc/resolv.conf
