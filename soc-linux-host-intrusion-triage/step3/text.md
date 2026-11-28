# Find the SUID backdoor

A SUID-root binary runs as root no matter who launches it — an attacker's easy way back to root. Hunt for one hiding in `/tmp` and save its full path:

```
find /tmp -perm -4000 -type f 2>/dev/null
echo "<the full path>" > /root/suid_backdoor
```
