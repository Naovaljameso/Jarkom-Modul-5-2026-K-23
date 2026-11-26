#!/bin/sh
# Soal 6: IP statis permanen Quarters (10.75.0.2/23, gateway 10.75.0.1)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.0.2
    netmask 255.255.254.0
    gateway 10.75.0.1
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.0.2/23 dev eth0
ip route replace default via 10.75.0.1
echo "nameserver 8.8.8.8" > /etc/resolv.conf
