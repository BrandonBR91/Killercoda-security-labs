# Symmetric encryption (AES)

AES is fast symmetric encryption — one shared key encrypts and decrypts. Encrypt the message, then decrypt it to a new file:

```
openssl enc -aes-256-cbc -pbkdf2 -salt -in /root/message.txt -out /root/message.enc -k 'Sup3rSecret'
openssl enc -aes-256-cbc -pbkdf2 -d -in /root/message.enc -out /root/message.dec -k 'Sup3rSecret'
```

Confirm the decrypted file matches the original:

```
diff /root/message.txt /root/message.dec && echo "match"
```
