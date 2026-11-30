#!/bin/sh
# Soal 9: perbaikan sabotase break_routing.sh di Shigeru
echo 1 > /proc/sys/net/ipv4/ip_forward                    # 1. nyalakan lagi IP forwarding
ip route replace default via 10.75.4.129 dev eth0         # 2. default kembali ke Gendou
ip route del blackhole 10.75.4.72/29 2>/dev/null          # 3. hapus blackhole Switch-Dogma
ip rule del iif eth1 lookup 100 priority 90 2>/dev/null   # 4a. hapus policy routing dari eth1
ip route flush table 100 2>/dev/null                      # 4b. kosongkan tabel 100
