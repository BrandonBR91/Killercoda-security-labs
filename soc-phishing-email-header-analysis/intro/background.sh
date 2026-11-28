#!/bin/bash
mkdir -p /root
cat > /root/suspicious.eml <<'EML'
Return-Path: <billing@secure-paypal-alerts.ru>
Received: from mail.secure-paypal-alerts.ru (mail.secure-paypal-alerts.ru [45.133.1.77])
	by mx.victim.com with ESMTP id ABC123; Wed, 25 Nov 2026 03:14:02 +0000
Received: by mail.secure-paypal-alerts.ru (Postfix); Wed, 25 Nov 2026 03:14:00 +0000
Authentication-Results: mx.victim.com; spf=fail (sender IP is 45.133.1.77) smtp.mailfrom=secure-paypal-alerts.ru; dkim=none; dmarc=fail
From: "PayPal Service" <service@paypal.com>
Reply-To: <verify@paypal-account-security.com>
To: victim@victim.com
Subject: Your account has been limited - verify now
Date: Wed, 25 Nov 2026 03:14:00 +0000
Content-Type: text/html

<html><body>
<p>Dear customer, your account has been limited. Verify immediately:</p>
<a href="http://paypal-account-security.com/verify">Verify now</a>
</body></html>
EML
