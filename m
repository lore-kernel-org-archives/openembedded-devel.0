Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4818.1798097484996754593
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=akojEgbJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so2037219eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097484; x=1798702284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py5HfK6gzkXEme9P2NbxRCs8fpoMZ2rJ2HvtVRm1FiY=;
        b=akojEgbJZ0xBG1Vf8zKn6/DwXivp4IpLARApbc24qgIAdhv9Souk5yXEYgbbBtvksg
         Bjhb4Msu43eiBw9QyM0PMf3sOH9FmZMFIM6qXVJVNHVS45suypP05ufE0cjY6Ts+TFni
         Us1m0wxbXj88tHm9800P4c3AnucCxFgxHHn2zQfofZn+4SWfKoighVaEPAhZQovbSsyS
         FIgCdlUgxd9j7zCskYmVrKMcFzxCDVHBy9glO+5knZRlCqfNkEz2S1nWDt7HLZJGzf8y
         yiahdtnjLbqEY8VELOEXsHLHftAasMucCEIuR143VJs7igSVMIxF4cQFrbVeIqp3r/3s
         xQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097484; x=1798702284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Py5HfK6gzkXEme9P2NbxRCs8fpoMZ2rJ2HvtVRm1FiY=;
        b=XRpe1XPwE0ZF0iDaWP6r0anAdj2RB/z3d2S146sefYweCuUYxLm9ryPy8mEMGW7qnH
         yQtbXhlMiz6Ey54yJLcQYQ91XfP5xVPHugmlyURX9PtEzkleihsve4U+wts6Q7jphSAD
         mOToOGqKom0j7KvqlfyLsHtQUlw4cnReZ16QCeWEfwglU9YpCP6w+YRktEhHMbnLIXnF
         X+rk/IEo1CXg0E0X5SiRqhKaY2KSKLahK2h5qEHncYCVHkcollQ2wFtwoaqErU6PVBj8
         GCq/R/TyrpVX2gNGUnfet5rAFD9q2S0c8fZc0L5U/eT/NVgf0IAQZk+k3kFU7QQrvHZv
         wdrQ==
X-Gm-Message-State: AB4q+uGco+fn4O3uHYOQV2jedCj5qKle9dhldJLbMMUvsYZJEfZB26Ck
	EX1bt2Zt1a/IT2kZ3LwF2wqfltYU+6Fc2KEjROVpQwEWnJsOzYIw01LfQNeXklALj0YRbG4O
X-Gm-Gg: AZFdTZeYzQTNoPxp8eRfho7mBCrYyw0LfLYip1908kW8Sa0KrOzP5ah00U3Gj8ZgNNd
	aKl7CPGNZbT80NDxWCaOTBoN/VUcKeqSjyKCZGVVLCxU5sZH16WZbcAZOc8IMwy4wWLqpetDYGe
	N4DRQfGaICspNsK0v7IEzd6mlMT2ciKEcH6y42a47zmamvlUt3wBbfmiDnnuXiM3Am1FMsJklqX
	ZzHcIO4LVkFf8mRamRBaQGjpo67NVqYKHTGrlBVbeCua3FpJfu5OSOxXl19KWfQODSWBqdcibJs
	lIf+DFQ8V0tq70q8zHwpqVDGfdnKmaJYNtXOWMyneRjZKmCNtdXqgDDZC0X+PleH1v5FVLuRONa
	rMV2Eqvj2tGqMiq2Lda9KkIinLkZju/Mte0JkxJPxblkyQMGjdvCiKfpNP2wAOx8xFyxHez/Z7k
	BYMPArZQjNela2C2p/MJP8pKl1A3OIDADh6N9n4ZmmALicH+7NLGEfp9AhW+YFVzgD/F70wv8iV
	wiEXmYgD9rid5U2dKVW9wZ9vPH1OK9PDfFFlGvm3kCf5pr3malakaUbQecSjgsY+8a29zDEzQdb
	TLQo6JY5DO6ti0aunYPpPXfD/fF0M6yQCPJdKXgkkdGpMx58EtktEv/WIsrNB6k3qgB+cBGWWus
	KgWtSle17M2EMOVBlS9kpxXbXzDjjeXCQ9xaCsvOEHrB73qMku35GxIwqQ1cem+PzZN5T2HW3aQ
	GPFhLmldUnFRTRDvKPlcVulobPN/g/uQ7WAK40o7asEU/LrMQLJcHFONzj5RsNv9j0jsnfmacV+
	g0hQbhkq29re3BwHuI8pBgtXJPdHR8g2yPjO1c5m/US5+T9Y1VKcGskK2i+mBILpFKZr+hNG/dn
	gSpe7c8BdGMvqKHpOWKDSv75zQ==
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr11520097eec.28.1798097484223;
        Wed, 23 Dec 2026 23:31:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51967294eec.9.2026.12.23.23.31.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-gnome][PATCH] evince: Upgrade 48.6 -> 48.7
