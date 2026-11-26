#!/bin/bash
# Soal 7: pasang iptables dan netcat-traditional
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt-get update
apt-get install -y iptables netcat-traditional
update-alternatives --set nc /bin/nc.traditional
