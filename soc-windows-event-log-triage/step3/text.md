# The new account

Persistence check: Event ID **4720** means a new account was created. Find the account the attacker added and record its name:

```
jq -r 'select(.EventID==4720) | .TargetUserName' /root/winsec.json
echo "<the new account>" > /root/created_account
```
