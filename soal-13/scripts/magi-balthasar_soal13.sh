#!/bin/sh
# Soal 13: TCP 5000 & 5001 hanya untuk Casper + semua Pilot, lainnya ditolak seketika
for ip in 10.75.4.58 10.75.4.66 10.75.4.67 10.75.4.68 10.75.3.130; do
    iptables -C INPUT -p tcp -m multiport --dports 5000,5001 -s $ip -j ACCEPT 2>/dev/null || \
        iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -s $ip -j ACCEPT
done
iptables -C INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset 2>/dev/null || \
    iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
pkill -f magi-balthasar_listener 2>/dev/null
nohup sh /root/magi-balthasar_listener.sh 5000 >/dev/null 2>&1 &
nohup sh /root/magi-balthasar_listener.sh 5001 >/dev/null 2>&1 &
