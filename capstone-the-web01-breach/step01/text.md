# Step 1 — Triage the alert

The alert that paged you: a flood of failed SSH logins on web01 overnight. Start where every intrusion investigation starts — who was knocking.

**Task:** Identify the IP address behind the **most** failed logins in `/var/log/auth.log`, and record it:

```plain
echo "<attacker IP>" > /root/ioc_attacker_ip
```

<details><summary>💡 Hint</summary>

Every failed line ends with the source IP. Pull that field out, then count and rank.

</details>

<details><summary>✅ Show solution</summary>

```plain
grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -nr | head
echo "203.0.113.50" > /root/ioc_attacker_ip
```

</details>
