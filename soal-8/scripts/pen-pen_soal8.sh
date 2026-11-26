#!/bin/sh
# Soal 8: layanan port 80 Pen-Pen, menjawab "Welcome to {hostname}"
pkill -f pen-pen_listener80 2>/dev/null
nohup sh /root/pen-pen_listener80.sh >/dev/null 2>&1 &
