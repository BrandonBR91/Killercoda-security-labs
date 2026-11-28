# Step 4 — Persistence: the account

Once in, attackers make sure they can get back. The first place to check: did they add a user?

**Task:** Find the account the attacker created on this host and record its name:

```plain
echo "<username>" > /root/ioc_rogue_user
```

<details><summary>💡 Hint</summary>

Real login accounts have a shell (not `nologin`/`false`) and a UID of 1000+. One of them doesn't belong. (`auth.log` also recorded the `useradd`.)

</details>

<details><summary>✅ Show solution</summary>

```plain
grep -vE 'nologin|false' /etc/passwd
grep useradd /var/log/auth.log
echo "support2" > /root/ioc_rogue_user
```

</details>
