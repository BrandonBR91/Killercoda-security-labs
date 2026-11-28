# Step 10 — Contain & remediate

Investigation done. Now kick the attacker out. Neutralise all three footholds you found.

**Task:** 1) remove the SUID backdoor, 2) remove the cron persistence, and 3) lock (or delete) the rogue `support2` account.

<details><summary>💡 Hint</summary>

`rm` the backdoor and the cron file. Lock an account with `passwd -l <user>` (or remove it entirely with `userdel`).

</details>

<details><summary>✅ Show solution</summary>

```plain
rm -f /tmp/rootbash
rm -f /etc/cron.d/apache-maint
passwd -l support2
```

</details>
