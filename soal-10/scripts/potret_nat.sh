#!/bin/sh
# Soal 10: potret rule NAT di Misato / Gendou. Jalankan: sh potret_nat.sh sebelum | sesudah | pulih
T=${1:-sebelum}
iptables-save -t nat > /root/s10_${T}_nat.txt
grep '^-A' /root/s10_${T}_nat.txt > /root/s10_rule_${T}.txt
# bandingkan: diff /root/s10_rule_sebelum.txt /root/s10_rule_${T}.txt
