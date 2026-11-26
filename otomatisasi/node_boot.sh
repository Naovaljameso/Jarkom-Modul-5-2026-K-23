# Ditambahkan ke /etc/network/interfaces (di bagian eth0) pada node yang punya rule/listener:
#     up setsid sh /root/<node>_boot.sh >/dev/null 2>&1 &
# Isi /root/<node>_boot.sh:

# Pen-Pen
sh /root/pen-pen_soal8.sh
sh /root/pen-pen_soal14.sh
# Tokyo3-Core
sh /root/tokyo3-core_soal8.sh
# Magi-Balthasar
sh /root/magi-balthasar_soal13.sh
# Magi-Casper
iptables-restore < /root/magi-casper.rules
sh /root/magi-casper_listener5000.sh &
