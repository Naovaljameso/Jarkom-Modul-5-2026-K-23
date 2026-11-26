#!/bin/sh
while true; do echo "Welcome to $(hostname)" | nc -l -p 80; done
