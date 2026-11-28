#!/bin/bash
# Backdoor gone (or de-SUID'd), cron removed, rogue account locked or deleted.
[ ! -u /tmp/rootbash ] || exit 1
[ ! -f /etc/cron.d/apache-maint ] || exit 1
if id support2 >/dev/null 2>&1; then
  passwd -S support2 2>/dev/null | grep -q ' L ' || exit 1
fi
exit 0
