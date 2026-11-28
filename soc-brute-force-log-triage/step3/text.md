# Find the persistence

Right after getting in, the attacker ran one command as root to plant a way back in. Find the account they created and save its name:

```
tail -n 3 /var/log/auth.log
echo "<the new account>" > /root/persistence_account
```

Look at the `COMMAND=` field on the `useradd` line.
