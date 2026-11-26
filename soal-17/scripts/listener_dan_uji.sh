# Soal 17: listener port 9000
# Pen-Pen
: > /tmp/penpen9000.log; (while true; do nc -l -p 9000 >> /tmp/penpen9000.log; done) &
# Zeruel
: > /tmp/zeruel9000.log; (while true; do nc -l -p 9000 >> /tmp/zeruel9000.log; done) &

# Uji dari Casper (ke IP Zeruel)
echo "pesan rahasia dari Casper" | nc -v -w 3 10.75.4.82 9000; echo "exit=$?"
# Bukti di Fuyutsuki (langsung setelah uji, entri conntrack bertahan ~2 menit)
conntrack -L 2>/dev/null | grep 9000; iptables -t nat -L PREROUTING -n -v
# Pen-Pen menerima, Zeruel kosong
cat /tmp/penpen9000.log
cat /tmp/zeruel9000.log
