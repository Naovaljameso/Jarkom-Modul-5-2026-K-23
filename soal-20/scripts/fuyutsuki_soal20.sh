#!/bin/sh
echo "== HAPUS rule dan rute"
iptables -F; iptables -X; iptables -t nat -F; iptables -t nat -X
ip route del default 2>/dev/null; ip route del 10.75.3.192/27 2>/dev/null; ip route del 10.75.4.72/29 2>/dev/null
echo "setelah hapus : filter=$(iptables -S | wc -l) nat=$(iptables -t nat -S | wc -l) rute=$(ip route | wc -l)"
echo "== PULIHKAN"
iptables-restore < /root/fuyutsuki.rules
bash /root/fuyutsuki.sh >/dev/null 2>&1
echo "setelah pulih : filter=$(iptables -S | wc -l) nat=$(iptables -t nat -S | wc -l) rute=$(ip route | wc -l)"
