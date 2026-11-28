# Windows Event Log Triage

Windows logs security activity by numeric **Event ID**. SOC analysts live by these:

| Event ID | Meaning |
|----------|---------|
| 4625 | Failed logon |
| 4624 | Successful logon |
| 4672 | Special privileges assigned (admin logon) |
| 4720 | A user account was created |
| 4688 | A new process was created |

A SIEM has exported Security events as JSON (one per line) to `/root/winsec.json`. Triage the incident.

```
head /root/winsec.json
jq . /root/winsec.json | head
```
