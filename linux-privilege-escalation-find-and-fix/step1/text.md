# Rogue SUID binary

List SUID binaries and spot the one that should **not** be SUID:

```
find / -perm -4000 -type f 2>/dev/null
```

`/usr/bin/find` is SUID here — that lets any user run it as root (`find . -exec /bin/sh \; -quit` would spawn a root shell). Remove the SUID bit:

```
chmod u-s /usr/bin/find
```
