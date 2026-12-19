Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10282.1797657095736950683
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xwcSZNwL;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b7839816d1so3786951c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657095; x=1798261895; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5TUjp7wEnqpkNW7LL/RIqkLOszzoXydXAWoAuaJ5HGo=;
        b=xwcSZNwLcCgRCnRBylH8wMNFR8A/esTplm2KURpj4fjJrBEnU5Dui48iFp9seQDHNx
         o852m3Rq1/O4AoG+RgOeW5Z7ecFJoSZA8zkdJ0avALhgV5UJgofIaKalSb1m+KHdTtzi
         fyv3GC3juhNBcFGdfoN3My5M7WbjXUa+8HXogLaOd+RX7w5nq2f4erC56tIV3UaeWBk+
         pccBzheqNR2U7OZRODv/T4AAq1mdlk2bc4md/xk+iYnd5vtSWYo3Gv7YZAqrwvVAhbmT
         jJm7zmCOvEfPgBdq5KD84QOZtItd+vEUH3ceZ+ef37soawWsMVY4CjgUogBEhWRMS6py
         KXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657095; x=1798261895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5TUjp7wEnqpkNW7LL/RIqkLOszzoXydXAWoAuaJ5HGo=;
        b=yf6U5LnlshJeQTIwgerfTxsSwW5Yoh4bDRG1IhYr4aK5opC2TaNrR6jzoH1QGVy4qK
         ySBGjZ9g8SorCVUpagepdr62DPfVOs+K8mOvdCftGrFnVe7rHYSbzMwA0wPWSnFR5xq2
         vQQCzTx6NtVzxTfixEdx2+hZ6ij6eN5g0lV/axn9tSIpTjPA+wiKIfFWxhmJ+Yqk3NuF
         vR1cGCrdBF2fhuYBKzNwRG/s7bAGkNLuN3k7Xyb3FeNSmpyhmDCFaKKZbE3npB7iYrHL
         dyIDKKIrZjMg/sClJHsHBfVv2QV1cDg+07n/zyvpTZNJbaSpiTfLhFXBiCxtVqSu6Bno
         GT+Q==
X-Gm-Message-State: AB4q+uHARhugW60B6fENA/j6TzVtDztupkjobVULYoPViD2nPtTeW1ll
	4Bctm7YFZ+6Izt+Y9LriHw6OtUqVUKsro+KaonrIsE70akeRIcsU/E/jfL5LWCelj+k=
X-Gm-Gg: AZFdTZfnTPnRlDr6cT1c9XnLmahEyh0TLmJApBnwe8W1ybD55/JJdOM/16agNt3o56X
	OQD4paHuUnGX9qpJO7w3eyEgM1KPNaKyldadi8a85iDdiYRTAY3dsov4no+nSJ1/32GZ9429CBf
	i530fHQY9+fEiU5C2fDsg4t8LEHoBC7Z+buNioSQ6RRyb9TYSYByEgGy53+Ixj6s+b6L+q9wjlz
	HF6NzwlwMw4nYjUqjngFXzjwX/EVYAidWY6c5d5VKjRVi8PaToN4gKDp97oQ/rX5M9Z7qRrUsVH
	XrhLFtmaHTv2XYluq9gPR4JzTecWdtZsA86HqQKtUgyfk8gTMlwow1i3CKipeLuOyHDrfudbefx
	q6ThMAH6+nvUeJ3b1ym/0yquovy/jKL4UrvCJ7hNLyim/EBC79CWwUl9lO+4+QlGV2uIueEGaid
	Nu05DOP0tEg0gnAZV5V04MEdbKSMxQjhkMquNpl7k/t8hNxB3h5qSfDTD9MeVRHJB++FSwzPxCs
	x92622dlM46rMG1/IqI7GRy3iHfYlQ4rDQVrXxXTNTnUDvaJNVl/xgEn/UeMlTMPod/csjiH/Vw
	q/hzHk2iRCSr6DmlOvlA3Pv+8EulTDnBwECJIxcWizgnw3BoxyiMBPfKbS7CC/Ad14WM5zpZrfa
	c3MsqRSVbMKGKyIlwkHijbodDk5TblgJySXLz+oN9sBNkibARzhIyWjoCmJUxbPD/ynViA8Acp7
	DCXCWqvxkVR96/25kg+39nY/NMCV5nF6HxTdDJO1dRMX25MSOHfF4VkFvVDtTUvV4MDvaCrJQG6
	qi+fQA036ogNG/P5lN2KX9YbjZvGVhDl+njmYL5RjW73QYQlWLM12fYYpouC97a9LXCDNgrEt6b
	vynpYsDcRw6B3BfcY8wp8X+jHg==
