#!/bin/bash
# Soal 7: pasang iptables + netcat-traditional (hanya kalau belum terpasang)
# Soal 20: memulihkan rute node ini
echo "nameserver 8.8.8.8" > /etc/resolv.conf
ip route replace default via 10.75.4.57
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional; }
update-alternatives --set nc /bin/nc.traditional >/dev/null
