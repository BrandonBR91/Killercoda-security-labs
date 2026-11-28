# Brute-Force Log Triage

Overnight, `/var/log/auth.log` filled with SSH login failures. You are the SOC analyst on shift. Work the incident with the standard log one-liners, and record each finding in the file the step asks for — the lab checks your answer.

The workhorse pipeline you will reuse:

```
grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -nr
```
