#!/bin/sh
# Soal 3: rute di Gendou menuju cabang Orang B (ditambahkan ke /root/gendou.sh)
# Cabang Yui (10.75.4.110)
ip route replace 10.75.0.0/23 via 10.75.4.110     # Switch-Quarters
ip route replace 10.75.3.0/25 via 10.75.4.110     # Switch-Hangar
ip route replace 10.75.4.0/27 via 10.75.4.110     # Switch-Garden
ip route replace 10.75.4.32/28 via 10.75.4.110    # Switch-Dock
ip route replace 10.75.4.136/29 via 10.75.4.110   # ringkasan link Yui-Mari + Yui-Rei
ip route replace 10.75.4.144/30 via 10.75.4.110   # link Yui-Shinji
# Cabang Hikari (10.75.4.114)
ip route replace 10.75.2.0/24 via 10.75.4.114     # Switch-Comm
ip route replace 10.75.3.224/27 via 10.75.4.114   # Switch-Relay
ip route replace 10.75.4.148/30 via 10.75.4.114   # link Hikari-Kaworu
# Cabang Fuyutsuki (10.75.4.134)
ip route replace 10.75.3.192/27 via 10.75.4.134   # Switch-Medic
ip route replace 10.75.4.56/29 via 10.75.4.134    # Switch-Terminal (MAGI)
ip route replace 10.75.4.72/29 via 10.75.4.134    # Switch-Dogma
ip route replace 10.75.4.164/30 via 10.75.4.134   # link Fuyutsuki-Maya
ip route replace 10.75.4.168/30 via 10.75.4.134   # link Fuyutsuki-Toji
