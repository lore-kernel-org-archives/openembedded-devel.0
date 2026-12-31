Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30908.1798701100382434454
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 23:11:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F71AB0nc;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso4990273eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 23:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701100; x=1799305900; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8lMIPp5u0mo+S0UqP9Th+kpFV/InfJLKjAG4dn1u554=;
        b=F71AB0nc45L0ipFXtJYLhSzKd6JwGXg26y9vCL7WTp7Rg1rqVwiup2OKs9rgcKd/gO
         PwYs8IMvjHfU57aEmOi9G36xOSsnxZq5d3wOQfRQAW6B+W6EOc3B6HLFB0wQRB9taoYn
         A2jbIvWiAm1AIPCQgBB7FlfbTnmn+uXhEY8pZquu5f79W9GkfLfAdkIIRm0nDnPzn5ys
         5AhiZGEF5hh+Yorda9QOair4Yj/ds6wIYJ8yjaZJXG4wohGVbl+267x+asBWgh4K7l1z
         4bli/keqF5/JIY3a9GHVvRWps7zjWy6LdwvaqUXRIagukwiI5YYKCt82DHEEtgtrTM40
         teVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701100; x=1799305900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8lMIPp5u0mo+S0UqP9Th+kpFV/InfJLKjAG4dn1u554=;
        b=N+D69dmfwATB0QDOhBoamLNyA4xbOY1yOl6VB8gwzICF8P34lud7bcE4pkFWVgsh2t
         +QPTQx/z16NTpeKxHciwhi1ErTPKiLOHre1bJuEZhgiJQbTzJj1t0vSlhQVv34r0uvc6
         HEuUE+e0O8p5DKV5wTnj8pWH8FTIq5rN5dnirhaUJvw3O/5a/7iEpseKArskoLf0tybg
         N5BQ+OOydYSWRi14cripkWza93z/sqDl0TUfTG7AD6WKyJMPSCrFXbzUGWO7DEaPdSAc
         2PMBuhRlknBFwwdLhHX8ubghdZWnVGCbLnYkJFNv1f1dhNstZuFWQ5TTqgY9zxlf3BpE
         eolg==
X-Gm-Message-State: AB4q+uHoVAH2vsoO/goG50GSgjRGB2FvMbmNpDkLaPYGMt7Iv1V2dm6B
	rjUJ3MSD+L8mOjXtYtrQybreogsn0es0yjMYUaUSr5hdOdUW/Q8RsjSHgXw0Uh1xTC4=
X-Gm-Gg: AZFdTZdmcEXxpEudyV0iWPWcJOMSdaF7xt/l/uq1EDJQrXSibXhi3yR/XZf6Ups6M0K
	s7s3Krc6zwZGrw7+qQc6jF6ERwRbwo/EFjgQCDyCaLJAfyFouMntEJ2Jm24eDeRUqm2s3oy6EHw
	M3j298j1pG+uo1nys+s0t/X5ooa28StuLRy1ulbo/E+2JFM5rTk54bWZf5/jusBgG5GrmyIIG2X
	qZDHhN7Q7mAxFG3JqLO8m+zAj/DWpUvn0u8RR23tF59vm2UBVbVkTn0NF1zzchGThuB0HR4UFBz
	5MuaMfwD2rbEq8qc34JffJJTDRE2KjryW7tR4O2j3kwFi8t7BOeuVRXc2ib0ul3qBHRX49H7elC
	DOJ52qpwyN4hv4TnmyFav5uEQG1degz08JuFpuO9d/l2iqFvp0qMEsE5Ss72Nggs9ax21it8LTZ
	p801KzirA3cPXIbEwnbmx9ObdsGrJ3llvH0tT9/gEpC9u+OPwg2b7PmgFpWgMyfkd0DlKIOqfAu
	hPQmx7uqkWsQ148jyYyIIhRVGMoRTL3wcyib3Av6xifCXSE+9J9mTiFZTWtYBnr9NbRFwZHJtrv
	vQp0dk8B8G/0qTLe/iqDFUBCgo00cR0+4v4MJYXsRCVilCS2AzpCxQuTiL6s9eq+Vs2xAUhTXmt
	W8MS4v4sWWYtdVMr6oRISqbnfjV9i7sWqFMWHd2ESb4VW5rGn4tgzyTUBCGJYH93xugTm9OiQga
	hPUgv41kbZ/lwMqc6tbTOLAVoPPD0eg5bPrrB1dZOd7N7rLYKhCxgu48+lZik4ZEDqbB7N8QhME
	YHfHQcIV7NUOcgfnJUke/uHq14EeIULnUZqsIhs6dNMOrEAkKqYBRc76CTelG9DKm3FW2EfrjkB
	13giA9MYhNZkB6qTolwrTsFd+Q==
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id 5a478bee46e88-38d3b1c36b9mr17856044eec.32.1798701099487;
        Wed, 30 Dec 2026 23:11:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm71706797eec.8.2026.12.30.23.11.38
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:11:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] xmlsec1: Pass LDFLAGS when linking the ptest examples
Date: Wed, 30 Dec 2026 23:11:37 -0800
Message-ID: <20261231071137.2467727-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 07:11:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135197
Content-Type: text/plain; charset="utf-8"

