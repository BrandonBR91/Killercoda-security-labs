# Who is being brute-forced?

Filter to failed logins only, then count them per user to find the target:

```
jq -r 'select(.action=="login_failed") | .user' /root/events.json | sort | uniq -c | sort -nr
echo "<the targeted user>" > /root/target_user
```
