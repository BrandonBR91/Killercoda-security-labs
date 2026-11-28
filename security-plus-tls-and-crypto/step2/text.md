# Integrity with hashing

A hash is a one-way fingerprint — change one byte of the input and the whole digest changes. Compute the SHA-256 of the sample file and save just the digest:

```
sha256sum /root/message.txt | awk '{print $1}' > /root/message.sha256
```

Try it: edit one character of `/root/message.txt`, re-run `sha256sum`, and watch the entire hash change. (Change it back, or re-create the file, before checking.)
