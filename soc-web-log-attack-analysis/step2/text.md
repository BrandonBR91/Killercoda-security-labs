# Catch the scanner

One host is crawling for hidden pages — lots of **404 Not Found** responses in a short time. Find the IP responsible for the most 404s and save it:

```
awk '$9==404 {print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -nr
echo "<that IP>" > /root/scanner_ip
```
