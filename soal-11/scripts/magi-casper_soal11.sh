#!/bin/sh
# Soal 11: tolak semua ping MASUK ke Casper, layanan TCP 5000 tetap hidup
iptables -C INPUT -p icmp --icmp-type echo-request -j DROP 2>/dev/null || \
    iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
pkill -f magi-casper_listener5000 2>/dev/null
nohup sh /root/magi-casper_listener5000.sh >/dev/null 2>&1 &
