#!/bin/bash
grep -qiE 'ftp|(^|[^0-9])21([^0-9]|$)' /root/insecure_proto 2>/dev/null
