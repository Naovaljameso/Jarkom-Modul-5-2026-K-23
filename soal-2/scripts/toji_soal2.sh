#!/bin/bash
# Soal 2: IP forwarding + IP interface Toji
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 up; ip addr replace 10.75.4.170/30 dev eth0   # ke Fuyutsuki
ip link set eth1 up; ip addr replace 10.75.4.73/29 dev eth1   # Switch-Dogma
