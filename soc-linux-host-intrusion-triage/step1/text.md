# Find the rogue account

Attackers often add a user so they can return. Interactive accounts (those with a real shell) are listed in `/etc/passwd`. Find the one that does not belong and save its name:

```
grep -vE 'nologin|false' /etc/passwd
echo "<the suspicious username>" > /root/rogue_user
```

Hint: look for an account with an unusual UID (e.g. `1337`) and a `/bin/bash` shell.
