#!/bin/sh
# Soal 3: meringkas rute cabang A di Gendou (subnet yang bisa digabung tepat menjadi satu CIDR)
#   10.75.4.152/30 + 10.75.4.156/30 (link Asuka-Kensuke, Asuka-Ritsuko) -> 10.75.4.152/29
#   10.75.4.80/29  + 10.75.4.88/29  (Switch-Monolith, Switch-Radar)       -> 10.75.4.80/28
sed -i 's#^ip route replace 10.75.4.152/30 via 10.75.4.118#ip route replace 10.75.4.152/29 via 10.75.4.118#; /^ip route replace 10.75.4.156\/30/d; s#^ip route replace 10.75.4.80/29 via 10.75.4.130#ip route replace 10.75.4.80/28 via 10.75.4.130#; /^ip route replace 10.75.4.88\/29/d' /root/gendou.sh
ip route del 10.75.4.152/30; ip route del 10.75.4.156/30; ip route del 10.75.4.80/29; ip route del 10.75.4.88/29
sh /root/gendou.sh
