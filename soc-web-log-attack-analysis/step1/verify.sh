#!/bin/bash
[ "$(tr -dc 0-9 < /root/unique_ips 2>/dev/null)" = "5" ]
