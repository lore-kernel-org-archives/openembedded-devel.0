Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49605.1797142139703934361
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bDu3JoqF;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so3578185eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142139; x=1797746939; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ycl6U5NbDD8gNdSzD+m4Tv2Uh8NNUniQ6IHkrV9YvYE=;
        b=bDu3JoqFoVBp7fFiKwvG1aBuGLyDBnAnqbmjKp3IXn4wf9P1/J39YIhV0pL64yNvRw
         iQ09/pUN5kh2SeS7IXJQXMBokQ/SBqeXlUgLcgk0Ty9qWK6afdtfGDFYsztK8XaceBoz
         om2fZYoZp/90aRs6Lq/DtV54Xg+wN6NH/k/sY0fyy6/JwZye66u4RibwMCMtw8IZaY8U
         KPcVzSyKgDeFk8mX3bd7gi8X0e/pU+GH8/96R0dJ/Siz9Gc6DSEapFw05QYpGlwm7JRu
         MDW3ACUNijXQDiosEiDEQlyJ1zx35E39/z/Fu/2XaPL+f2FGvPYfRxmRCxFh/Qxj71px
         awuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142139; x=1797746939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ycl6U5NbDD8gNdSzD+m4Tv2Uh8NNUniQ6IHkrV9YvYE=;
        b=2YRK2w4T7AlblTakXFvNEX+Cc9qY1Fg6Pz4VHYHuc98muKCROcc3hGalCBQuw0EuV/
         lBO4hzXYxP+UrJ2i8AoAhGs9mHRzqQMwXal3RQzXyRrRo8hgHwgVjXsFBH+k5Z3NYlDN
         liaXGUhpdQ/leLgPHxWGEKnvHhBEU3WMmtxLE5Th0EaLODv8KbOChka13oV1eldXlUti
         e9sz4VgoWK7nMloUusS7qigNcg+Ps84KDVs/M8LU1krWwmNiDu5aSkzto1naaL0qQw6+
         jZx57SeyzGd7IKXpAjUL+SihMX+rY/o6vwmXsXXdj8bGQsbsJ/4XiQ7ues7/FXBzPuFv
         eMGA==
X-Gm-Message-State: AB4q+uHR+YzDEYL8RWvohoKvP8zlnMNwblhSI193PZtgkPd536WK3Zw8
	cdSbc3FE4UjelaPmjikQ+7dqGqfAPeIJTz5PUxtKSXvFa32DxmW7/J9LMBs/Ruh4GgI=
X-Gm-Gg: AZFdTZfpkbeTUzyvYuhrzkU80HSBvrDlSh6aS2o3pXFHZWCkfhBThS29irIv4sFGZTq
	xJkXCA9mj3APfGgtpMly+mubdb8MALavo7SHa/Q6satmughK1dpz43HmXCULP/juWCFhBlC+QMm
	42Xh69acW3yGW3CUKevJuZMu+2wPXmZUAohD9gbUp7w0MoLzwODhVLqjxvpbAo//9lvTjyoP17h
	UlF2xy/JVZv+25JaYyI7iS7yahwBDsbaZBw4n+17pFQaUQjneRwlJ8lQQKah5jnIL/H4gR/GEnJ
	v6oLLAQW1I4ckgnV+mpUri5dXdiqPm+inaQf1QtWoAa4jztCA9QBDvVeOHyLNIpa1TAZEXqDuWa
	lENZs4vK2rBNoX6FMUYK1wz2Nw6JcWMykwlB5sG6GYQWY17kTM61pTHm4eFPzR5QN3VVgUqhASe
	0XKLAifxSnZDDKD1E+DY/ASJIMnlZpjQvCpsjnMh7hMTugwRBT5QtFNy/9UiP91MpO86C6MQgZp
	1QnfmUoqjNxjhm4xYn2SlOiuyXyzxyremGcpzDeBJoCYk6jxz7Ort0Z2xljJeyZp+cvXsdNmMjh
	aezduuYH/zcYaNJj+aluqevY/o5UzhwfQfQt9N2YLOIn2kYkbV8WBTrefBD6iNQncrJPaxxIMQq
	hsFHk8iH6zz8gZfqysIlvePuKxsMHQiuv5M3kGgsQ/5XA6nRcTFn6evT4xWxuYIulLlEX+O1a6Q
	zzGFsffb8Ag/ElUDE9YQtWq6w9iERoqsH/2U+GgtP/xvQGGU5FKwpIQMvJkoLXoIWWa+mqyUy0y
	n58Ko/ulhA5MB9D1V2klgOTyi5DIacCWQw8k8Iwan6lJnwhmyt4snn94yD1h6GEOiEZgj8gvfLI
	WjS+1065fxsiIHHldy1FPXVgdg==
