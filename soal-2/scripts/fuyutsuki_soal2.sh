#!/bin/bash
# Soal 2: IP forwarding + IP interface Fuyutsuki
sysctl -w net.ipv4.ip_forward=1
ip link set eth0 down; ip link set eth0 address 02:42:2f:f1:3d:00; ip link set eth0 up   # MAC unik, GNS3 kadang memberi MAC kembar
ip link set eth0 up; ip addr replace 10.75.4.134/30 dev eth0   # ke Gendou
ip link set eth1 up; ip addr replace 10.75.4.57/29 dev eth1   # Switch-Terminal
ip link set eth2 up; ip addr replace 10.75.4.165/30 dev eth2   # ke Maya
ip link set eth3 up; ip addr replace 10.75.4.169/30 dev eth3   # ke Toji
