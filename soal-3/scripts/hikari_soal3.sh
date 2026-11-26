#!/bin/bash
# Soal 3: rute statis Hikari
ip route replace default via 10.75.4.113   # default ke atas
ip route replace 10.75.3.224/27 via 10.75.4.150   # Switch-Relay lewat Kaworu
