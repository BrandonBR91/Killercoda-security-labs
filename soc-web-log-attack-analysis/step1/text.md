# Count the visitors

How many **unique IP addresses** appear in the log? The IP is the first field on every line.

```
cut -d' ' -f1 /var/log/nginx/access.log | sort -u
cut -d' ' -f1 /var/log/nginx/access.log | sort -u | wc -l
```

Save the count:

```
cut -d' ' -f1 /var/log/nginx/access.log | sort -u | wc -l > /root/unique_ips
```
