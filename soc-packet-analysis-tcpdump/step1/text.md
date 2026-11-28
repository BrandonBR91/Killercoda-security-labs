# Recover the cleartext password

FTP (port 21) sends the username and password in **clear text** — anyone capturing traffic can read them. Pull the credentials out of the capture and save the password:

```
strings /root/capture.pcap | grep -Ei 'USER|PASS'
```

Record just the password:

```
echo "<the password>" > /root/ftp_password
```
