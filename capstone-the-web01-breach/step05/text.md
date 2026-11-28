# Step 5 — Persistence: the C2

A new account isn't the only way back in. Scheduled jobs are a favorite. Find the malicious one and the address it calls home to.

**Task:** Find the cron persistence and record the **command-and-control (C2) IP** its reverse shell connects to:

```plain
echo "<C2 IP>" > /root/ioc_c2_ip
```

<details><summary>💡 Hint</summary>

Check the cron drop-in directory. Look for a job that pipes `bash -i` to `/dev/tcp/<ip>/<port>`.

</details>

<details><summary>✅ Show solution</summary>

```plain
cat /etc/cron.d/*
echo "45.133.1.77" > /root/ioc_c2_ip
```

</details>
