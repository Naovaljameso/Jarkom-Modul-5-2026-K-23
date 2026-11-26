# Soal 3: IP sementara untuk node uji (dijalankan di console masing-masing node)
# Lilith
ip link set eth0 up; ip addr replace 10.75.4.74/29 dev eth0; ip route replace default via 10.75.4.73
# Comm-Net
ip link set eth0 up; ip addr replace 10.75.2.2/24 dev eth0; ip route replace default via 10.75.2.1
# Sachiel
ip link set eth0 up; ip addr replace 10.75.3.130/26 dev eth0; ip route replace default via 10.75.3.129
# Armisael
ip link set eth0 up; ip addr replace 10.75.4.83/29 dev eth0; ip route replace default via 10.75.4.81
