Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9391.1796284336548538951
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZWZ0afiI;
 spf=pass (domain: gmail.com, ip: 209.85.216.41, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so509624a91.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284336; x=1796889136; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYPWGbKvD2xjrv+kqSO84s1YV1IfsRlPrCymZv19+iE=;
        b=ZWZ0afiI0V1E+DibtN2aD5DILDSU0E1ultZLPc4+m4OCY+4D+VHxWnu0/qM2ObuAy+
         EEVma5J+0ZosA9FKt5gBDrnbSmPkdmKaceqMobTFWzuefVSAOSNXQpRifQZMLDTDsonu
         Sl60sUpLmXeAPsUm9QiooRF5LVNWTujxovlOXX/GoGxWsrn0cHXNdPyoaTRDKtdClz5g
         idPvPTXWsAeEOvxNcxxgQKvBKbj0pPTdDXugWy0ePtXijBqpg9IXOW1DozGjvFRoyomy
         tVU5d+aDuyf9l4+uwLCVDKS+tL/qrXpi1aegFT4zo+Mr3VpToRuWDtuGErYbEBGM980h
         MYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284336; x=1796889136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uYPWGbKvD2xjrv+kqSO84s1YV1IfsRlPrCymZv19+iE=;
        b=p3WftJILk2i1nAIgdJQd0bLoFz/v54qfN84ATXj6WEKtY4LIjzo9DGQvyQKWuygDjT
         NsxdqsFP/NNTcKLEERVkGCnCS2CnnkkQNqcovIcyQ4amGFAEGRVN0l8dX3nO2pXQGrAf
         9PuIMurWjRi3mttwgIlVsb01W/BJOfJ+5m3AemnpTlsFM1LMww8j14usxP5LARgKaOSX
         IKWxYA5UuHotDZef03YMFOv44b0soLbPTKF9Rt9qB+FostC2ibC7YyGYTFr9A78Agv9y
         XN2xVpuE4v0SN6PQpehQSwtIxi97aMuMDV5EWXoOgighVGS2MJ8/PK5P7NU/7DiXevRg
         7nyg==
X-Gm-Message-State: APuU4Z82khgaEd3h8RPWfS86cvql5gT9AQPE0pZwmVNu+iMglE2+2X9k
	JzsCo4Az643sHrcj7oRBSLLB5NAPbNxNbr/HNaOmSYRSJDh8c+o97TQ0g5oXKZEx
X-Gm-Gg: AZFdTZdQu8wjy3Rrq1n6K9+Ua78QEy0AGj5jt4B5Kz/ICfu6dvHgixzIi9NONJl/2Sa
	TviPAhm0a1YDFaQ31A77wjlz3D4z1zOfmARlFnLrgduIa2qjTr5i9nJKiZTgQPEYE4TYtnA48+w
	8QpzeF/cwrJWakg/4tl0P6OO7BDn3uFqOsro5pB0UrtmM5IWxqr+KEZ5Rbbk6+oLaXYqnGvaoY5
	7NiuiQUbjbmn+eMNYhT+S1ExCJzBdMhndCUmj5qcwfMyg/kksXe/IIVh81vvMo/3mtRXVMhUsAM
	PIaMWotvV7uhiMh/jCIXV/TZOIecnOUshuKgrZ8yCx9kHrfyd1wUfVZX2Qr13tuCZ9hsd3SOHWR
	X4uBRSzbrImoP2+wCYSx7o4MOjvUyA4J53P0ClU02tHKmKqyYLvD5fC4hP6/iGO+uzolvXqplPB
	Q9IPbRSN7RM5jA88avHMMuZ5dEjB2WzSxjjQy/U4MaXanN6MlROsN85OXG9RjykFPU1hGdqLJD3
	2CYyhm74Lnr4pi48sTNarMcaeKsZ9CZmpsrELTz1MGmwdRIB74gkDlr/Saj4u6qfvGu0dEcgapQ
	OEzwuWn539d9OMUrhoKvs7aP8sOspcq9Auody4Do8X0NN6dd32EuVmwkOtjR4mxrwY8qKGT6It9
	3Ebq8fyuiKlezqzaCbDH3MHSQ0TBHJOqKLUOXZRcmlxh0+S7VdTJicKwxBZRWj5MrlAd1jisqXq
	/0I9Ub1DgSUey5BofdUwexFxBusnMcjWC8DGRqbkbs0BAK9JKpojpgZdcRUrBCjRP7+WRo55eST
	SsXmewrBneAVbTSpy+aQyyX+OSVJwK2eK8fdR5iZAygjdH1JpKca6V6wR3JYpBNuzDBAV8WvPpd
	QuK1
X-Received: by 2002:a17:90b:4fc6:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b5cb6ee7a7mr811076a91.26.1796284335803;
        Wed, 02 Dec 2026 23:52:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 11/13] wtmpdb: Upgrade 0.76.0 -> 0.80.0
