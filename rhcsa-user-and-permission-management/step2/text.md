# Groups & membership

Create a group named **secops** and add **analyst** to it as a secondary group.

```
groupadd secops
usermod -aG secops analyst
```

Verify the membership:

```
id -nG analyst
```

`secops` should appear in the list.
