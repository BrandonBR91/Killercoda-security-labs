#!/bin/bash
set -e
[ -d /srv/cases ]
[ "$(stat -c %G /srv/cases)" = "secops" ]
[ "$(stat -c %a /srv/cases)" = "2770" ]
