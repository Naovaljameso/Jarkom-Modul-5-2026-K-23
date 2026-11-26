#!/bin/sh
# Soal 8: port 80 -> "Welcome to {hostname}", port 8080 -> "syifa imutz"
pkill -f tokyo3-core_listener 2>/dev/null
nohup sh /root/tokyo3-core_listener80.sh >/dev/null 2>&1 &
nohup sh /root/tokyo3-core_listener8080.sh >/dev/null 2>&1 &
