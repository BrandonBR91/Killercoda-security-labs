# SPF verdict

SPF tells you whether the sending server was authorised to send for that domain. Check the `Authentication-Results` header and record the **SPF result** (pass or fail):

```
grep -i 'authentication-results' /root/suspicious.eml
echo "<pass or fail>" > /root/spf_result
```
