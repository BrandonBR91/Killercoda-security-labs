# Security Training Labs — Interactive, Auto-Graded Hands-On Scenarios

A collection of **interactive cybersecurity labs** that run in a real cloud Linux VM in the browser — no install, no local VM required. Each lab seeds a realistic environment, walks the learner through a task, and **automatically grades their work** with verification scripts.

Built in the [Killercoda](https://killercoda.com) / Katacoda scenario format. Register this repository on a Killercoda creator profile and every lab becomes a live, shareable, click-to-launch environment.

> Authored by **BrandonBR91** — hands-on labs covering Linux administration (RHCSA), offensive security (eJPT/OSCP-style privilege escalation), and blue-team log analysis (SOC triage).

---

## The labs

### Core labs

| Lab | Level | Skills demonstrated | Steps |
|-----|-------|---------------------|-------|
| **RHCSA: User & Permission Management** | Beginner | User/group administration, `sudo`/`wheel`, setgid team directories, octal permissions | 4 |
| **Security+: TLS, Certificates & Crypto** | Beginner | OpenSSL RSA keys & X.509 certs, SHA-256 integrity, AES encrypt/decrypt | 3 |
| **Network Enumeration with nmap** | Beginner | Port scanning, `-sV` service/version detection, service identification | 3 |
| **Linux Privilege Escalation: Find & Fix** | Intermediate | SUID enumeration (`find -perm -4000`), `sudo -l` abuse, world-writable root cron, remediation | 3 |

### SOC Analyst track

A focused path for aspiring Security Operations Center (SOC) analysts — reading logs, triaging hosts, and querying structured telemetry.

| Lab | Level | Skills demonstrated | Steps |
|-----|-------|---------------------|-------|
| **SOC: Brute-Force Log Triage** | Beginner | `auth.log` analysis, `grep`/`awk`/`sort`/`uniq` pipelines, incident triage, persistence detection | 3 |
| **SOC: Web Server Log Attack Analysis** | Beginner | nginx access-log analysis, scanner detection (404 patterns), SQL-injection spotting (500s), User-Agent fingerprinting | 4 |
| **SOC: Linux Host Intrusion Triage** | Intermediate | Rogue-account hunting, cron persistence & C2 identification, SUID-backdoor detection and containment | 4 |
| **SOC: SIEM JSON Log Triage with jq** | Intermediate | `jq` filtering of structured events, action breakdown, brute-force attribution, breach tracing | 3 |
| **SOC: Packet Analysis with tcpdump** | Intermediate | `tcpdump`/`tshark`/`strings` on a pcap, cleartext-credential recovery, C2 domain detection, insecure-protocol ID | 3 |
| **SOC: Phishing Email Header Analysis** | Beginner | Raw email headers, Return-Path vs From spoofing, originating IP, SPF/DMARC verdicts, Reply-To mismatch | 4 |
| **SOC: Windows Event Log Triage** | Intermediate | Windows Security Event IDs (4625/4624/4720/4672), brute-force attribution, RDP logon & persistence detection | 3 |

Eleven self-contained labs, 15–20 minutes each, spanning Linux administration, cryptography, offensive recon, privilege-escalation remediation, and a full blue-team / SOC analyst track (log, web, host, SIEM, packet, email, and Windows-event triage).

---

## How it works

Every scenario folder follows the Killercoda structure:

```
<scenario>/
  index.json          # metadata: title, description, steps, backend image
  intro/
    text.md           # what the learner reads first
    background.sh      # seeds the environment (users, logs, vulns) at launch
  step1/
    text.md           # the task
    verify.sh          # exit 0 = task complete (auto-grades the learner)
  ...
  finish/text.md
```

- **`background.sh`** runs at launch to build a realistic starting state — e.g. the privesc lab plants a rogue SUID binary, a world-writable root script, and a dangerous `sudo` rule; the SOC lab writes a brute-force incident into `/var/log/auth.log`.
- **`verify.sh`** is the auto-grader. It checks the *actual system state* the learner produced — for example `[ "$(stat -c %a /srv/cases)" = "2770" ]` — and its exit code tells Killercoda whether the step passed. No multiple choice; you either did it or you didn't.

---

## Try it

**Option A — publish on Killercoda (recommended):** see [`PUBLISHING.md`](PUBLISHING.md). In short: create a free Killercoda creator account, add this GitHub repo, and push. Each scenario gets its own launch URL you can share or embed in a portfolio.

**Option B — read the content here:** every task, hint and grading script is in this repo, so the labs are fully readable without launching anything.

---

## Skills this project demonstrates

- **Linux systems administration** aligned to RHCSA objectives (users, groups, permissions, sudo).
- **Offensive security fundamentals** — enumerating and remediating local privilege-escalation paths (SUID, sudo, cron).
- **Security operations / blue team** — triaging an intrusion from raw logs end to end.
- **Shell scripting & automation** — environment seeding and state-based verification in Bash.
- **Instructional / scenario design** — turning skills into guided, auto-graded, reproducible labs ("infrastructure as content").

## Suggested resume line

> Authored a public repository of interactive, auto-graded cybersecurity labs (Linux administration, privilege-escalation remediation, and SOC log triage) deployed as live browser-based environments via Killercoda.

---

## License

Released under the MIT License — see [`LICENSE`](LICENSE). Scenario content is for authorized, educational lab use only.
