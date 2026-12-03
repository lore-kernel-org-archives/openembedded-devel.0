Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11896.1796296753973818432
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=s07/vfUJ;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso440845a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296753; x=1796901553; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gE1s97WgesadCtJ3uE1ounO75j7qTk1y49l7Kl5yurw=;
        b=s07/vfUJT2qhyCChSiUX0mBAxTW6HHrrmc/EimisQBf3DbNHIWNUgQTtGjun6STD/d
         48kCz8TVmt84nFQ5Da7pQIGdLajeInho/1AH7vPEu5VhbgqIqiIxksaSsHw9jfkOxtvS
         b7hRx6em6RhfxN1LMcXDQMfHUr5ysQwtiEIlRx7/aahFQ/qwsxnOeOPgXC+VTo7PrrVy
         ufN2usP0B/NiclglWqq0IIfpuU/BNfnYD3rlUfw+Oss6uBEJHVNAXYsLQdAwRgp8mjnZ
         dSMl7vkoQMAYp+DNx8CgOgzT43WLuCildBDhKX0ZxuFX4qDPqol4XKDhQyZofnCCspt7
         nC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296753; x=1796901553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gE1s97WgesadCtJ3uE1ounO75j7qTk1y49l7Kl5yurw=;
        b=zoqfAYuZXRjziwD5Csm4SGfXBlUHLAPedKJpRmy8ePsNvRxAU0dXTRtjBVgVa5XV4u
         9J5b8txSQPyYFK8KfEfu605pVhCIowb+O3SjGn5lEM9SzLafRt7V/fas2FHVcKhjChoN
         e904YV/zOB8TSFRNbj0COZibiBv2pxEwagkNDJhpTGRPoJXHKsJTbCBnqtBTQCnruWSh
         hoDtfMR9lcnHhtfdLASMr4c93U7mJno2EBkYZy+iiETQABrtvqkjhJDcllN14MXkuy5B
         Iy2tTgysconGh0NiL/p1sN9CsSE/FfYW7sDA5mPFCj4/esu13eeiYdDzL+VVr3G88FrI
         FxYA==
X-Gm-Message-State: APuU4Z9Xm5NRwvajSNHgTrwXeWv3zuubp6tjge5YOW4PCFo+9XCzLK27
	D7fkbusxQ+uwJNw6t4q+fzQM79qVe0yfywEUCmJb55f63Vpzdhiwkp93VQ2y7iRy
X-Gm-Gg: AZFdTZeOHsZxbKuRUSUSP9VLecGzEr8yznoIiXEijHEKioQbMAhaHQK5o1G4sO8dqPs
	gtN7C3DHa9Q5kNBbXAqHomiadODTKpMZX3yL1J4GwAioUVPn3bSgwlEr6qHdL0v64b8ufaMjgAT
	KqBXgB9iPNnR+eYRoxgEmatOh/x6monklJtzbVDjw9G1Nu38jUhDkTOQi5toRCOzFLFU6s9JJTT
	jMUUMJjDihv4QkMDxRSa9ODoJbfvDjWI+PZ8x4PLIJ2VjI+x4UdGgZyKLkEqfpTYGREU3p/gX/m
	bEawr0sPt6TZvTyC7HvgKxk8v1cTRnbmu5p6pKUeKdafCm/w4Y8H/hk8WQfISzICA4V48M9/iAR
	6DFWWVT7x4bftmpDcPqybRdr11i/2kb0PcDsqtET/4g69VhqF351kRjTs4B87EkOlPEE4I7/tKl
	TWGalsWiqfqdZZLskx05x2HPWNu9D0NRc9v9MoKQgaZYvTbf+R1IXrSFEVLG2WgGJ9GBUOYCHd1
	lR1UQKFQuMR4WTnDNY2N7uAF16marDftAP1QN5QAiLl2G0n0cfLX0biEmW7fLKTOxS/OzLT6j3C
	VjEvt/qDwbtAIvw7itkup6S9Bb53DQlZ/g5mFNA37WC0li6sCEKvv/zmas/m+e7UL2ntFO41Gz1
	8UZbpOeJcSw0MMc0RcCsx6w==
