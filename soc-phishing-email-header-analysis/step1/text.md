# The real sender

The display `From:` is `service@paypal.com`, but the **Return-Path** (envelope sender) reveals who really sent it. Find the real sending **domain** and save it:

```
grep -i 'return-path' /root/suspicious.eml
echo "<the real domain>" > /root/real_sender
```
