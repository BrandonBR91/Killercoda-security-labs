#!/bin/bash
# Seed a realistic SSH brute-force incident into the auth log.
L=/var/log/auth.log
: > "$L"
for i in $(seq 1 23); do
  echo "Nov 25 01:$(printf %02d $((10+i%40))):$(printf %02d $(((i*7)%60))) srv sshd[$((2200+i))]: Failed password for root from 203.0.113.50 port $((40000+i*13)) ssh2" >> "$L"
done
for i in $(seq 1 9); do
  echo "Nov 25 01:$(printf %02d $((20+i))):$(printf %02d $(((i*11)%60))) srv sshd[$((2300+i))]: Failed password for admin from 198.51.100.7 port $((41000+i*7)) ssh2" >> "$L"
done
for i in $(seq 1 4); do
  echo "Nov 25 01:$(printf %02d $((30+i))):0$i srv sshd[$((2400+i))]: Failed password for root from 192.0.2.88 port $((42000+i*5)) ssh2" >> "$L"
done
echo "Nov 25 02:01:44 srv sshd[2299]: Accepted password for root from 203.0.113.50 port 51515 ssh2" >> "$L"
echo "Nov 25 02:02:10 srv sudo:   root : TTY=pts/1 ; PWD=/root ; USER=root ; COMMAND=/usr/sbin/useradd support2" >> "$L"
mkdir -p /root
