# SIEM JSON Log Triage with jq

Real SIEMs (Splunk, Elastic, cloud log pipelines) emit **structured JSON** events, and `jq` is the analyst's scalpel for slicing them. You have a file of auth events at `/root/events.json` — one JSON object per line. Triage it.

Peek at the data first:

```
head /root/events.json
jq . /root/events.json | head
```
