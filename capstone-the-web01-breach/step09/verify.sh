#!/bin/bash
f=/root/incident_iocs.txt
grep -q "203.0.113.50" "$f" 2>/dev/null \
  && grep -q "evil-c2.ru" "$f" 2>/dev/null \
  && grep -q "support2" "$f" 2>/dev/null \
  && grep -q "/tmp/rootbash" "$f" 2>/dev/null
