#!/bin/sh
while true; do nc -l -p $1 >> /tmp/balthasar$1.log; done
