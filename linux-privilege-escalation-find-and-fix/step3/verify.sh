#!/bin/bash
# Pass when no sudoers drop-in still grants NOPASSWD find.
! grep -rqs "NOPASSWD: /usr/bin/find" /etc/sudoers.d/
