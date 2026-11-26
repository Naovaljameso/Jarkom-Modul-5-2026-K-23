# Soal 4: DNS di node yang nanti memasang paket / di-resolve namanya
echo "nameserver 8.8.8.8" > /etc/resolv.conf
# Uji (Armisael & Lilith):
ping -c2 -W2 8.8.8.8; ping -c2 -W2 deb.debian.org
# Counter rule NAT (Gendou):
iptables -t nat -L POSTROUTING -n -v
