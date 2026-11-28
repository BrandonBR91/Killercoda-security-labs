#!/bin/bash
# Pass when the saved digest matches the current file hash.
[ "$(sha256sum /root/message.txt | awk '{print $1}')" = "$(tr -d '[:space:]' < /root/message.sha256 2>/dev/null)" ]
