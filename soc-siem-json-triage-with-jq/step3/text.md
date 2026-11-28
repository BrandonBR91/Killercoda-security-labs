# Trace the breach

After all those failures, did the attacker get in? Find the **successful** login for the brute-forced user and record the source IP it came from:

```
jq -r 'select(.action=="login_success" and .user=="root") | .src_ip' /root/events.json
echo "<the source IP>" > /root/attacker_ip
```
