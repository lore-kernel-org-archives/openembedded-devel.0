Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38699.1798270086027357359
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NiehV5w1;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d03109f4cso2377869eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270085; x=1798874885; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LpnNVq0lcd3PiTER563SOYsc74dAbD+IqpjcMZZNpDE=;
        b=NiehV5w161gluLs5ROsOBvqNa6fztAFM1EmocaEX2VBFeL/kOqFUEWezl9ajPYW4XM
         1XeudVJrX4soSLy5IEKhHMVyp0v4yOrIOeCwa8QIZeg4MPGpYlePBl396r+tji0PgEZC
         cs6GzCixhDyYcTPM2qyf5Dk933mC989JE64FINKjNzT9V1xXSkRIAz2ujH8eUNmRTy35
         JrCealBFkJbwmQfJm/Y1F1alXxr7t43svR8mrhZ65GvFBbYQ9RiOn6psevM9WFiI/J20
         5Jp3fWvpMyWUtNMS8k9yS35b4QKOQ2KouNxETsg05Do0u2li3EjAZQL0VefwGDF9KiqU
         AGcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270085; x=1798874885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LpnNVq0lcd3PiTER563SOYsc74dAbD+IqpjcMZZNpDE=;
        b=UTGjJg2Sfyz1tJsMNE9bMDTm30r6eJJxiKUQkk3ECc4ekrBb/QrBxXS4ibjdrEHDgH
         oEQ0nkaMpuF/4Zd55s6O2QEZ5mxZsGvtD78yvDLXJ5AkO8vc1t4p0376+E+P7prkCi3A
         4sXhaDlIwYVy4eZtz1FQf3tBeeS2KY3XY2hqRCdmtxzSFF825nruksiU8udtnsjgTY8D
         VSMnAiwKW9aov4KD4i59p1r1sR3Ot3qMNTuh2vEk6qbxGPI+4aZ2WzkAFt09XgPzQLKr
         E8Yu13pX3t0oWAhmfF9EpQ3WN6sjkvrmsqcluew3nKVAATnhmPJcl2tIN94vOV3PIGve
         baEg==
X-Gm-Message-State: AB4q+uE4lvUOwHOtQbrjhH9ewtz0uhXcowolbkkU6Ut+XB8oatJLzM7Z
	frVM/tPEKo572wLnvQyRhoEzgSLHpOfPob4CE3cHZbr2qxTbDyrkkuFZxkLsNfDZA2Q=
X-Gm-Gg: AZFdTZemEHmSzbmmiB55aRSgGj7Lq7ncFUUwwPF13f5qV/N4u5FPz5QpJDjsQ7A52mn
	p+0q1k4f0s289wlIaV9H3AWF5+rT9TGmia4tMXSgSjy4BJ80vqvztTiK/wIoGc2VyqgLI9+v8B8
	NO/H2FnDKGw6DqaWKpTT6iHgUNOYgIocC+5EQkqCT61CvVxLsXkDG664lExaniskiUkUQkGHAnB
	SCqkekQRRrKEh6pR8qupIZqIuRvTQP6bR90yjpdvqYoSjocs9XFQJreA4gG3CkRDGx1l5+SdXfh
	CCdG3p24m3m2K8RuIamL98wc6mct0FEA3f7GNA7kbEVmyDUK9yUfPCygP7PWjdba2WFRQa3kTxg
	fvXC0UhmliYdjO5DP4elg5rcADTfYvYszpcdHAhNL/vXf6nhyZJ1M+DIuZHY8j2Rjs6Dgq4BpUU
	bw0pXliC+UN7Rwa6f98N5/L80vAZgrtGmTnJtvdQfjhvwkxnnVhNGXS48vKVx54OwRpBwXFxBHs
	Elf12ZocuREPwUhDXNPS6kiCCjJdMRvPzqkx1XDbIUlBl4YXYH5Q+Q3Ddcz5w8BsRYAnZeF3pDV
	8RwjCRolAYYZyhaYOS9XWSKb1AfNPRMFxFEV/Y4LaLvZqNjohu5MHtohftLsTU4145fQhAZFLFp
	tnpyyQVilT8jnxvrvG13T6IJytutptLq5IEoAeWkb7RYPxDcz2p0Tbi0OqrpnmZrVTxKZsmzRL1
	3j5XsaD6EWiv0JoKDYLPj2BVBbpmQSWIC2ARRUd4bUTqOVXUYi+DwmMzsu35HVmTVwAri6xLBGy
	bF5oEsuZ+FFZonxQTgQXmOxL6PRWJPKHguK9+U54oFWrn/Miu7k3rriCre3HqOwMyET2/Z+xwxB
	4HYY1CcuWiToy88+EBXEqJsWdTE=
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38b277e5eeemr20668615eec.26.1798270085390;
        Fri, 25 Dec 2026 23:28:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 04/22] python3-covdefaults: Fix ptests with coverage 7.7 and newer
