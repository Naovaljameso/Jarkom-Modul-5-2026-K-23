#!/bin/sh
# ===== Soal 14: jadwal Pen-Pen (jam ditulis dalam UTC = WIB - 7) =====
PILOT_START=01:00                  # 08.00 WIB
PILOT_STOP=09:00                   # 16.00 WIB
PILOT_DAYS=Mon,Tue,Wed,Thu,Fri     # Senin - Jumat
STAF_START=10:00                   # 17.00 WIB
STAF_STOP=16:00                    # 23.00 WIB

PILOT="10.75.4.66 10.75.4.67 10.75.4.68 10.75.3.130"   # Unit-01, Unit-02, Unit-00, Sachiel
STAF="10.75.4.74 10.75.4.75"                           # Lilith, Adam
TERDUGA="10.75.4.50 10.75.4.51 10.75.4.102"            # Entry-Plug, Dummy-Plug, Spy

# Chain khusus jadwal Pen-Pen, dikosongkan lalu diisi ulang setiap script dijalankan
iptables -N PENPEN 2>/dev/null
iptables -F PENPEN
# Hanya ping masuk dan TCP 80 yang dicek jadwalnya
iptables -C INPUT -p icmp --icmp-type echo-request -j PENPEN 2>/dev/null || iptables -I INPUT 1 -p icmp --icmp-type echo-request -j PENPEN
iptables -C INPUT -p tcp --dport 80 -j PENPEN 2>/dev/null || iptables -I INPUT 2 -p tcp --dport 80 -j PENPEN

for ip in $TERDUGA; do iptables -A PENPEN -s $ip -j DROP; done
for ip in $PILOT; do
    iptables -A PENPEN -s $ip -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
    iptables -A PENPEN -s $ip -j DROP
done
for ip in $STAF; do
    iptables -A PENPEN -s $ip -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
    iptables -A PENPEN -s $ip -j DROP
done
