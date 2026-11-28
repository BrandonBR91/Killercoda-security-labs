# A setgid team share

Create a shared directory `/srv/cases` that the **secops** team owns, with the **setgid** bit so every file created inside automatically inherits the `secops` group — the standard pattern for team folders.

```
mkdir -p /srv/cases
chgrp secops /srv/cases
chmod 2770 /srv/cases
ls -ld /srv/cases
```

The permissions should read `drwxrws---` — the **s** in the group field is setgid.
