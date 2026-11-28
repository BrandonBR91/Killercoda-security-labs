# Dangerous sudo rule

Inspect the sudo rules:

```
cat /etc/sudoers.d/90-lab
```

It grants **everyone** `NOPASSWD` access to run `find` as root — an instant root shell. Remove the offending rule file:

```
rm /etc/sudoers.d/90-lab
```
