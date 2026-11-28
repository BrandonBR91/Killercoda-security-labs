#!/bin/bash
mkdir -p /var/log/nginx /root
cat > /var/log/nginx/access.log <<'LOG'
10.0.0.5 - - [25/Nov/2026:08:00:01 +0000] "GET / HTTP/1.1" 200 1024 "-" "Mozilla/5.0"
10.0.0.5 - - [25/Nov/2026:08:00:05 +0000] "GET /about HTTP/1.1" 200 512 "-" "Mozilla/5.0"
10.0.0.8 - - [25/Nov/2026:08:01:10 +0000] "GET / HTTP/1.1" 200 1024 "-" "Mozilla/5.0"
10.0.0.8 - - [25/Nov/2026:08:01:22 +0000] "GET /contact HTTP/1.1" 200 400 "-" "Mozilla/5.0"
45.33.12.9 - - [25/Nov/2026:09:15:00 +0000] "GET /admin HTTP/1.1" 404 200 "-" "Nikto/2.5"
45.33.12.9 - - [25/Nov/2026:09:15:01 +0000] "GET /wp-login.php HTTP/1.1" 404 200 "-" "Nikto/2.5"
45.33.12.9 - - [25/Nov/2026:09:15:02 +0000] "GET /phpmyadmin HTTP/1.1" 404 200 "-" "Nikto/2.5"
45.33.12.9 - - [25/Nov/2026:09:15:03 +0000] "GET /.env HTTP/1.1" 404 200 "-" "Nikto/2.5"
45.33.12.9 - - [25/Nov/2026:09:15:04 +0000] "GET /backup.zip HTTP/1.1" 404 200 "-" "Nikto/2.5"
45.33.12.9 - - [25/Nov/2026:09:15:05 +0000] "GET /config.php.bak HTTP/1.1" 404 200 "-" "Nikto/2.5"
203.0.113.77 - - [25/Nov/2026:10:02:11 +0000] "GET /products?id=1 HTTP/1.1" 200 800 "-" "sqlmap/1.7"
203.0.113.77 - - [25/Nov/2026:10:02:12 +0000] "GET /products?id=1-UNION-SELECT-NULL HTTP/1.1" 500 0 "-" "sqlmap/1.7"
203.0.113.77 - - [25/Nov/2026:10:02:13 +0000] "GET /products?id=1-OR-1=1 HTTP/1.1" 500 0 "-" "sqlmap/1.7"
198.51.100.23 - - [25/Nov/2026:11:30:00 +0000] "POST /login HTTP/1.1" 401 10 "-" "curl/8.0"
198.51.100.23 - - [25/Nov/2026:11:30:02 +0000] "POST /login HTTP/1.1" 401 10 "-" "curl/8.0"
198.51.100.23 - - [25/Nov/2026:11:30:04 +0000] "POST /login HTTP/1.1" 401 10 "-" "curl/8.0"
198.51.100.23 - - [25/Nov/2026:11:30:06 +0000] "POST /login HTTP/1.1" 200 1500 "-" "curl/8.0"
LOG
