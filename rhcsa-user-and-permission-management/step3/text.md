# Grant admin via sudo

On Debian/Ubuntu, membership in the **sudo** group grants administrative rights (on RHEL it is the **wheel** group). Add **analyst** to `sudo`.

```
usermod -aG sudo analyst
```

Verify:

```
id -nG analyst
```
