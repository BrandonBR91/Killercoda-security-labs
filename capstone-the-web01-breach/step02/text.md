# Step 2 — Confirm the breach

Hundreds of failures are just noise — unless one of them **succeeded**. Find out if the attacker actually got in, and pin the moment.

**Task:** Find the single successful (`Accepted`) SSH login and record its timestamp (HH:MM:SS):

```plain
echo "<HH:MM:SS>" > /root/breach_time
```

<details><summary>💡 Hint</summary>

Filter `auth.log` for `Accepted`. The time is the third field on the line.

</details>

<details><summary>✅ Show solution</summary>

```plain
grep "Accepted" /var/log/auth.log
echo "02:01:44" > /root/breach_time
```

</details>
