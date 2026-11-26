#!/bin/sh
# Soal 6: IP statis permanen Spy (10.75.4.102/30, gateway 10.75.4.101)
cat > /etc/network/interfaces <<'IFACE'
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
    address 10.75.4.102
    netmask 255.255.255.252
    gateway 10.75.4.101
    up echo "nameserver 8.8.8.8" > /etc/resolv.conf
IFACE
ip link set eth0 up
ip addr replace 10.75.4.102/30 dev eth0
ip route replace default via 10.75.4.101
echo "nameserver 8.8.8.8" > /etc/resolv.conf