Date: Fri, 25 Dec 2026 23:27:41 -0800
Message-ID: <20261226072759.648047-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135061
Content-Type: text/plain; charset="utf-8"

Backport the upstream change for the renamed plugin loading method.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...001-Support-Coverage-7.7.0-and-above.patch | 30 +++++++++++++++++++
 .../python/python3-covdefaults_2.3.0.bb       |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-covdefaults/0001-Support-Coverage-7.7.0-and-above.patch

diff --git a/meta-python/recipes-devtools/python/python3-covdefaults/0001-Support-Coverage-7.7.0-and-above.patch b/meta-python/recipes-devtools/python/python3-covdefaults/0001-Support-Coverage-7.7.0-and-above.patch
new file mode 100644
index 0000000000..f02c3fc1bc
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-covdefaults/0001-Support-Coverage-7.7.0-and-above.patch
@@ -0,0 +1,30 @@
+From 18fbb656ef7e90ccd2af5dbef6f100054d96c866 Mon Sep 17 00:00:00 2001
+From: Steve Kowalik <steven@wedontsleep.org>
+Date: Mon, 31 Mar 2025 16:18:16 +1100
+Subject: [PATCH] Support Coverage 7.7.0 and above
+
+Coverage 7.7.0 refactored the way the Plugins class is used, and as a
+consequence, the load_plugins method was renamed, and is no longer a
+class method, instantiate the manager and load modules using the new
+method name.
+
+Upstream-Status: Backport [https://github.com/asottile/covdefaults/commit/18fbb656ef7e90ccd2af5dbef6f100054d96c866]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/covdefaults_test.py | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/tests/covdefaults_test.py b/tests/covdefaults_test.py
+index 2bf41c2..e71ef0f 100644
+--- a/tests/covdefaults_test.py
++++ b/tests/covdefaults_test.py
+@@ -228,7 +228,8 @@ def test_configure_keeps_existing_fail_under():
+ 
+ def test_coverage_init():
+     cfg = CoverageConfig()
+-    plugin_manager = Plugins.load_plugins(['covdefaults'], cfg)
++    plugin_manager = Plugins()
++    plugin_manager.load_from_config(['covdefaults'], cfg)
+     assert plugin_manager.get('covdefaults.CovDefaults')
+ 
+ 
diff --git a/meta-python/recipes-devtools/python/python3-covdefaults_2.3.0.bb b/meta-python/recipes-devtools/python/python3-covdefaults_2.3.0.bb
index 16aa5c3477..971770c2c8 100644
--- a/meta-python/recipes-devtools/python/python3-covdefaults_2.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-covdefaults_2.3.0.bb
@@ -7,6 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=a3da826da635201a80d2fb40f3034929"
 SRC_URI += " \
     git://github.com/asottile/covdefaults.git;branch=main;protocol=https \
     file://run-ptest \
+    file://0001-Support-Coverage-7.7.0-and-above.patch \
 "
 
 SRCREV = "007f5aff5d1c817883385a5f61f742dd11776dc6"