The examples Makefile does not use LDFLAGS, so with gcc the ptest
package fails QA:

  xmlsec1-1.3.14-r0 do_package_qa: QA Issue: File
  /usr/lib/xmlsec1/ptest/sign1 in package xmlsec1-ptest doesn't have
  GNU_HASH (didn't pass LDFLAGS?) [ldflags]

It does not show up with clang and lld, which emit GNU_HASH by default.

Fixes: f06863df0f ("xmlsec1: fix the ptest and enable it again")
Reported-by: Scott Murray <scott.murray@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...07-examples-Use-LDFLAGS-when-linking.patch | 29 +++++++++++++++++++
 .../recipes-support/xmlsec1/xmlsec1_1.3.14.bb |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 meta-oe/recipes-support/xmlsec1/xmlsec1/0007-examples-Use-LDFLAGS-when-linking.patch

diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1/0007-examples-Use-LDFLAGS-when-linking.patch b/meta-oe/recipes-support/xmlsec1/xmlsec1/0007-examples-Use-LDFLAGS-when-linking.patch
new file mode 100644
index 0000000000..63b4138087
--- /dev/null
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1/0007-examples-Use-LDFLAGS-when-linking.patch
@@ -0,0 +1,29 @@
+From 89f4655cd1f19f92559b02d03d25bfa72db674fa Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 30 Dec 2026 22:56:51 -0800
+Subject: [PATCH] examples: Use LDFLAGS when linking
+
+The rule that builds the example programs compiles and links in one step,
+but only passes CFLAGS and LDLIBS. Linker options that the user or a
+distribution sets in LDFLAGS are ignored. Pass LDFLAGS too, as the
+built-in make rule does.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ examples/Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/examples/Makefile b/examples/Makefile
+index 4786b54..f24a271 100644
+--- a/examples/Makefile
++++ b/examples/Makefile
+@@ -60,7 +60,7 @@ all: $(PROGRAMS)
+ 
+ # each example program is built from its single .c source of the same name
+ %: %.c
+-	$(CC) $(CFLAGS) -o $@ $< $(LDLIBS)
++	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
+ 
+ DESTDIR = /usr/share/xmlsec1
+ install-ptest:
diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
index 1c2b58b8c1..18d0bd2ae3 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.14.bb
@@ -18,6 +18,7 @@ SRC_URI = "https://github.com/lsh123/xmlsec/releases/download/${PV}/${BP}.tar.gz
            file://0003-xmlsec1-add-new-recipe.patch \
            file://0005-nss-nspr-fix-for-multilib.patch \
            file://0006-xmlsec1-Fix-configure-QA-error-caused-by-host-lookup.patch \
+           file://0007-examples-Use-LDFLAGS-when-linking.patch \
            file://run-ptest \
            "
 
