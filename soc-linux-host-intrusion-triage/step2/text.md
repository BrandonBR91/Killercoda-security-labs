# Persistence & C2

Scheduled jobs are a favorite persistence spot. Inspect the cron drop-in directory, find the malicious job, and read the **command-and-control (C2) IP** the reverse shell connects back to:

```
cat /etc/cron.d/*
echo "<the C2 IP>" > /root/c2_ip
```

Look for a line that pipes `bash -i` to `/dev/tcp/<ip>/<port>`.
