# World-writable root script

Find the world-writable script that root runs:

```
ls -l /usr/local/bin/healthcheck.sh
```

It is mode `777`, so any user could edit it and have their commands run as root. Lock it down to root-owned, `755`:

```
chown root:root /usr/local/bin/healthcheck.sh
chmod 755 /usr/local/bin/healthcheck.sh
```
