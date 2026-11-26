#!/bin/bash
# Soal 2: IP forwarding + IP interface Kaworu
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 up; ip addr replace 10.75.4.150/30 dev eth0   # ke Hikari
ip link set eth1 up; ip addr replace 10.75.3.225/27 dev eth1   # Switch-Relay
