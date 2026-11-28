# Find open ports

Scan localhost and save the results:

```
nmap localhost -oN /root/scan.txt
cat /root/scan.txt
```

You should see at least one `open` port in the output.
