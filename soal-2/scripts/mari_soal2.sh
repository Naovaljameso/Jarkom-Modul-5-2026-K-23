#!/bin/bash
# Soal 2: IP forwarding + IP interface Mari
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 up; ip addr replace 10.75.4.138/30 dev eth0   # ke Yui
ip link set eth1 up; ip addr replace 10.75.4.33/28 dev eth1   # Switch-Dock