Date: Wed,  2 Dec 2026 23:51:59 -0800
Message-ID: <20261203075202.3404502-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133875
Content-Type: text/plain; charset="utf-8"

Bug-fix release:
- pam_wtmpdb: fix pam_data usage
- import: don't follow symlinks when importing wtmp files, handle
  non NUL-terminated strings
- rotate: don't delete data on a failed backup, create the backup file
  atomically, require an argument for days
- GetID (wtmpdbd varlink): check that the peer UID is 0
- wtmpdbd.service: use DefaultDependencies=no
- logout time is now always later than login time

The wtmpdbd daemon option is now enabled by default and requires
libsystemd >= 257, so the build fails without systemd in the sysroot.
Add a systemd PACKAGECONFIG (default on with the systemd distro feature)
that builds wtmpdbd plus soft-reboot detection and enables
wtmpdbd.socket, and disables both otherwise.

Add UPSTREAM_CHECK_GITTAGREGEX to match only the vX.Y.Z release tags.

Add a patch including <stdbool.h> in lib/basics.h: isempty() returns bool,
which only builds with C23 compilers (GCC 15s default), not clang C17.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-basics.h-Include-stdbool.h-for-bool.patch | 29 +++++++++++++++++++
 .../{wtmpdb_0.76.0.bb => wtmpdb_0.80.0.bb}    | 10 +++++--
 2 files changed, 37 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-extended/wtmpdb/wtmpdb/0001-basics.h-Include-stdbool.h-for-bool.patch
 rename meta-oe/recipes-extended/wtmpdb/{wtmpdb_0.76.0.bb => wtmpdb_0.80.0.bb} (75%)

diff --git a/meta-oe/recipes-extended/wtmpdb/wtmpdb/0001-basics.h-Include-stdbool.h-for-bool.patch b/meta-oe/recipes-extended/wtmpdb/wtmpdb/0001-basics.h-Include-stdbool.h-for-bool.patch
new file mode 100644
index 0000000000..f602289a49
--- /dev/null
+++ b/meta-oe/recipes-extended/wtmpdb/wtmpdb/0001-basics.h-Include-stdbool.h-for-bool.patch
@@ -0,0 +1,29 @@
+From 59c00248b19eafc2e0632d0608c3d70c1488b8bf Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 1 Dec 2026 23:38:18 -0800
+Subject: [PATCH] basics.h: Include stdbool.h for bool
+
+isempty() returns bool, but basics.h does not include <stdbool.h>.
+That only builds where bool is a keyword (C23, e.g. GCC 15's default);
+with clang's default C17 it fails:
+
+  lib/basics.h:62:15: error: unknown type name 'bool'
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ lib/basics.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/lib/basics.h b/lib/basics.h
+index bb803a6..e03a17f 100644
+--- a/lib/basics.h
++++ b/lib/basics.h
+@@ -3,6 +3,7 @@
+ #pragma once
+ 
+ #include <errno.h>
++#include <stdbool.h>
+ #include <unistd.h>
+ 
+ #define _unused_ __attribute__((unused))
diff --git a/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.76.0.bb b/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb
similarity index 75%
rename from meta-oe/recipes-extended/wtmpdb/wtmpdb_0.76.0.bb
rename to meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb
index 392ec0a452..7169b1eb95 100644
--- a/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.76.0.bb
+++ b/meta-oe/recipes-extended/wtmpdb/wtmpdb_0.80.0.bb
@@ -5,19 +5,25 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=020090a00b69dd2af9ab82eb0003ea2c"
 SECTION = "libs"
 
-SRCREV = "89c0861f74e576c5ad0ec9f5302aa635a4e50dc6"
+SRCREV = "33fe03bad30243f588f588416e81acea9ca669db"
 
 SRC_URI = "git://github.com/thkukuk/wtmpdb.git;branch=main;protocol=https;tag=v${PV} \
            file://0001-pam_wtmpdb-Drop-pam_sm_chauthtok-from-the-version-sc.patch \
+           file://0001-basics.h-Include-stdbool.h-for-bool.patch \
            "
 
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 inherit meson pkgconfig systemd features_check
 
 DEPENDS += " ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'libpam', '', d)} sqlite3 "
 REQUIRED_DISTRO_FEATURES = "pam"
 
-SYSTEMD_SERVICE:${PN} = "wtmpdb-update-boot.service wtmpdb-rotate.service"
+PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)}"
+PACKAGECONFIG[systemd] = "-Dwtmpdbd=enabled -Dsystemd=enabled,-Dwtmpdbd=disabled -Dsystemd=disabled,systemd"
+
+SYSTEMD_SERVICE:${PN} = "wtmpdb-update-boot.service wtmpdb-rotate.service \
+    ${@bb.utils.contains('PACKAGECONFIG', 'systemd', 'wtmpdbd.socket', '', d)}"
 
 EXTRA_OEMESON = " -Dpamlibdir=${base_libdir}/security"
 
