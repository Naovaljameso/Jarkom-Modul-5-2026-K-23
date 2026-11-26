#!/bin/bash
# Soal 3: rute statis Fuyutsuki
ip route replace default via 10.75.4.133   # default ke atas
ip route replace 10.75.3.192/27 via 10.75.4.166   # Switch-Medic lewat Maya
ip route replace 10.75.4.72/29 via 10.75.4.170   # Switch-Dogma lewat Toji
