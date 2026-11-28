# Step 7 — Network confirmation

The cron job calls out to an IP — but malware usually resolves a **domain** first. A packet capture from the host is at `/root/capture.pcap`. Confirm the beacon.

**Task:** Find the C2 **domain** the implant beaconed to, and record it:

```plain
echo "<domain>" > /root/ioc_c2_domain
```

<details><summary>💡 Hint</summary>

The capture has a DNS lookup and an HTTP request to the same domain. `tshark` decodes it cleanly; `strings` shows the HTTP `Host:` header.

</details>

<details><summary>✅ Show solution</summary>

```plain
tshark -r /root/capture.pcap -Y http -T fields -e http.host 2>/dev/null
strings /root/capture.pcap | grep -i host:
echo "evil-c2.ru" > /root/ioc_c2_domain
```

</details>
