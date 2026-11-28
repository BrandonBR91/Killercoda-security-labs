# Service & version detection

Add version detection (`-sV`) against the web port and save it:

```
nmap -sV -p 8080 localhost -oN /root/scan_sv.txt
cat /root/scan_sv.txt
```

`-sV` probes the port to identify the service and, where possible, its version.
