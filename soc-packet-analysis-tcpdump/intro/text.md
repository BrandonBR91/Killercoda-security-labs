# Packet Analysis with tcpdump

A capture file is waiting at `/root/capture.pcap`. Someone on the network used an insecure protocol and leaked a credential, and a host made a suspicious DNS lookup. Your job is to find both.

Two ways to read a capture:

```
tcpdump -r /root/capture.pcap -nn        # summary of every packet
strings /root/capture.pcap               # quick peek at ASCII payloads
```

For field-level analysis, `tshark` (the command-line Wireshark) is the pro tool:

```
tshark -r /root/capture.pcap
```

> If a tool is missing, install it: `apt-get install -y tcpdump tshark`
