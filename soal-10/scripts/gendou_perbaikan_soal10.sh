#!/bin/sh
# Soal 10: hapus RETURN yang melompati MASQUERADE untuk Cage di Gendou
iptables -t nat -D POSTROUTING -s 10.75.4.64/29 -o eth0 -j RETURN 2>/dev/null
