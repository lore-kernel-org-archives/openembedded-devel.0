Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33749.1797076850056699013
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:00:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Z90vOupF;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so13071285e9.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076848; x=1797681648; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GzJV4EQFwSqDuZVfoSwXH0DGuOdLSv+u4X+HVLDom0o=;
        b=Z90vOupFHdi+ZaSppsflUR92zFNwRWyW+azD12PbLhFEoB9rGsRf/5JwKkRnvRjztV
         FaPAkybtrboY2qzQuLbijQwPB1jozQFwS7tTYmlSR8oAUmXW9upVkS7GoCetKhWkml1b
         7bp1hUQzjEkiG2myIwI35Bi3JtEtbV7RB2wb8YO4It+mNOOP5xji3XBYltmvOOn/a/zF
         q2G5PIqU8n7LU+J8awmwmT0Mx/m+aTPl6QOMGPrvNMbpwlsP9uik8cYiMpaK45uxAvTy
         PyFACI14IqntqBjSuHoGOjbnsdstBPlo2K8RRqUgvPFarIQa/rq1snUT6tp4S3Xsy0dD
         lEUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076848; x=1797681648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzJV4EQFwSqDuZVfoSwXH0DGuOdLSv+u4X+HVLDom0o=;
        b=1BfwCkbDDwveKucVLIj5+puDf+GRO3cewNFhqfaplVDMnWRUtZLB/b3VjF+zSYbPo4
         WIQYaPsBgXPk5+lGF7et2jo3vI8W1OG8N3cb6U61y0EnwwNGfN1QIqEtXihi1mCDxrHk
         B0ftgOaOU8YpPn99tP+T+4ld2V/VbaV3OLRLVpiOQ1o7iwsOO8bT6MGjQO21icgkq8tW
         sbsqFWa52bEtLVP1RcPEtZBeIV6kVCf5apm9tTRY18jkHKhvC+3p9L/03VMXexj3vljj
         qLwxaD+g5HjaH5vvwqfTZag5dNQaY/b5J88ap8CAHcdabZ+w1454hP9xx/lUPJ6rzF+D
         T/zw==
X-Gm-Message-State: APuU4Z/m7Vq27edbbxAOrsbbxM/JFfyEMC3a1wwh+XvKhyUb+F4OKJoS
	cJJGeZrXOi5IcwplTthk6DwK9QCQuHpfA4WShDnO5k3QQfSRGuHEacUmPlzgZQ==
X-Gm-Gg: AZFdTZd1whY2ELsgwvVF9MundHUgMAPDuP+YKFB4LUsbVxa/dj0gV+S8BYFaGJEc7/F
	Kiy6wQT3Gghadi3xK6p8BnGhygVX2zJJppsO/ISRXBNBBliYKFWE/7HEpcJ3PfShplWd1SX/qXA
	O05cJFLMHCXRKo17plqd3hcQdZVk7RQGunGvojMyVOuU/XzrOZwqCxxd9/n/Hcn20c6PQRifeA1
	yws4O+8+Hf34dnAjfZLROGZLFzOVCTRMfIDB9BWhBT96bBCCQK3LGC/lm8gpzCYdXF9gR873Icy
	R+ft5kNU6k1KBQtkBprUEOtSyTlkuIx5k3awA0p012rn83Ekt0dm52hOWZRMnRpXO5WLQG8SW1T
	RoEG5Fvs23gma+OffpG7yd+BuonVzM14XNYUyu+zkIas7T7pVN/xJM7h6K1uO99wEsSZEbDnySf
	jBo8RfLZzKXYJmzfScU4/B9vQR+sj93aKjmAJFzU0HURAXDLY55RCBpFMRJVylLXzoDja+6IwBN
	ZRDKzXG97gwMFjAWO0IytHMB4jZTLCZF6jMUmHLJiHUEhfAf03BNlXvnAAYfiVPsucZG6BYKuFK
	XQPIuDo0VXdnbP4J3PUjcx3bEJhqolsEp3hnO9lyyQllA9mRZbViXiZIHdWJg1qTl5Oypvh+RqO
	qof/dEG7YUdfy3/j80aVFsk/bazG5U3kgnQ==
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bc368d8cd1mr15497245e9.35.1797076848440;
        Sat, 12 Dec 2026 04:00:48 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm35957435e9.9.2026.12.12.04.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:00:47 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH v2 1/3] fatrace: add recipe