Date: Wed, 23 Dec 2026 23:31:22 -0800
Message-ID: <20261224073122.706845-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134983
Content-Type: text/plain; charset="utf-8"

- dvi: fix a heap overflow loading PK fonts with large character codes
  and reject character codes past 65535
- quote the document name for Send To
- fix the action menu staying open when changing to fullscreen, and a
  sidebar leak

Drop the __GLIBC_PREREQ patch, it is part of this release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../evince/{evince_48.6.bb => evince_48.7.bb} |  3 +-
 ...__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch | 36 -------------------
 2 files changed, 1 insertion(+), 38 deletions(-)
 rename meta-gnome/recipes-gnome/evince/{evince_48.6.bb => evince_48.7.bb} (91%)
 delete mode 100644 meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch

diff --git a/meta-gnome/recipes-gnome/evince/evince_48.6.bb b/meta-gnome/recipes-gnome/evince/evince_48.7.bb
similarity index 91%
rename from meta-gnome/recipes-gnome/evince/evince_48.6.bb
rename to meta-gnome/recipes-gnome/evince/evince_48.7.bb
index 0def7f0eaa..a805adbb22 100644
--- a/meta-gnome/recipes-gnome/evince/evince_48.6.bb
+++ b/meta-gnome/recipes-gnome/evince/evince_48.7.bb
@@ -33,8 +33,7 @@ REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'open
 def gnome_verdir(v):
     return oe.utils.trim_version(v, 1)
 
-SRC_URI += "file://0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch"
-SRC_URI[archive.sha256sum] = "94aa305ecab7588fd72862489bb1cc75148a8f3a5f993ed33e6a30d2671c473f"
+SRC_URI[archive.sha256sum] = "a8f2a33fd417a9def45373ed2254a3129c702731115682471b457da047b6b830"
 
 GTKDOC_MESON_OPTION = "gtk_doc"
 
diff --git a/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch b/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch
deleted file mode 100644
index 14e7bf5c43..0000000000
--- a/meta-gnome/recipes-gnome/evince/files/0001-test-Do-not-use-__GLIBC_PREREQ-unless-__GLIBC__-is-d.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Tue, 15 Dec 2026 09:50:13 -0800
-Subject: [PATCH] test: Do not use __GLIBC_PREREQ unless __GLIBC__ is defined
-
-The preprocessor parses both operands of && in an #if, so on libcs
-without __GLIBC_PREREQ (e.g. musl) clang fails with:
-
-  error: function-like macro '__GLIBC_PREREQ' is not defined
-
-Nest the version check inside the __GLIBC__ check.
-
-Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/evince/-/merge_requests/891]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- test/test-ev-backends.c | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/test/test-ev-backends.c b/test/test-ev-backends.c
-index ed9a7b1..6a11b2f 100644
---- a/test/test-ev-backends.c
-+++ b/test/test-ev-backends.c
-@@ -19,10 +19,12 @@
- 
- #include "ev-test-utils.h"
- 
--#if defined (__GLIBC__) && __GLIBC_PREREQ (2, 33)
-+#if defined (__GLIBC__)
-+#if __GLIBC_PREREQ (2, 33)
- #include <malloc.h>
- #define HAVE_MALLINFO2 1
- #endif
-+#endif
- 
- #define RED   0xff0000
- #define GREEN 0x00ff00
