#!/bin/sh
# Soal 6: IP statis permanen Garden-Staff (10.75.4.2/27, gateway 10.75.4.1)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.4.2
    netmask 255.255.255.224
    gateway 10.75.4.1
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.4.2/27 dev eth0
ip route replace default via 10.75.4.1
echo "nameserver 8.8.8.8" > /etc/resolv.conf
