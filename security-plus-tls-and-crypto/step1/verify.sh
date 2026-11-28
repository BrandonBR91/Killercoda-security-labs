#!/bin/bash
# Pass when lab.crt is a valid X.509 certificate.
openssl x509 -in /root/lab.crt -noout -subject >/dev/null 2>&1
