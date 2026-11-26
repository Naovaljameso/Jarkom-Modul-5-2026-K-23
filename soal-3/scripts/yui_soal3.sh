#!/bin/bash
# Soal 3: rute statis Yui
ip route replace default via 10.75.4.109   # default ke atas
ip route replace 10.75.4.32/28 via 10.75.4.138   # Switch-Dock lewat Mari
ip route replace 10.75.0.0/23 via 10.75.4.142   # Switch-Quarters lewat Rei
ip route replace 10.75.4.0/27 via 10.75.4.146   # Switch-Garden lewat Shinji
