# Soal 8: uji dari Lilith
for t in "10.75.3.194 80" "10.75.4.106 80" "10.75.4.106 8080"; do echo "== $t"; nc -w 3 $t </dev/null; echo "exit=$?"; done
# Port yang tidak dilayani (22): harus langsung gagal, jam sebelum = sesudah
for ip in 10.75.3.194 10.75.4.106; do echo "== $ip port 22"; date +%T; nc -w 3 $ip 22 </dev/null; echo "exit=$?"; date +%T; done