X-Received: by 2002:a05:7301:1f01:b0:375:e4de:96d3 with SMTP id 5a478bee46e88-389fc98a52fmr2965329eec.31.1797142138958;
        Sat, 12 Dec 2026 22:08:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm14402767eec.20.2026.12.12.22.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/2] pocketpy: Upgrade 2.2.0 -> 2.2.1
Date: Sat, 12 Dec 2026 22:08:55 -0800
Message-ID: <20261213060855.1403042-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060855.1403042-1-khem.raj@oss.qualcomm.com>
References: <20261213060855.1403042-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134398
Content-Type: text/plain; charset="utf-8"

Bug fix release: str find/index/ljust/rjust use character indices,
replace and count handle an empty substring, float() rejects empty
strings, required parameters can be passed by keyword, None is hashable,
an except clause naming an undefined name no longer loops, array2d
checks dimension overflow, and memory allocation goes through
application callbacks.

Drop 0001-time-include-threads.h-for-c11_thrd__yield.patch, merged
upstream in this release (PR #546).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...nclude-threads.h-for-c11_thrd__yield.patch | 31 -------------------
 .../{pocketpy_2.2.0.bb => pocketpy_2.2.1.bb}  |  7 ++---
 2 files changed, 3 insertions(+), 35 deletions(-)
 delete mode 100644 meta-oe/recipes-devtools/pocketpy/pocketpy/0001-time-include-threads.h-for-c11_thrd__yield.patch
 rename meta-oe/recipes-devtools/pocketpy/{pocketpy_2.2.0.bb => pocketpy_2.2.1.bb} (87%)

diff --git a/meta-oe/recipes-devtools/pocketpy/pocketpy/0001-time-include-threads.h-for-c11_thrd__yield.patch b/meta-oe/recipes-devtools/pocketpy/pocketpy/0001-time-include-threads.h-for-c11_thrd__yield.patch
deleted file mode 100644
index b4300128fa..0000000000
--- a/meta-oe/recipes-devtools/pocketpy/pocketpy/0001-time-include-threads.h-for-c11_thrd__yield.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From e3c1a60242c551fd7db266b9d0db6b3710d057fd Mon Sep 17 00:00:00 2001
-From: Ankur Tyagi <ankur.tyagi85@gmail.com>
-Date: Mon, 28 Sep 2026 14:20:30 +1300
-Subject: [PATCH] time: include threads.h for c11_thrd__yield
-
-time_sleep() calls c11_thrd__yield() when PK_ENABLE_THREADS is set,
-but time.c does not include pocketpy/common/threads.h. This only
-builds with the CMake Unity build, where an earlier translation unit
-pulls in the header. With PK_BUILD_WITH_UNITY=OFF it fails with:
-
-  error: implicit declaration of function 'c11_thrd__yield'
-
-Upstream-Status: Submitted [https://github.com/pocketpy/pocketpy/pull/546]
-Assisted-by: GitHub Copilot:claude-opus-5.5
-Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
----
- src/modules/time.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/modules/time.c b/src/modules/time.c
-index fd16a57..ac18037 100644
---- a/src/modules/time.c
-+++ b/src/modules/time.c
-@@ -10,6 +10,7 @@
- #endif
- 
- #include "pocketpy/pocketpy.h"
-+#include "pocketpy/common/threads.h"
- #include <assert.h>
- 
- #define NANOS_PER_SEC 1000000000
diff --git a/meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.0.bb b/meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.1.bb
similarity index 87%
rename from meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.0.bb
rename to meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.1.bb
index 5df9301880..8405dd8e68 100644
--- a/meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.0.bb
+++ b/meta-oe/recipes-devtools/pocketpy/pocketpy_2.2.1.bb
@@ -13,10 +13,9 @@ BUGTRACKER = "https://github.com/pocketpy/pocketpy/issues"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=224889df377610675315e194ac59276c"
 
-SRC_URI = "git://github.com/pocketpy/pocketpy.git;protocol=https;branch=main;tag=v${PV} \
-           file://0001-time-include-threads.h-for-c11_thrd__yield.patch \
-           "
-SRCREV = "6cbece9ebc98c19fa2c189dc6963b421c22c40ae"
+SRC_URI = "git://github.com/pocketpy/pocketpy.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "1f8d1cc1e31dd06d77884bfe4dba29e183a8fdf9"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 
 inherit cmake