Date: Sat, 12 Dec 2026 12:00:29 +0000
Message-ID: <20261212120032.2250946-1-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:00:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134383
Content-Type: text/plain; charset="utf-8"

fanotify-based file access tracer which reports the responsible process.

power-usage-report is split into its own package as it needs powertop
and python3.

AI-Generated: Claude Opus 5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../packagegroups/packagegroup-meta-oe.bb     |  1 +
 .../fatrace/fatrace_0.20.0.bb                 | 20 ++++++++++
 .../files/0001-Fix-build-with-musl.patch      | 40 +++++++++++++++++++
 3 files changed, 61 insertions(+)
 create mode 100644 meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb
 create mode 100644 meta-oe/recipes-devtools/fatrace/files/0001-Fix-build-with-musl.patch

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 74d673654312..2f74e81421ca 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -242,6 +242,7 @@ RDEPENDS:packagegroup-meta-oe-devtools = "\
     debootstrap \
     dmalloc \
     ${@bb.utils.contains("PACKAGE_CLASSES", "package_rpm", "dnf-plugin-tui", "", d)} \
+    fatrace \
     flatbuffers \
     ${@bb.utils.contains("DISTRO_FEATURES", "x11", "geany-plugins geany", "", d)} \
     giflib \
diff --git a/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb b/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb
new file mode 100644
index 000000000000..b6d86d3ee387
--- /dev/null
+++ b/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb
@@ -0,0 +1,20 @@
+SUMMARY = "Report file access events, with the process that caused them"
+DESCRIPTION = "fatrace reports file access events from all running processes, \
+using fanotify."
+HOMEPAGE = "https://github.com/martinpitt/fatrace"
+
+LICENSE = "GPL-3.0-or-later"
+LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
+
+SRC_URI = "git://github.com/martinpitt/fatrace;protocol=https;branch=main;tag=${PV} \
+           file://0001-Fix-build-with-musl.patch \
+           "
+SRCREV = "793b81894ee442d5b1c8fdeb1270ecd4e41b32c4"
+
+do_install() {
+	oe_runmake 'PREFIX=${prefix}' 'DESTDIR=${D}' install
+}
+
+PACKAGE_BEFORE_PN = "power-usage-report"
+RDEPENDS:power-usage-report += "${PN} powertop python3-core"
+FILES:power-usage-report = "${sbindir}/power-usage-report"
diff --git a/meta-oe/recipes-devtools/fatrace/files/0001-Fix-build-with-musl.patch b/meta-oe/recipes-devtools/fatrace/files/0001-Fix-build-with-musl.patch
new file mode 100644
index 000000000000..3fd65fb6c3d1
--- /dev/null
+++ b/meta-oe/recipes-devtools/fatrace/files/0001-Fix-build-with-musl.patch
@@ -0,0 +1,40 @@
+From 0939541903cb7165dc473bcd7b8d4e671d127ccd Mon Sep 17 00:00:00 2001
+From: Alex Kiernan <alex.kiernan@gmail.com>
+Date: Sat, 12 Dec 2026 11:42:54 +0000
+Subject: [PATCH] Fix build with musl
+
+glibc's <sys/fanotify.h> includes <linux/fanotify.h>, but musl has its
+own copy of the constants, which lacks FAN_REPORT_TARGET_FID and
+FAN_REPORT_DFID_NAME_TARGET. This broke the build:
+
+    fatrace.c:863:47: error: 'FAN_REPORT_DFID_NAME_TARGET' undeclared
+
+Define them if the C library does not.
+
+Upstream-Status: Submitted [https://github.com/martinpitt/fatrace/pull/77]
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ fatrace.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/fatrace.c b/fatrace.c
+index 35c0a779f727..1ffca0a712e2 100644
+--- a/fatrace.c
++++ b/fatrace.c
+@@ -50,6 +50,14 @@
+ 
+ #include "event.h"
+ 
++/* musl's <sys/fanotify.h> does not have these; values from <linux/fanotify.h> */
++#ifndef FAN_REPORT_TARGET_FID
++#define FAN_REPORT_TARGET_FID 0x00001000
++#endif
++#ifndef FAN_REPORT_DFID_NAME_TARGET
++#define FAN_REPORT_DFID_NAME_TARGET (FAN_REPORT_DFID_NAME | FAN_REPORT_FID | FAN_REPORT_TARGET_FID)
++#endif
++
+ #define BUFSIZE 256*1024
+ 
+ #define DEBUG 0
