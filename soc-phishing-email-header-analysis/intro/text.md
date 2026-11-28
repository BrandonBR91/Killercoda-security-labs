# Phishing Email Header Analysis

A user reported a suspicious email. You have the raw message at `/root/suspicious.eml`. The visible **From** says *PayPal* — but email headers are easy to fake and hard to hide completely. Read the headers and prove it is a phish.

Open it and study the top (header) section:

```
cat /root/suspicious.eml
grep -iE 'return-path|received|authentication-results|from:|reply-to' /root/suspicious.eml
```
