#!/bin/bash
# Seed three classic local privilege-escalation weaknesses for this authorized lab.
echo "FLAG{you-found-the-paths-to-root}" > /root/flag.txt
chmod 600 /root/flag.txt

# 1) Non-standard SUID bit on /usr/bin/find
chmod u+s /usr/bin/find

# 2) World-writable script that (pretend) runs from root's cron
cat > /usr/local/bin/healthcheck.sh <<'EOS'
#!/bin/bash
# pretend: runs from root cron every 5 minutes
echo "ok"
EOS
chmod 777 /usr/local/bin/healthcheck.sh

# 3) Dangerous sudo rule: anyone may run find as root with no password
echo 'ALL ALL=(root) NOPASSWD: /usr/bin/find' > /etc/sudoers.d/90-lab
chmod 440 /etc/sudoers.d/90-lab
