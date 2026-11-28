# Find the C2 domain

Malware often "phones home" — resolving an attacker-controlled domain and then beaconing to it over HTTP. The capture holds both a DNS query and an HTTP request to the same suspicious domain. Find it and record it:

```
# decode it properly with tshark:
tshark -r /root/capture.pcap -Y dns  -T fields -e dns.qry.name 2>/dev/null
tshark -r /root/capture.pcap -Y http -T fields -e http.host 2>/dev/null
# or the quick way — the HTTP Host header is readable ASCII:
strings /root/capture.pcap | grep -Ei 'host:|\.(ru|xyz|top|tk)'
echo "<the domain>" > /root/c2_domain
```
