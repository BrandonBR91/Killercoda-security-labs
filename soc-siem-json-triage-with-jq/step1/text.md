# Break down the events

Which **action** appears most? Pull the `.action` field from every event and tally it:

```
jq -r '.action' /root/events.json | sort | uniq -c | sort -nr
```

Save the most common action:

```
echo "<the top action>" > /root/top_action
```
