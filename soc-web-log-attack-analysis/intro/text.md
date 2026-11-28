# Web Server Log Attack Analysis

A web server's access log is one of a SOC analyst's richest data sources. This lab gives you a real nginx log at `/var/log/nginx/access.log` containing normal traffic mixed with three different attacks. Use the classic text tools to find them. Record each answer where the step asks, and the lab grades it.

Log format reminder — each line is:
`IP - - [time] "METHOD PATH PROTO" STATUS SIZE "referer" "user-agent"`
