# Originating IP

`Received:` headers trace the path the mail took, bottom (oldest) to top. Find the IP address the message **originated** from and save it:

```
grep -i 'received' /root/suspicious.eml
echo "<the originating IP>" > /root/origin_ip
```
