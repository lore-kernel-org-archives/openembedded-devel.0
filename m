Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1957.1796453662678693721
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lKHFVn0/;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so2354913eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453662; x=1797058462; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9dAEku7oa6epCcov5ZQsRS/MhN4dXuxyEvT79h8GdHg=;
        b=lKHFVn0/he2dGaGJC+yLwMxmk2KF8ojUdPt/5h8dCB4Y++5c25uCjnH4MrogNNpSv9
         Em0ZbJtg+Csu+uuxaEnF/ovLi6u9BtywSoMapc/zSqBt15zWz9XIQrqqnUnP8nNtzM5a
         SXtjyU84Vi1IP6Vp0j9BZLD2YobQh+DCzNHkSxXQCq8V9q+V7j/7EClyhQ2C4vdYvMIR
         UO/4iYl0nR7SSaI8Fn0/pbvV6jzgFT3hXVoH1/It06blrQEx4N+HQrWEy9fzXZ+LQlJJ
         5fYAZso/tMHqmmlKeRdqCL7FaOrp2tsELkQrJJLUz8ou/4qSbDLWyUhi5LMVa/VDevyc
         lWGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453662; x=1797058462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9dAEku7oa6epCcov5ZQsRS/MhN4dXuxyEvT79h8GdHg=;
        b=oUqSvn3ppAuzOEr4ZfgC0GEAX1+lCiDE7osIBs42a5ctvB+Cyb07V8MzWcIev95GOA
         /xXXeMNgooXCC3sbgVUI4CusJyB6IFAMqpTiMeauTPmqzlZFztI4OsI2CdKkEtH4zqfL
         xSO8Qvl5ivAGgmHjlmtpZSz5Fr8z3C78d1GPYPZRl+hqOTz6B++BrFFzakrDw7JMlQ7g
         fs+OvEfTE1UXrF+8HFueGzlOPVIxjeaAje1iK9HFpYyHJK0PSzzOJJ0YfJvboblvXimV
         mH4lgQZfzGJQnKdLlJuuFLdd4nALFv4C/JXdUSvP7vL276VqA63jIBBsFOIWtk32xBUN
         0BIQ==
X-Gm-Message-State: AB4q+uGeFxDYMmK054VOoN2hfGukctp/nxS7CleQgY/u+VMyiGise11z
	/ff2yyPAL4NqERsQWB9gjQZoy13JEfQFCM4oGcFHLWqzq/mdVgMeGK6uUh5GzO5H39U=
X-Gm-Gg: AZFdTZeE0OXcTxXhy8vlELdm1WI/m+Jfiqv70SzWC1pxAB2DvtRxKQAvMpoFJj87Rq5
	eslaPYnJxopGTOk6ww/ssDGry3WRN6owj4Gb4ToP3qAha5BKpkUk501PkdFNuc5K1NE7X/cZIVB
	n6LuTrhsIRXy8jiZH2NNQY9BbGFcxBgZ5vfenp+FSpemskVLhTldiL3kGwhIPLR2n1yCVpOstW+
	XkGYli5Q7C0I89Xo4mbztngtQZsyvvSEUhI75PACwyZxHOnTR+nwTthDI15Q8SvSKSjhj8/Jcdo
	E5LVmOd/kYKCSnoD81jMIZsdoBR0YEOuJcDWqe/SeSJRDiFmf6Nq3VxOvWvpzWXJj75Pj0Gbp+U
	mmaUzmgbrKCMdIjwoHEaeX5HgHnOQs7kGTibK59cDVtwAcWKhCtuzcPuEjfNA3grUDzOfoz1cG+
	XXdaiC072kzzcKnInzUw2JkZDXqF1mzRKHJvjS2alklqm8dk1cK5riymOeUk+CNErlZiqOCg044
	EuUX+ncf2GOyK1UCoIJ8qiLJ81ETr71PrdfLahmN7WACylACVpIm1GAVITqEYXJiKkPb8emgnIn
	LgjN9Lwaeg3Iq3hDQfHewdVm67IDK1ERp73SNCAyvN1XDwEq7cN6SBw7D1PHybK4gQqvdrtZhuh
	J5GfnZgqRTviUmbSRSgOBbl9UhJCwS41BaNQC2x+hFzcOI7eIpmzl4nZL2RU3IflM0ryODIqJR2
	aVremLaHGghkREqO9vB7Ov/R8gVKORpdTWzrxgQvXGNEW/S85gm2S6/q9Dq8aBQlWxYDMHly6ie
	oBP6rWSFcbHEwnEYiInSevZvSdPGwWGGrqdKpFydUqGxobbvehsFrls/I+h+HR5S++s89J1iaV6
	W+bN
