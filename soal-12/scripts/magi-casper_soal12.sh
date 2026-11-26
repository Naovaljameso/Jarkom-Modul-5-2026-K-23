#!/bin/sh
# Soal 12: perbaiki hasil break_fw.sh tanpa membatalkan hardening (INPUT tetap DROP)
# Penyebab 1: DNS keluar diblokir -> hapus rule-nya
iptables -D OUTPUT -p udp --dport 53 -j DROP 2>/dev/null
# Penyebab 2 & 3: balasan koneksi milik Casper ikut dibuang -> izinkan ESTABLISHED,RELATED di atas rule ICMP
iptables -C INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || \
    iptables -I INPUT 2 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
# Penyebab 4: layanan TCP 5000 tidak diizinkan masuk -> izinkan
iptables -C INPUT -p tcp --dport 5000 -j ACCEPT 2>/dev/null || \
    iptables -A INPUT -p tcp --dport 5000 -j ACCEPT
