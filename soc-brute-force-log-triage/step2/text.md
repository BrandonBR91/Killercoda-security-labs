# Did they get in?

A flood of failures is noise. A **success** after that flood is an incident. Find the account the attacker logged in to and save it:

```
grep "Accepted password" /var/log/auth.log
echo "<the username>" > /root/compromised_user
```
