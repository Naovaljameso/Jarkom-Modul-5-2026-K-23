#!/bin/bash
# Soal 2: IP forwarding + IP interface Yui
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 up; ip addr replace 10.75.4.110/30 dev eth0   # ke Gendou
ip link set eth1 up; ip addr replace 10.75.3.1/25 dev eth1   # Switch-Hangar
ip link set eth2 up; ip addr replace 10.75.4.137/30 dev eth2   # ke Mari
ip link set eth3 up; ip addr replace 10.75.4.141/30 dev eth3   # ke Rei
ip link set eth4 up; ip addr replace 10.75.4.145/30 dev eth4   # ke Shinji
