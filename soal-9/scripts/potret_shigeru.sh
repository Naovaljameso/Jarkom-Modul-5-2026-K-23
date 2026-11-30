#!/bin/sh
# Soal 9: potret kondisi Shigeru. Jalankan: sh potret_shigeru.sh sebelum | sesudah | pulih
T=${1:-sebelum}
ip -br a > /root/s9_${T}_ip.txt
ip route show table all > /root/s9_${T}_route.txt
ip rule > /root/s9_${T}_rule.txt
iptables-save > /root/s9_${T}_iptables.txt
for f in /proc/sys/net/ipv4/ip_forward /proc/sys/net/ipv4/conf/*/rp_filter; do echo "$f=$(cat $f)"; done > /root/s9_${T}_sysctl.txt
# bandingkan: for x in ip route rule iptables sysctl; do echo "===== $x"; diff /root/s9_sebelum_$x.txt /root/s9_${T}_$x.txt; done
