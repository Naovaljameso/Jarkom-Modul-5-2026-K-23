#!/bin/sh
# Soal 10: hapus SNAT palsu dari Cage di Misato
iptables -t nat -D POSTROUTING -s 10.75.4.64/29 ! -d 10.75.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1 2>/dev/null
