# Step 9 — Build the IOC list

An investigation is only useful if you can hand off the **indicators of compromise**. Consolidate what you found into one report.

**Task:** Write `/root/incident_iocs.txt` and make sure it contains all four key IOCs: the **attacker IP**, the **C2 domain**, the **rogue Linux user**, and the **backdoor path**.

```plain
cat /root/ioc_attacker_ip /root/ioc_c2_domain /root/ioc_rogue_user /root/ioc_backdoor > /root/incident_iocs.txt
cat /root/incident_iocs.txt
```

<details><summary>💡 Hint</summary>

You already saved each IOC to its own file in the earlier steps — just combine them (or type them) into one file.

</details>

<details><summary>✅ Show solution</summary>

```plain
{
  echo "attacker_ip=203.0.113.50"
  echo "c2_domain=evil-c2.ru"
  echo "rogue_user=support2"
  echo "backdoor=/tmp/rootbash"
} > /root/incident_iocs.txt
cat /root/incident_iocs.txt
```

</details>
