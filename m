Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8158.1796718032596936070
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 00:20:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CKHCVVoS;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso460303b3a.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 00:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718032; x=1797322832; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tm3UCElaxQNLdaHpd5KcWALzjQUofpQJ/SH27qGofdA=;
        b=CKHCVVoSkVmqggYVcSgK2KzMr4tLgQjVXrLo2ZXSneWSPY5Tqc5oVtMv+njbrKv4HR
         Oj0k9eClUHJqUqKDZZPeJMEy1nAxrUg38aSsbBTk6eokZa3nxO3BeBKdS6zBLkeWs7y5
         hCSEmn+6yh5NthhIUv4I4Svv/jEOUno8P8ssXinly02f95PSAFqRfnDgl5Fi0kewn18a
         UsuzXTI2CvGaN+Z7/VHyY4XW2KblqrQGoNcXMZNLEE82gTVLaEK/0K5j+yoOC/7rX794
         o6pzG2j5P45G/AXFhEgsYTqkniCFK6qm11uQc0gvetNrEjHRc/UDlmeS1SphFETPsM1a
         dV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718032; x=1797322832;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tm3UCElaxQNLdaHpd5KcWALzjQUofpQJ/SH27qGofdA=;
        b=Y9i2CPJabvDho1YSIQr3LDqqdYuacFGOWLAKQoutoGxCiYBMUbamxuClT3qaQcqsoC
         adZ4hMYPUmMpwZ+B2KkXTyTJxS/6rY1l5nIfXnc1j8NpRxfn1zlJ+5Po3FEOHYuxuK+h
         iSTv4s9HW/8Xe5Iv3Rps25bZFQx/V47pzPPe0aN5nUoKIR044HFthRh3G3p4x2tahGdc
         VCfjM2nT9X9ZBFFUVN7cCRNeOweTf11ZKYT+j09L+GYRfhKA5huZ6Hn85QGcBsYpJgGr
         Ut6BvSOFNeB6T/i4AoDmAjdxXMd+BkpcMYHFC/O0XgULJ8LnPpd8k2JZWGXMNCu5i/KM
         QmEA==
X-Gm-Message-State: APuU4Z+DWXkTCow7LmLJmXGXjzSt/R+zPXWJ0xnLuBqCStBKJ0KosYon
	GfuF6qNVEMDv1FdEb+pq4zlM/zsj2ZjG7Dc/JUqTMWBSsE/SpAhsAnOQzmduqH+W
X-Gm-Gg: AZFdTZcC+hpA+GfaSDOe9mv1E8KhdUPqlGe3S0ezHAJPcEPLUYuPtAhjK7li/+FcyKW
	OoC8Oz8ZLbz+wxugA8KkBKwHrhn7YVxPde61DwefPpO2UCo7LQzWRBTuLFlxZc59lz2Ojg5PhZk
	WNRSThbEO4GPCOt70fhc0Yt0ipPiYPqYlcM9a9UzVdpk9LHHCHLD9rsTHi40KbY1zYf+ETB5ANn
	gQKiBHZw4J0+zEH598ZXMEwX5QvDz8PDpZ9GYKLqHUUS/84x/dq/X0HODjN7WLIFSg2yaqIQSOh
	k+Wr2MbPjyFO2T9tqK45MNaOHr/WmNiFNOyXzW5MWn72QA7wUi2M51I3GYEglKIOkOIVxSSV8SM
	D9LJ0s1r0ukEj4n6WWKDExpiJlPYS33zvz5WnrA9nmQrItuMBlSvXXdehGShqAW7TPU+KvmX787
	y8Qq/Si7vREo55xY6vlvvgw08kFmvj7/2Ab6jhX86i1R9IA9KPz5z22oLzT5UAUmRR/TpqPq2Gf
	F0Qr8KFdjkpyFPNr9uXUEhHrcw/dWCmywl+b+AoZy8Ki7kCUlUjXAvXh0B8B74vKFvCn3ITK9Hw
	NKtDF9zjr6UeQe8EtEEljwL8yU8QMvN/mc8Sx/S9957mGloujwyey1Jq4dvEcTMe3hiQLMMf7FH
	o+iKqN+EIMMS+EQPXhGQyHCA=
X-Received: by 2002:a05:6a00:1acb:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e398317cd3mr1430134b3a.0.1796718031856;
        Tue, 08 Dec 2026 00:20:31 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c2110sm7311487b3a.27.2026.12.08.00.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:20:31 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH] pcp: apply htop header race fix to native build too
Date: Tue,  8 Dec 2026 21:20:23 +1300
Message-ID: <20261208082023.1514013-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 08:20:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134222
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

| In file included from pcp-htop.c:14:
| pcp/Platform.h:40:10: fatal error: pcp/PCPDynamicColumn.h: No such file or directory
|    40 | #include "pcp/PCPDynamicColumn.h"
|       |          ^~~~~~~~~~~~~~~~~~~~~~~~
| compilation terminated.
| make[3]: *** [<builtin>: pcp-htop.o] Error 1

The htop headers are symlinked into src/pcp/htop at build time, but the
object files have no dependency on them, so compilation can start before
the links exist. 0001-pcp-htop-fix-header-build-race-condition.patch
fixes this, but it was only ever added to the target recipe, so
pcp-native was built without it.

Move the patch into the common SRC_URI in pcp.inc so both pcp and
pcp-native apply it.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/pcp/pcp.inc      | 1 +
 meta-oe/recipes-support/pcp/pcp_6.3.8.bb | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/pcp/pcp.inc b/meta-oe/recipes-support/pcp/pcp.inc
index d80e700f2f..6e84813369 100644
--- a/meta-oe/recipes-support/pcp/pcp.inc
+++ b/meta-oe/recipes-support/pcp/pcp.inc
@@ -10,6 +10,7 @@ COMPATIBLE_HOST:libc-musl = "null"
 SRC_URI = "git://github.com/performancecopilot/pcp;branch=stable;protocol=https;tag=${PV} \
            file://0001-configure-Limit-the-header-search-to-sysroot.patch \
            file://0001-htop-Change-dependency-order-of-header-and-sourcefil.patch \
+           file://0001-pcp-htop-fix-header-build-race-condition.patch \
            file://config.linux \
 	   "
 
diff --git a/meta-oe/recipes-support/pcp/pcp_6.3.8.bb b/meta-oe/recipes-support/pcp/pcp_6.3.8.bb
index 1a5eac2ca7..c8374965a3 100644
--- a/meta-oe/recipes-support/pcp/pcp_6.3.8.bb
+++ b/meta-oe/recipes-support/pcp/pcp_6.3.8.bb
@@ -14,7 +14,6 @@ SRC_URI += "file://0001-Remove-unsuitble-part-for-cross-compile.patch \
             file://pass-options-to-AR.patch \
             file://fix_parallel_make.patch \
 			file://0001-bind2-Use-pmcpp-from-native-builds.patch \
-            file://0001-pcp-htop-fix-header-build-race-condition.patch \
            "
 
 export PCP_DIR = "${RECIPE_SYSROOT_NATIVE}"
