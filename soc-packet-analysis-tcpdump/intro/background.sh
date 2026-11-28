#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null 2>&1 || true
apt-get install -y tcpdump tshark python3-scapy >/dev/null 2>&1 || true
mkdir -p /root
# Build a small capture (no live traffic is sent; packets are written straight to a pcap).
python3 - <<'PY' 2>/dev/null || true
from scapy.all import Ether, IP, TCP, UDP, DNS, DNSQR, Raw, wrpcap
pkts = []
def ftp(payload):
    return Ether()/IP(src="10.0.0.5", dst="192.0.2.10")/TCP(sport=40000, dport=21)/Raw(load=payload)
pkts += [ftp("USER analyst\r\n"), ftp("PASS Spring2026!\r\n")]
pkts.append(Ether()/IP(src="10.0.0.5", dst="8.8.8.8")/UDP(sport=50000, dport=53)/DNS(rd=1, qd=DNSQR(qname="evil-c2.ru")))
pkts.append(Ether()/IP(src="10.0.0.5", dst="45.133.1.77")/TCP(sport=40002, dport=80)/Raw(load="GET /gate.php HTTP/1.1\r\nHost: evil-c2.ru\r\nUser-Agent: Mozilla/5.0\r\n\r\n"))
pkts.append(Ether()/IP(src="10.0.0.5", dst="93.184.216.34")/TCP(sport=40001, dport=80)/Raw(load="GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"))
wrpcap("/root/capture.pcap", pkts)
PY

# Tell the foreground script setup is finished.
touch /tmp/.lab-ready
