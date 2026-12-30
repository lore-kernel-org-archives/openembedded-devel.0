Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8694.1798599030946183050
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iTTViEB0;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so13119275eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599030; x=1799203830; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=veap213dAU80vjKvW9Wt+dOxHhsX3AsNjlA/NA6+UEU=;
        b=iTTViEB0ROXUbHt36s19pkDpmiidMo4Fs5apTWQ/DVSeI6rj0NDHxEJYGoOPU6iMk8
         VNYXqmkyLwTK8PzfpHxKgWPddRSubEnKmMybDYttwGH9YfiwYsxZNb6P71dSUOWn/DsC
         ZXQkOngsKZXqCwxX4p/9dVOnaQuA+Ko2tUgZ21MkKmabUoz/BY/c7kOphWbJ6MnTfIhF
         WjidSoqfrrObORCuNTV93P4if2edCUkymND2Whk/GOaEr8r9+MnQMkCAuaXNFAkFhNuf
         olmp/jZTLLxskoCaRee59ir4OZfdMk2hY9ycmM86uoR94J5Mne/ndTxMNEjvELqlgvF3
         UA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599030; x=1799203830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=veap213dAU80vjKvW9Wt+dOxHhsX3AsNjlA/NA6+UEU=;
        b=cS+1vwbGwy6mtgKUYyQ8qTrLISI2uUwLLDHgES4nvTspDePvvqcJYMctOvYKiA+0pJ
         5Q/azqkyhokzx8HUGBaf5A1dwuCoM9oJEFlkge/8ITCCjNDzlGiSt7PdP4m9gWXiNS9R
         xZztGk3ZicMeRzWAL8Y+irq1+1zQ91JCNh923jm5y+eB/VrUBQKLCCddxu9G5us0WLzD
         coRN3bP/fwuZLz4mOyDnsnZCTq6Vo+c75pNOdaTiHU+EQiUtSGqYfYt3DcB54QjaTlcA
         MvZpKN6sCCdBDCMVCr3ELt/znjK5vrMvgoTGy7Is9/FyZSzucCjokLJF/kBg0djl54Zx
         eb3A==
X-Gm-Message-State: AB4q+uHZqJRU7Wktih24DKvgFjOpuzVu2tF0bs2uTR2zhWYcsvRtDAWD
	bNb/Y/luKo/BCLrcjB/v8KoClFd06R+y0hCzH4fvyWSu+M9ITYSGtBUmsJxE+801F8U=
X-Gm-Gg: AZFdTZfHn1ypqAKvObV548VV6XtG4DWPoq1mWYQQAq3HBHy0kFZv3dN2yWKOJNIHJND
	BKqlUk+yy5+G7txqC/YB3APtKkjtJE3dQkBukxVXa/WUYnpEkGKRoBZXbTJZiC1PhAssgN7uXOZ
	xn1hcQFCkkO7SCr42dxfUZTKqn36VHEwd+FH+qbGyvhjgVV7aQm11DafCxspPoJPpzdWcuFGeZq
	XFonX3JxTvEaM4zjiekwHxGcqrqnXECZJCppiN8j/dV7KtW7HciRYts9O7tYn1qHULK+tFhlhDv
	SFT3AdLz42VsHD/dxIvcNfmaO+zKXAwk46hOX+JORzD3OzB8PxDI9r0jt07pL2SUota24M8brqV
	+AzeogFXL2EqUzoxT6d3OP+8V7SkmiSDCOWscb/2Z76L8RaRYW3ZZNIKZlRhbev74Sm+iw4Bxsi
	DtoqxMHNalW/FtipyNhJYN+FWNhlZJJjbWQgH7ft6Rqjs710pUygIaMutTLKJBL8E0qC2Oacxtd
	0wXckeu/DPDE6SbdGXaiQbYQTjw8YVEedSZ8jDfZZMeYsCGCSHDLg8hKlx987k1xGlXgXqnKJ28
	Q0Yq4+hadkZnv6Tf8dVgO7fMQ2OOYQFarSnegwflgZURROXXkLSTLezY3R81zmAY8Vk9YvLSdTm
	ZagstLXGPGV+hoUtyiG/o7J4Tg3swbOjbSwlwvOVdxlD+nhxqXCgaJ+U0iDHMnHehdjGnQ+2ZlL
	qFsjB2t1AOYGcnue3uTWrqiOq1I1MtG8sU3dR/RlR9WAkogJwP0kEK+jpPiddjgKGpZebG3RwoS
	PbxmFcAeVgoufo9CMPZ3hSfzcivvdgXFoQHA69/mc5aHrJ/vm5BK+qRdtPtiroiQA/JDCvFdsLz
	V3f0cd6mHnLsgLx7Sw==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr30649885eec.25.1798599030188;
        Tue, 29 Dec 2026 18:50:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/6] ledmon: Upgrade 1.1.0 -> 1.2.0
