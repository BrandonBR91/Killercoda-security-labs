# Step 3 — How they got in first

Before the SSH attack, the same actor was poking at the website. The web server log will show how they mapped it — and leave a fingerprint.

**Task:** In `/var/log/nginx/access.log`, identify the **automated tool** the attacker used (it's in the User-Agent), and record it:

```plain
echo "<tool name>" > /root/web_tool
```

<details><summary>💡 Hint</summary>

Look at the requests triggering `500` errors on the `/products` endpoint — classic SQL-injection probing — and read the last quoted field.

</details>

<details><summary>✅ Show solution</summary>

```plain
grep -Ei "union|or-1=1" /var/log/nginx/access.log
echo "sqlmap" > /root/web_tool
```

</details>
