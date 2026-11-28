# Privilege Escalation: Find & Fix

On a real **eJPT / OSCP** box, once you have a low-privilege foothold you hunt for ways to become root. The classic checks are:

- `find / -perm -4000 2>/dev/null` — **SUID** binaries that run as their owner (often root)
- `sudo -l` — commands you can run as root
- world-writable scripts that **root** executes (e.g. from cron)

This machine has been seeded with three such weaknesses. In an engagement you would *exploit* them to read `/root/flag.txt`; here you will **find each one and remediate it** — the skill a blue team and a hiring manager actually pay for. Each fix is auto-checked.