Date: Tue, 29 Dec 2026 18:50:22 -0800
Message-ID: <20261230025027.67153-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135155
Content-Type: text/plain; charset="utf-8"

Supports the kernel NPEM driver and uses it instead of direct PCI config
space access when the kernel has it. Adds persistent drive IDs to libled,
AMD SGPIO slot management, newer Dell systems and more SES LED states.
Fixes crashes with removed devices, wrong matches of slots to devices and
failure LEDs that stay on after a drive recovered on VMD controllers.

The project moved to github.com/md-raid-utilities and releases from the
main branch. Drop the sys/select.h patch, dellssd.c does not use select()
any more. Add a tag regex for the upstream version check.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...include-sys-select.h-and-sys-types.h.patch | 34 -------------------
 .../{ledmon_1.1.0.bb => ledmon_1.2.0.bb}      | 11 +++---
 2 files changed, 6 insertions(+), 39 deletions(-)
 delete mode 100644 meta-oe/recipes-bsp/ledmon/ledmon/0001-include-sys-select.h-and-sys-types.h.patch
 rename meta-oe/recipes-bsp/ledmon/{ledmon_1.1.0.bb => ledmon_1.2.0.bb} (75%)

diff --git a/meta-oe/recipes-bsp/ledmon/ledmon/0001-include-sys-select.h-and-sys-types.h.patch b/meta-oe/recipes-bsp/ledmon/ledmon/0001-include-sys-select.h-and-sys-types.h.patch
deleted file mode 100644
index 833f38a042..0000000000
--- a/meta-oe/recipes-bsp/ledmon/ledmon/0001-include-sys-select.h-and-sys-types.h.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 2ee8796db5019341b774bcb4f7d0944d89e1845b Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Tue, 9 Apr 2019 21:26:55 -0700
-Subject: [PATCH 2/2] include sys/select.h and sys/types.h
-
-sys/select.h is needed to provide fd_set definition
-sys/types.h is needed for ssize_t
-
-Upstream-Status: Pending
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
-Adapted to latest release - sys/types.h is already included in the project.
-
-Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
----
- src/dellssd.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/lib/dellssd.c b/src/lib/dellssd.c
-index 7b8d431..e97fe45 100644
---- a/src/lib/dellssd.c
-+++ b/src/lib/dellssd.c
-@@ -13,6 +13,7 @@
- #include <unistd.h>
- 
- #include <sys/ioctl.h>
-+#include <sys/select.h>
- #include <linux/ipmi.h>
- 
- #if _HAVE_DMALLOC_H
--- 
-2.21.0
-
diff --git a/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb b/meta-oe/recipes-bsp/ledmon/ledmon_1.2.0.bb
similarity index 75%
rename from meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb
rename to meta-oe/recipes-bsp/ledmon/ledmon_1.2.0.bb
index a4d27eec55..4c684c041e 100644
--- a/meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb
+++ b/meta-oe/recipes-bsp/ledmon/ledmon_1.2.0.bb
@@ -1,9 +1,9 @@
-SUMMARY = "Intel(R) Enclosure LED Utilities"
+SUMMARY = "Enclosure LED Utilities"
 
 DESCRIPTION = "The utilities are designed primarily to be used on storage servers \
  utilizing MD devices (aka Linux Software RAID) for RAID arrays.\
 "
-HOMEPAGE = "https://github.com/intel/ledmon"
+HOMEPAGE = "https://github.com/md-raid-utilities/ledmon"
 
 LICENSE = "GPL-2.0-only AND LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3 \
@@ -15,10 +15,11 @@ inherit autotools systemd pkgconfig
 
 SYSTEMD_SERVICE:${PN} = "ledmon.service"
 
-SRC_URI = "git://github.com/intel/ledmon;branch=master;protocol=https;tag=v${PV} \
-	   file://0001-include-sys-select.h-and-sys-types.h.patch"
+SRC_URI = "git://github.com/md-raid-utilities/ledmon;branch=main;protocol=https;tag=v${PV}"
 
-SRCREV = "f70201d255b667de00f15880e99732699df6dce0"
+SRCREV = "e2966a1a1ea2cf6f633dda4fa38179b6a91bd2df"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 COMPATIBLE_HOST = "(i.86|x86_64).*-linux"
 COMPATIBLE_HOST:libc-musl = "null"
