Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4722.1797971906891027298
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 12:38:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=HiUfQRd6;
 spf=pass (domain: konsulko.com, ip: 209.85.128.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso11216065e9.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 12:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797971905; x=1798576705; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ln9DHKqndHHmcFmgGt8erMrXWujXQpWPx/hybqdhB9M=;
        b=HiUfQRd6fzbGYvOzbb47TLVqR2Rujb+WzCmT+1F1bVq1zxdqdr3RM1JHFVK8WXYTxB
         wBoMxAOzjEz8sR+8fUeh3prKEyq0gO2vjHk9B2tUtRGbIrbOVPcdZHx4PPmUaN7r05T+
         vHa9DE4RHxLBuZ3MpOFXIPo6z2WItnDBkl5TQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971905; x=1798576705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ln9DHKqndHHmcFmgGt8erMrXWujXQpWPx/hybqdhB9M=;
        b=CDZAcFf3CFgCTH1/yGKBECa3kDVPQR3FmAO57xhxQ+d6hxX61MDoEavhkj1ZRaag+y
         dje+oJQT8EsY+oEx3Y0qB7w1CbHFnpyTgYgeF63E7jD3CRlpCQ24i7yQKc4pOvycWr/Z
         pyGt87tiae961VJLqwis85r/IONKy272lsYB0bAHIj54/y3Q0DS409LE9pKRGgV9r4K1
         EIS1ogYei4lUHd18f9cw7cAFOdIt8zte34/Z8cXztwTk7DGZttrV5VVm+MiuHYHL/u56
         irt2qodUneijbLV84SvuiG73s2ZJNxcJfLQGeBDNOR4ixa+Kr+PUMRj/Auo4tQNMjcKH
         u+nw==
X-Gm-Message-State: AB4q+uGxrUosliHpXcVjVnIrvUQna2ff/2J0UiI3/bbwXbiocGxv2H8j
	Ghs/DK4qDEjCU0hmuiT2pXdwFlIQf3UG+u0AHikbW+wfe3Jh2qm6tjlvxH2UwSXwIvjczxAQiBJ
	4b8uVV7Y=
X-Gm-Gg: AZFdTZe8EeqTz/bmWCUTlYUZKHTowV7vhB+MuCQJC3Yx5elfdTSD65+TldabaBcPgjn
	uCfIATGh/nesWYc/c6CNm0pT+wZToxO1f+4DRFxggeID5zXBGS6OvRs1x1jFTrTqbArbSahAIGf
	++Oc0g0HUGmyP53ENxgXeNO20zg3U+xeTo95qDhwmEDOpxpyCMG1VYweobm8cKwBLVK+73UTbiP
	4QWf3VOoBlXuV6WKOp1lo0KGpD/2xmfhz3Ax8dfhwrBmawaozlqSTyJw5UlT+wmVWwKELw0Ndsb
	1WIz8UOBGqev7ZUMlIiN5pbDXQgCs0R+xWJB9uMky4y2ZMnSAR49NVvhf2ssHIjSU+QFCf1cd7k
	szUDYgfJRbIAiVwajkiISJnF46qFOD0rqGgKiWwwUnFNGtgFjNTc/q1Hk7DHXOlwQ3feS6+wLMo
	r8c5v3wKUq00i/RtW+AdYXP1oUbUnmw8JjgYK0iY8b/WhLBvJJMTsUaq8NJZ1U+blWd/Z9pZiXK
	3tZitBXKzN9FKP95ObkM5/BFUd1Ci3ITvJiGVn7JwE5S6I0FwGenBvUn8zZAJh+OESCQxd9CO6Z
	CtXyQ+jmYXLB4dHVwiXz8hhm+OrMi0OFOZrNdFAmeb5djwVPinIrIKfbJOrcWPnchooDBPOcRL0
	0fT+wOnID/BZu//zPPNQDeT+N6bVeugsZrwQpWZg4JiDI51eR4NcrOiSHqvV7ljAYnL2nW0Cln8
	w=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr66063815e9.7.1797971905270;
        Tue, 22 Dec 2026 12:38:25 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm309528915e9.5.2026.12.22.12.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:24 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH 1/3] pgpool2: Upgrade 4.7.4 -> 4.8.0
Date: Tue, 22 Dec 2026 22:38:20 +0200
Message-ID: <20261222203822.1885633-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:38:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134881
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.8.0:

- Import the PostgreSQL 19 SQL parser.
- Track recent table writes across sessions to control load balancing.
- Obtain replication delay from an external command.
- Reload SSL certificates without restarting Pgpool-II.
- Send extended-query Sync only to participating backends.
- Remove frontend/backend protocol version 2 support.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../0001-Fix-build-error-when-build-this-file.patch  | 10 ++++------
 ...figure-Check-the-size-of-long-and-long-long.patch |  5 ++++-
 .../pgpool2/pgpool2/define_SIGNAL_ARGS.patch         | 12 +++++++++++-
 .../pgpool2/{pgpool2_4.7.4.bb => pgpool2_4.8.0.bb}   |  2 +-
 4 files changed, 20 insertions(+), 9 deletions(-)
 rename meta-networking/recipes-support/pgpool2/{pgpool2_4.7.4.bb => pgpool2_4.8.0.bb} (96%)

