# The brute-forced account

Count the **failed logons** (Event ID 4625) per account to find who was hammered:

```
jq -r 'select(.EventID==4625) | .TargetUserName' /root/winsec.json | sort | uniq -c | sort -nr
echo "<the targeted account>" > /root/bruteforced_account
```