X-Received: by 2002:a05:701a:cb90:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1c14dd4c74amr937310c88.5.1797657095095;
        Fri, 18 Dec 2026 21:11:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 04/12] bcu: Upgrade 1.1.132 -> 1.1.134
Date: Fri, 18 Dec 2026 21:11:21 -0800
Message-ID: <20261219051129.75099-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134658
Content-Type: text/plain; charset="utf-8"

- Add i.MX943 BMC board support and fix its configs.
- Fix a build warning; Snap packaging moved to core24.
- create_version_h.sh was rewritten with a shebang and a git describe
  based version.

Drop 0001-create_version_h.sh-Add-a-shebang.patch, no longer needed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...01-create_version_h.sh-Add-a-shebang.patch | 32 -------------------
 .../bcu/{bcu_1.1.132.bb => bcu_1.1.134.bb}    |  6 ++--
 2 files changed, 2 insertions(+), 36 deletions(-)
 delete mode 100644 meta-oe/recipes-support/bcu/bcu/0001-create_version_h.sh-Add-a-shebang.patch
 rename meta-oe/recipes-support/bcu/{bcu_1.1.132.bb => bcu_1.1.134.bb} (84%)

diff --git a/meta-oe/recipes-support/bcu/bcu/0001-create_version_h.sh-Add-a-shebang.patch b/meta-oe/recipes-support/bcu/bcu/0001-create_version_h.sh-Add-a-shebang.patch
deleted file mode 100644
index 8d4d7b45c8..0000000000
--- a/meta-oe/recipes-support/bcu/bcu/0001-create_version_h.sh-Add-a-shebang.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 6c6767f5ea8db86370c53174dec3b3067a7be449 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Tue, 24 Nov 2026 19:51:05 -0800
-Subject: [PATCH] create_version_h.sh: Add a shebang
-
-CMake runs this script directly through execute_process(). Without a
-"#!" line the kernel cannot execute it, and CMake 4.x reports
-"exec format error" and carries on, so version.h is never created and
-the build fails with:
-
-  bcu.c:61:10: fatal error: version.h: No such file or directory
-
-Add a /bin/sh shebang so the script can be run directly, as the macOS
-path already does by running it through sh. Tested with CMake 4.5.1 on
-Linux: version.h is generated and bcu builds.
-
-Upstream-Status: Submitted [https://github.com/nxp-imx/bcu/pull/42]
-AI-Generated: Uses Claude Code
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- create_version_h.sh | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/create_version_h.sh b/create_version_h.sh
-index c3f86f7..ac688dc 100755
---- a/create_version_h.sh
-+++ b/create_version_h.sh
-@@ -1,3 +1,4 @@
-+#!/bin/sh
- echo creating ${1}/version.h
- 
- if [ "${CI_BUILD_VERSION}" = "" ];
diff --git a/meta-oe/recipes-support/bcu/bcu_1.1.132.bb b/meta-oe/recipes-support/bcu/bcu_1.1.134.bb
similarity index 84%
rename from meta-oe/recipes-support/bcu/bcu_1.1.132.bb
rename to meta-oe/recipes-support/bcu/bcu_1.1.134.bb
index 385a3f20c9..ff3c10f35f 100644
--- a/meta-oe/recipes-support/bcu/bcu_1.1.132.bb
+++ b/meta-oe/recipes-support/bcu/bcu_1.1.134.bb
@@ -9,10 +9,8 @@ SECTION = "devel"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=884d48c2aa7b82e1ad4a33909fab24b6"
 
-SRC_URI = "git://github.com/nxp-imx/bcu;protocol=https;branch=master;tag=${BPN}_${PV} \
-           file://0001-create_version_h.sh-Add-a-shebang.patch \
-           "
-SRCREV = "c16f6047f523b5eaf8085215fd327eef8bec1daf"
+SRC_URI = "git://github.com/nxp-imx/bcu;protocol=https;branch=master;tag=${BPN}_${PV}"
+SRCREV = "c1296a83a0f13dfbfa9e0c6ca4e1835ba3e50736"
 
 # bcu_1.2.1 is a stray 2023 tag outside master; releases are 1.1.x
 PE = "1"
