# Rank the brute force

Find the single IP address responsible for the **most** failed logins, then save it:

```
grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -nr | head
echo "<the top IP>" > /root/attacker_ip
```

Replace `<the top IP>` with the address at the top of the list.
