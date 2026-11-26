#!/bin/bash
# Soal 2: IP forwarding + IP interface Hikari
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 up; ip addr replace 10.75.4.114/30 dev eth0   # ke Gendou
ip link set eth1 up; ip addr replace 10.75.2.1/24 dev eth1   # Switch-Comm
ip link set eth2 up; ip addr replace 10.75.4.149/30 dev eth2   # ke Kaworu
