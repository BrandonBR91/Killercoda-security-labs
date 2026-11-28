# Step 8 — The Windows pivot

The attacker didn't stop at web01. SIEM exported Windows Security events to `/root/winsec.json` — one JSON object per line. They logged in to a Windows server and created an account there too.

**Task:** Find the **new Windows account** the attacker created (Event ID **4720**) and record it. (While you're there, note that the RDP logon — Event **4624**, LogonType 10 — came from the same attacker IP you already have.)

```plain
echo "<new Windows account>" > /root/ioc_win_account
```

<details><summary>💡 Hint</summary>

Filter the events to `EventID == 4720` and read `.TargetUserName`.

</details>

<details><summary>✅ Show solution</summary>

```plain
jq -r 'select(.EventID==4624) | "RDP from \(.IpAddress)"' /root/winsec.json
jq -r 'select(.EventID==4720) | .TargetUserName' /root/winsec.json
echo "svc_backup2" > /root/ioc_win_account
```

</details>
