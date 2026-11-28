#!/bin/bash
# Pass when an encrypted file exists and the decrypted copy matches the original.
[ -f /root/message.enc ] && diff -q /root/message.txt /root/message.dec >/dev/null 2>&1
