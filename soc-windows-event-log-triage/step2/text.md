# The successful logon

After the storm of 4625s, was there a **successful logon (4624)** for that account? Find it and record the source IP:

```
jq -r 'select(.EventID==4624) | "\(.TargetUserName) \(.IpAddress) LogonType=\(.LogonType)"' /root/winsec.json
echo "<the source IP>" > /root/logon_ip
```

(A `LogonType` of 10 is a Remote Interactive / RDP logon — worth noting.)
