# Key & certificate

Generate a 2048-bit RSA private key and a matching self-signed X.509 certificate (this is exactly what a web server presents for HTTPS):

```
openssl req -x509 -newkey rsa:2048 -nodes \
  -keyout /root/lab.key -out /root/lab.crt \
  -days 365 -subj "/CN=lab.local"
```

Inspect what you created:

```
openssl x509 -in /root/lab.crt -noout -subject -dates
```