X-Received: by 2002:a17:90b:5745:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5cb6e6c6emr1076430a91.25.1796296753262;
        Thu, 03 Dec 2026 03:19:13 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 93/95] imapfilter: upgrade 2.8.5 -> 2.8.6
Date: Fri,  4 Dec 2026 00:14:04 +1300
Message-ID: <20261203111406.4182597-93-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133983
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Dropped patch that is part of the upstream version.

Changelog:
- Support building with OpenSSL 4.0.0 and later.
- Bug fix; UTF-7 encoding mailbox conversion problems.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0476d9b84a6171e8bbafdf54a8ff201057777171)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...NG-accessors-for-opaque-ASN1_INTEGER.patch | 45 -------------------
 ...mapfilter_2.8.5.bb => imapfilter_2.8.6.bb} |  4 +-
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 meta-oe/recipes-support/imapfilter/imapfilter/0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.5.bb => imapfilter_2.8.6.bb} (80%)

diff --git a/meta-oe/recipes-support/imapfilter/imapfilter/0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch b/meta-oe/recipes-support/imapfilter/imapfilter/0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch
deleted file mode 100644
index 4342de42c9..0000000000
--- a/meta-oe/recipes-support/imapfilter/imapfilter/0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From d0e1b29ee5ae0e6e91944fd5c04b943fc810e13c Mon Sep 17 00:00:00 2001
-From: Ravi Kant Sharma <ravi.kant.sharma@canonical.com>
-Date: Mon, 3 Aug 2026 23:02:04 +0200
-Subject: [PATCH] Use ASN1_STRING accessors for opaque ASN1_INTEGER
-
-OpenSSL 4.0 made ASN1_INTEGER opaque. Replace direct struct member
-access (->length, ->type, ->data) with ASN1_STRING_length(),
-ASN1_STRING_type(), ASN1_STRING_get0_data().
-Upstream-Status: Submitted [https://github.com/lefcha/imapfilter/pull/317]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- src/cert.c | 10 +++++-----
- 1 file changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/src/cert.c b/src/cert.c
-index a6f614a..b188dd0 100644
---- a/src/cert.c
-+++ b/src/cert.c
-@@ -186,21 +186,21 @@ get_serial(X509 *cert)
- 	serial = X509_get_serialNumber(cert);
- 	buf = xmalloc(LINE_MAX);
- 	*buf = '\0';
--	if (serial->length <= (int)sizeof(long)) {
-+	if (ASN1_STRING_length(serial) <= (int)sizeof(long)) {
- 		num = ASN1_INTEGER_get(serial);
--		if (serial->type == V_ASN1_NEG_INTEGER) {
-+		if (ASN1_STRING_type(serial) == V_ASN1_NEG_INTEGER) {
- 			snprintf(buf, LINE_MAX, "-%lX", -num);
- 		} else {
- 			snprintf(buf, LINE_MAX, "%lX", num);
- 		}
- 	} else {
--		if (serial->type == V_ASN1_NEG_INTEGER) {
-+		if (ASN1_STRING_type(serial) == V_ASN1_NEG_INTEGER) {
- 			snprintf(buf, LINE_MAX, "-");
- 		}
--		for (i = 0; i < serial->length; i++) {
-+		for (i = 0; i < ASN1_STRING_length(serial); i++) {
- 			len = strlen(buf);
- 			snprintf(buf + len, LINE_MAX - len, "%02X",
--			    serial->data[i]);
-+			    ASN1_STRING_get0_data(serial)[i]);
- 		}
- 	}
- 	return buf;
diff --git a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
similarity index 80%
rename from meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb
rename to meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
index 3e449523ca..6485316a23 100644
--- a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb
+++ b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
@@ -2,11 +2,9 @@ SUMMARY = "IMAPFilter is a mail filtering utility that processes mailboxes based
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c9e8d74e78283c6319317d3cb15eded4"
 
-# v2.7.6
-SRCREV = "23b693f7f7cad8b459beb5cf748078f9cc0e5dc8"
+SRCREV = "e9a00548a6d56030b99ffde2985c4af32cb8aff7"
 SRC_URI = "git://github.com/lefcha/imapfilter;protocol=https;branch=master;tag=v${PV} \
            file://ldflags.patch \
-           file://0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch \
 "
 
 DEPENDS = "openssl lua libpcre2"
