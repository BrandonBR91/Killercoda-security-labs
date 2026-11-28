# Spot the SQL injection

Another host is tampering with a query parameter and triggering **500** server errors — the signature of a SQL injection probe. Find the attacker's IP and save it:

```
grep -Ei "union|or-1=1|'1'='1" /var/log/nginx/access.log
echo "<that IP>" > /root/sqli_ip
```
