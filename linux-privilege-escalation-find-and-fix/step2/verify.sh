#!/bin/bash
[ "$(stat -c %a /usr/local/bin/healthcheck.sh)" = "755" ]
