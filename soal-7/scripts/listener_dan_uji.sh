# Soal 7: listener sesuai port di glosarium
# Magi-Casper
nc -l -p 5000 > /tmp/p5000.txt &
# Magi-Balthasar
nc -l -p 5000 > /tmp/p5000.txt &
nc -l -p 5001 > /tmp/p5001.txt &
# Magi-Melchior
nc -l -p 5000 > /tmp/p5000.txt &

# Uji dari Lilith
echo "halo Casper dari Lilith" | nc -w 3 10.75.4.58 5000; echo "exit=$?"
echo "halo Balthasar 5000 dari Lilith" | nc -w 3 10.75.4.59 5000; echo "exit=$?"
echo "halo Balthasar 5001 dari Lilith" | nc -w 3 10.75.4.59 5001; echo "exit=$?"
echo "halo Melchior dari Lilith" | nc -w 3 10.75.4.60 5000; echo "exit=$?"

# Tampilkan pesan di tiap MAGI
cat /tmp/p5000.txt          # Casper, Melchior
cat /tmp/p5000.txt /tmp/p5001.txt   # Balthasar
