#!/bin/sh
# Soal 6: IP statis permanen Hangar-Crew (10.75.3.2/25, gateway 10.75.3.1)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.3.2
    netmask 255.255.255.128
    gateway 10.75.3.1
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.3.2/25 dev eth0
ip route replace default via 10.75.3.1
echo "nameserver 8.8.8.8" > /etc/resolv.conf
