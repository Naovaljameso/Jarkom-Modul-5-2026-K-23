# Soal 20: dijalankan di Fuyutsuki, Magi-Casper, Magi-Balthasar
# 1. simpan rule
iptables-save > /root/<nama>.rules
# 2-3. hapus lalu pulihkan, dua kali
sh /root/<nama>_soal20.sh      # putaran 1
sh /root/<nama>_soal20.sh      # putaran 2
