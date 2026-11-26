#!/bin/sh
n=$(hostname | tr A-Z a-z)
echo "== HAPUS rule dan rute"
iptables -P INPUT ACCEPT; iptables -F; iptables -X; iptables -t nat -F; iptables -t nat -X
ip route del default 2>/dev/null
echo "setelah hapus : filter=$(iptables -S | wc -l) nat=$(iptables -t nat -S | wc -l) rute=$(ip route | wc -l)"
echo "== PULIHKAN"
iptables-restore < /root/$n.rules
bash /root/$n.sh >/dev/null 2>&1
echo "setelah pulih : filter=$(iptables -S | wc -l) nat=$(iptables -t nat -S | wc -l) rute=$(ip route | wc -l)"