X-Received: by 2002:a05:7301:6f0b:b0:387:474a:c46c with SMTP id 5a478bee46e88-38752139e7dmr4340598eec.12.1796453662048;
        Fri, 04 Dec 2026 22:54:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 6/6] libao: Fix the PulseAudio plugin build
Date: Fri,  4 Dec 2026 22:54:13 -0800
Message-ID: <20261205065413.1022724-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134096
Content-Type: text/plain; charset="utf-8"

configure finds the PulseAudio plugin's libpulse-simple with
PKG_CHECK_MODULES, but the recipe did not provide pkg-config, so the
check always failed ("checking for pkg-config... no") and the plugin
was silently left out even with the pulseaudio PACKAGECONFIG enabled.
Inherit pkgconfig.

With the plugin built, ao_pulse.c fails with clang because nanosleep()
is undeclared. Backport the upstream fix that includes <time.h>.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...issing-include-warning-for-nanosleep.patch | 24 +++++++++++++++++++
 .../recipes-multimedia/libao/libao_1.2.0.bb   |  6 +++--
 2 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch

diff --git a/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch b/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch
new file mode 100644
index 0000000000..569110bf19
--- /dev/null
+++ b/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch
@@ -0,0 +1,24 @@
+From 1f998f5d6d77674dad01b181811638578ad68242 Mon Sep 17 00:00:00 2001
+From: Tristan Matthews <tmatth@videolan.org>
+Date: Sun, 15 Jan 2017 12:15:07 -0500
+Subject: [PATCH] pulse: fix missing include warning for nanosleep
+
+Upstream-Status: Backport [https://gitlab.xiph.org/xiph/libao/-/commit/1f998f5d6d77674dad01b181811638578ad68242]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ src/plugins/pulse/ao_pulse.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/plugins/pulse/ao_pulse.c b/src/plugins/pulse/ao_pulse.c
+index 9835273..2d10d57 100644
+--- a/src/plugins/pulse/ao_pulse.c
++++ b/src/plugins/pulse/ao_pulse.c
+@@ -30,6 +30,7 @@
+ #include <assert.h>
+ #include <string.h>
+ #include <signal.h>
++#include <time.h>
+ #include <limits.h>
+ 
+ #include <pulse/pulseaudio.h>
+
diff --git a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
index 9e251d0839..3abdd8cad2 100644
--- a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
+++ b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
@@ -7,11 +7,13 @@ HOMEPAGE = "https://www.xiph.org/ao/"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
-SRC_URI = "http://downloads.xiph.org/releases/ao/${BP}.tar.gz"
+SRC_URI = "http://downloads.xiph.org/releases/ao/${BP}.tar.gz \
+           file://0001-pulse-fix-missing-include-warning-for-nanosleep.patch \
+           "
 SRC_URI[md5sum] = "9f5dd20d7e95fd0dd72df5353829f097"
 SRC_URI[sha256sum] = "03ad231ad1f9d64b52474392d63c31197b0bc7bd416e58b1c10a329a5ed89caf"
 
-inherit autotools
+inherit autotools pkgconfig
 
 PACKAGES += "${BPN}-ckport"
 PACKAGES_DYNAMIC += "^${BPN}-plugin-.*"
