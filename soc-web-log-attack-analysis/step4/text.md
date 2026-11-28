# Name the tool

Attackers often forget to change their **User-Agent**. Look at the requests from the SQL-injection IP and record the automated tool it reveals (the last quoted field on the line):

```
grep "203.0.113.77" /var/log/nginx/access.log
echo "<the tool name>" > /root/sqli_tool
```
