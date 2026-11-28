#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null 2>&1 || true
apt-get install -y jq >/dev/null 2>&1 || true
mkdir -p /root
: > /root/events.json
for i in $(seq 1 23); do
  echo "{\"ts\":\"2026-11-25T01:$(printf %02d $i):00Z\",\"action\":\"login_failed\",\"user\":\"root\",\"src_ip\":\"203.0.113.50\"}" >> /root/events.json
done
for i in $(seq 1 5); do
  echo "{\"ts\":\"2026-11-25T01:$(printf %02d $i):30Z\",\"action\":\"login_failed\",\"user\":\"admin\",\"src_ip\":\"198.51.100.7\"}" >> /root/events.json
done
echo '{"ts":"2026-11-25T00:50:00Z","action":"login_success","user":"alice","src_ip":"10.0.0.5"}' >> /root/events.json
echo '{"ts":"2026-11-25T00:55:00Z","action":"file_read","user":"alice","src_ip":"10.0.0.5"}' >> /root/events.json
echo '{"ts":"2026-11-25T02:01:00Z","action":"login_success","user":"root","src_ip":"203.0.113.50"}' >> /root/events.json

# Tell the foreground script setup is finished.
touch /tmp/.lab-ready
