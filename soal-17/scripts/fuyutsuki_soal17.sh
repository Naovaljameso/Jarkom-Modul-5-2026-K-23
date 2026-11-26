#!/bin/sh
# Soal 17: koneksi TCP Casper -> Zeruel dialihkan diam-diam ke Pen-Pen. Ping tidak dialihkan.
command -v conntrack >/dev/null || { echo "nameserver 8.8.8.8" > /etc/resolv.conf; apk add conntrack-tools >/dev/null 2>&1; }
iptables -t nat -C PREROUTING -s 10.75.4.58 -d 10.75.4.82 -p tcp -j DNAT --to-destination 10.75.3.194 2>/dev/null || \
    iptables -t nat -A PREROUTING -s 10.75.4.58 -d 10.75.4.82 -p tcp -j DNAT --to-destination 10.75.3.194
