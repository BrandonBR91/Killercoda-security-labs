# The mismatched reply-to

A classic phishing tell: replies are redirected to a different domain than the `From`. Find the **Reply-To** domain and save it:

```
grep -i 'reply-to' /root/suspicious.eml
echo "<the reply-to domain>" > /root/reply_to
```
