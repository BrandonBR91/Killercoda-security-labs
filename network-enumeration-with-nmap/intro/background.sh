#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null 2>&1 || true
apt-get install -y nmap >/dev/null 2>&1 || true
# Start a small web service to enumerate (your own machine, authorized).
nohup python3 -m http.server 8080 >/dev/null 2>&1 &
mkdir -p /root

# Tell the foreground script setup is finished.
touch /tmp/.lab-ready