diff --git a/meta-networking/recipes-support/pgpool2/pgpool2/0001-Fix-build-error-when-build-this-file.patch b/meta-networking/recipes-support/pgpool2/pgpool2/0001-Fix-build-error-when-build-this-file.patch
index 52bcc3b7e3..5234ea3fe0 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2/0001-Fix-build-error-when-build-this-file.patch
+++ b/meta-networking/recipes-support/pgpool2/pgpool2/0001-Fix-build-error-when-build-this-file.patch
@@ -1,4 +1,4 @@
-From f8ab74a76049f69adeebe92c62593547e05a075d Mon Sep 17 00:00:00 2001
+From c7dd3834e316f9a5950f113c0b2ce30a4d4a80ea Mon Sep 17 00:00:00 2001
 From: Lei Maohui <leimaohui@fujitsu.com>
 Date: Wed, 11 Jan 2023 17:22:41 +0900
 Subject: [PATCH] Fix build error when build this file.
@@ -17,16 +17,14 @@ Signed-off-by: Lei Maohui <leimaohui@fujitsu.com>
  1 file changed, 1 insertion(+)
 
 diff --git a/src/parser/snprintf.c b/src/parser/snprintf.c
-index 84ebdb2..3387897 100644
+index a4a2058..6deb8a8 100644
 --- a/src/parser/snprintf.c
 +++ b/src/parser/snprintf.c
-@@ -46,6 +46,7 @@
+@@ -43,6 +43,7 @@
  #include "pool_parser.h"
  #include "stringinfo.h"
  #include "utils/palloc.h"
 +#include "postgresql/server/port.h"
-
+ 
  /*
   * We used to use the platform's NL_ARGMAX here, but that's a bad idea,
---
-2.25.1
diff --git a/meta-networking/recipes-support/pgpool2/pgpool2/0002-configure-Check-the-size-of-long-and-long-long.patch b/meta-networking/recipes-support/pgpool2/pgpool2/0002-configure-Check-the-size-of-long-and-long-long.patch
index ef546383a6..b810852ff1 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2/0002-configure-Check-the-size-of-long-and-long-long.patch
+++ b/meta-networking/recipes-support/pgpool2/pgpool2/0002-configure-Check-the-size-of-long-and-long-long.patch
@@ -1,3 +1,4 @@
+From 59ee3b70e83d19aad66c10c9b691a2a6bdf370b3 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Wed, 21 Oct 2026 01:00:00 -0700
 Subject: [PATCH] configure: Check the size of long and long long
@@ -23,9 +24,11 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  configure.ac | 5 +++++
  1 file changed, 5 insertions(+)
 
+diff --git a/configure.ac b/configure.ac
+index 6132a79..080709b 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -211,6 +211,11 @@
+@@ -211,6 +211,11 @@ AC_CHECK_SIZEOF([unsigned long])
  AC_CHECK_SIZEOF([void *])
  AC_CHECK_SIZEOF([size_t])
  
diff --git a/meta-networking/recipes-support/pgpool2/pgpool2/define_SIGNAL_ARGS.patch b/meta-networking/recipes-support/pgpool2/pgpool2/define_SIGNAL_ARGS.patch
index 3ae9b1bd9a..b8dadef147 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2/define_SIGNAL_ARGS.patch
+++ b/meta-networking/recipes-support/pgpool2/pgpool2/define_SIGNAL_ARGS.patch
@@ -1,3 +1,8 @@
+From 97f072ba1de1ed65f4515951db02120345bec33a Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Tue, 5 Mar 2024 11:00:50 -0800
+Subject: [PATCH] pgpool2: Fix build with postgresql 16+
+
 Define SIGNAL_ARGS if its not defined, this is flagged with
 newer C compilers e.g. clang18, where if it is not defined
 then it ends up with compiler errors
@@ -9,10 +14,15 @@ ist without types is only allowed in a function definition
 
 Upstream-Status: Pending
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/include/pool_type.h | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
 
+diff --git a/src/include/pool_type.h b/src/include/pool_type.h
+index 078376b..2302b89 100644
 --- a/src/include/pool_type.h
 +++ b/src/include/pool_type.h
-@@ -125,7 +125,9 @@ extern void ExceptionalCondition(const c
+@@ -127,7 +127,9 @@ extern void ExceptionalCondition(const char *conditionName,
  #define LONGALIGN(LEN)			TYPEALIGN(ALIGNOF_LONG, (LEN))
  #define DOUBLEALIGN(LEN)		TYPEALIGN(ALIGNOF_DOUBLE, (LEN))
  #define MAXALIGN(LEN)			TYPEALIGN(MAXIMUM_ALIGNOF, (LEN))
diff --git a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb b/meta-networking/recipes-support/pgpool2/pgpool2_4.8.0.bb
similarity index 96%
rename from meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
rename to meta-networking/recipes-support/pgpool2/pgpool2_4.8.0.bb
index 3b5d6ebfa4..32f40bad75 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
+++ b/meta-networking/recipes-support/pgpool2/pgpool2_4.8.0.bb
@@ -17,7 +17,7 @@ SRC_URI = "https://www.pgpool.net/source/pgpool-II-${PV}.tar.gz \
 	   file://pgpool.sysconfig \
 	   file://pgpool.service \
            "
-SRC_URI[sha256sum] = "72de1c034332c70de29a10c43100031798864c418f5a33160919cb65e2695d9e"
+SRC_URI[sha256sum] = "e8e600eba39b08eee8331a2f1f040a45da9d3b90fd9c01d76d36e5498f795395"
 
 S = "${UNPACKDIR}/pgpool-II-${PV}"
 
-- 
2.47.3

