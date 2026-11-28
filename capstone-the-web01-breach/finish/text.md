# Case closed

You worked a real intrusion from first alert to containment:

- **Entry:** web recon with sqlmap, then an SSH brute force that succeeded as `root` at 02:01:44 from **203.0.113.50**.
- **Persistence:** a rogue `support2` account and a cron reverse shell to **45.133.1.77 / evil-c2.ru**, plus a SUID backdoor at `/tmp/rootbash`.
- **Spread:** an RDP pivot to a Windows server from the same IP, creating `svc_backup2`.
- **Response:** a consolidated IOC list, and all three footholds contained.

That end-to-end flow — triage, scope across every data source, document IOCs, contain — is exactly what a SOC analyst does on a real incident. Nice work.
