# Name the insecure protocol

The password leaked because it travelled over an unencrypted protocol. Which **protocol** (or its **port number**) carried those cleartext credentials?

```
tcpdump -r /root/capture.pcap -nn | head
echo "<protocol or port>" > /root/insecure_proto
```

Hint: it is the classic file-transfer protocol on port 21 — and the secure replacement is SFTP/FTPS.
