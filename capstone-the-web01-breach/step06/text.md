# Step 6 — The backdoor

Attackers also leave a fast path back to root. A SUID-root binary runs as root for anyone who launches it.

**Task:** Find the SUID root backdoor hiding in `/tmp` and record its full path:

```plain
echo "<full path>" > /root/ioc_backdoor
```

<details><summary>💡 Hint</summary>

Search for files with the SUID bit set under `/tmp`.

</details>

<details><summary>✅ Show solution</summary>

```plain
find /tmp -perm -4000 -type f 2>/dev/null
echo "/tmp/rootbash" > /root/ioc_backdoor
```

</details>
