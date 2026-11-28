# Security Training Labs

Hey, I'm **Brandon**. 👋

I'm studying cybersecurity, and it's been a long journey to get here. Bootcamps tend to rush through everything, so I've done a lot of my real learning on TryHackMe and Hack The Box. Somewhere along the way I realized the best way to prove what I know is to build things, not just list courses. So I made this project.

These are hands-on labs based on real-world scenarios. Each one spins up a real Linux machine in your browser, drops you into a situation (a brute-force attack, a planted backdoor, a phishing email), and checks your work as you go. I built them so employers can see what I've learned by doing it, and so I could sharpen those skills while building them.

This is my career path, and I'm all in on it. If you're on your own journey into security, I hope something in here helps you too.

They run on [Killercoda](https://killercoda.com), which hosts the VM in the cloud, so even a laptop that can't run VirtualBox can do all of these.

**📄 Browse all the labs:** https://brandonbr91.github.io/Killercoda-security-labs/ — a clean catalog of everything below

## What's in here

11 labs, about 15–20 minutes each.

### The fundamentals

| Lab | Level | What you do |
|-----|-------|-------------|
| **RHCSA: User & Permission Management** | Beginner | Create users and groups, grant sudo, build a setgid team share |
| **Security+: TLS, Certificates & Crypto** | Beginner | Make an RSA key + cert with OpenSSL, hash for integrity, encrypt/decrypt with AES |
| **Network Enumeration with nmap** | Beginner | Scan a host, do version detection, figure out what's running |
| **Linux Privilege Escalation: Find & Fix** | Intermediate | Track down a SUID binary, a sudo misconfig, and a writable root cron job — then fix them |

### SOC analyst track

This is the part I care about most. Seven labs that walk through the data a SOC analyst actually stares at all day — system logs, web logs, endpoints, SIEM data, packet captures, phishing emails, and Windows events.

| Lab | Level | What you do |
|-----|-------|-------------|
| **Brute-Force Log Triage** | Beginner | Work an SSH attack out of `auth.log` — rank the attacker, confirm the breach, find the account they planted |
| **Web Server Log Attack Analysis** | Beginner | Pull a scanner, a SQL injection, and the attacker's tool out of an nginx access log |
| **Linux Host Intrusion Triage** | Intermediate | Hunt a rogue user, cron persistence + its C2 address, and a SUID backdoor, then contain it |
| **SIEM JSON Log Triage with jq** | Intermediate | Slice structured JSON events with `jq` to find the brute-forced account and trace the breach |
| **Packet Analysis with tcpdump** | Intermediate | Pull a cleartext password and a C2 domain out of a packet capture |
| **Phishing Email Header Analysis** | Beginner | Read raw email headers to prove a "PayPal" message is fake |
| **Windows Event Log Triage** | Intermediate | Use Windows Event IDs (4625/4624/4720…) to reconstruct an attack |

### Capstone

Once the track clicks, this one puts it all together — a single breach worked end to end.

| Lab | Level | What you do |
|-----|-------|-------------|
| **The web01 Breach** | Advanced | Follow one attacker from start to finish: an SSH brute force → web recon → persistence → a backdoor → C2 beaconing → a pivot to Windows. You triage every data source (logs, the host, a packet capture, Windows events), build the IOC list, and contain it — 10 steps, with hints and reveal-the-solution dropdowns instead of the command handed to you. |

## How the grading works

Each lab is just a folder. A setup script builds the scenario when the lab starts, and every step has its own check script that looks at what you actually did on the system:

```
<lab>/
  index.json         # title, steps, which Linux image to boot
  intro/
    text.md          # the briefing
    background.sh     # sets up the scenario (plants the logs, the backdoor, etc.)
  step1/
    text.md          # the task
    verify.sh         # checks your work — exits 0 if you got it right
  ...
  finish/
```

There's no multiple choice anywhere. `verify.sh` checks the real system state — did the directory actually end up `2770`, is the SUID bit actually gone, does your answer file hold the right IP. You either did it or you didn't.

## Running them

They're live on Killercoda — pick any lab on [my Killercoda profile](https://killercoda.com/brandonbr91) or hit **Launch** on the [landing page](https://brandonbr91.github.io/Killercoda-security-labs/) and you'll be in a terminal in under a minute. (Want to host your own copy? See [`PUBLISHING.md`](PUBLISHING.md).)

If you'd rather just read, everything's here in plain Markdown — the briefings, the hints, and the grading scripts.

## A note on the content

These are deliberately realistic — the privesc lab really does plant a sudo misconfig, the SOC labs really do write attacker traffic into the logs. It's all fake data on a throwaway VM, meant for learning. Don't point any of these techniques at systems you don't own.

## License

MIT — see [`LICENSE`](LICENSE).
