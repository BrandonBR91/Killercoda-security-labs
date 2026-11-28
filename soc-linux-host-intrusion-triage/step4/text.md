# Remediate

Containment time. Neutralise the SUID backdoor you found — either remove the file or strip its SUID bit:

```
rm -f /tmp/rootbash
# (or, to keep it for evidence:  chmod -s /tmp/rootbash )
```

In a real incident you would also disable the rogue account and remove the cron job — good habits to practice here too.
