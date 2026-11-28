# Case file: the web01 breach

You're the on-call analyst. Overnight, alerts fired on **web01**, a public-facing Linux server, and on a Windows server in the same environment. Something got in and moved.

Your job is the full investigation: figure out how they got in, what they did, where they went, and shut it down. The evidence is spread across everything a real environment produces — SSH logs, web logs, the host itself, a packet capture, and the Windows SIEM.

This capstone pulls together every skill from the other labs. **Each step tells you what to find or do — not the exact command.** Try it yourself first; there's a hint and a full solution you can open if you get stuck. You're `root` on this box.

Work the case top to bottom. By the end you'll have a complete IOC list and a contained host.
