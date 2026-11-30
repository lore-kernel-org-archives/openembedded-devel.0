Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42639.1796073562242123038
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LVIJ1Txy;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so4918480b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073561; x=1796678361; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ah0SYZ10Ka0/NnpicUbPZmumenreOGgm7uWQEUYl/1A=;
        b=LVIJ1TxyqUmLW2VD45oNccuo3LUCXmwQQrteuY4kXuA07TfJvfKUUEHCVG0tBKTRpa
         HF+EBPdyLOE42wZdfkVzGQ3NWP2V9pdm/YjDsrFmPAGx7S8rYD4UkEL3d2CsyqBxvZI7
         9IWagCa5JMAdAn+wDk/5gwJwVsaZx1IRUe7Gh45XpYaon/qIuBfQfMZX1JnYQM30VJ4J
         8AY2+vHfwOoa4Z2lcrHAqvF+9o+bQXLqNb/2+VZQknNPCm5zj8kqz39KJ6DC9mPDXwQp
         SfFkrAOyXEIfR3qkc01Irr/p5z4O2UYIhj7G+1+QAv46cG90evo9sF0rT3laEZ8g42da
         xNIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073561; x=1796678361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ah0SYZ10Ka0/NnpicUbPZmumenreOGgm7uWQEUYl/1A=;
        b=KYOf+O5dRR+fi7V9Pm/EPkMit8WXFZeBAj0oBKDpCs72p1jaUH3UNZBY+2E87Q+hQw
         UnDlswsUZZLpfXv9M06e3CBVtLt7fj8kXCpgAjDM2Tmt1yYUXbqGRhnkA63x2HJQDFgn
         2HeCBvvHu8yTEneS00bEi3ApxS2Rg7RTxZjbccctWrY6uSzr3Se15f+yTzwSiQHdeRPy
         iBbLBgMNkKMN3IwSeNoZTKST3Hr2zbnk6dIj12E7lQim1iR0QVl4H0krF1fE62MdLR0j
         rLqzZv02dWr9p+8oyS7xoeB/xsSLRqolRxcwyHYuElAGZ5A+U6dr99fviF1O5mwh0EG2
         3ygg==
X-Gm-Message-State: APuU4Z+aA1PJJXGMOL6RGN1nTCZt/4yJ3aKvlhJHhNFFnJszXUPP7u1E
	5SzzjVrzMQkqDx5c8pnHhU/+fG2xKApiCpn9Rk4ygpVjgyVAO/gPvH3gwxbb6/Zq
X-Gm-Gg: AZFdTZfS+EVpOLB0v6V2b9Gk3Svh57t4H2dWmmF2P9wCgNKH4FQWaGgtFPQJh9V8frJ
	28c89XlVDysELIK7AZbR4lH4lNK1Mp0uL4BH3zrX0QwuPcxg1zunma5MatzJ8gCLa7h1OMD9kIz
	0F6VSo0ArWd/yoyZlsH3FG5AwrycyUNDOCjhd7IlGd1TmgaROJrPxK5oSp7Cu5Bd7dkdgPlIJ1t
	LK/H0+T4t3qetrKyHNalW+y8bJMF59uxIkKVLIXrR3jLSbHQqhC8KIinIjio3cMAdBC+7tWB8xn
	XiIUO5OPFhOSYcEhFC/Mq5IFUfPtvhc+gGkYYmIvHKTqFG6ADoKTgsGTy2imzqeucC/urau7ps/
	e2EDqvFZx+Qk8mpl71Hg+r/RW/9UQn1/H15X+f01TnwaVDezenp/B1wFmoHuPttAbddyUiyTeg/
	TQTjDf3LP3sPw0XUIGhaVekJy+SBhvGH6WyyxSLWvUIY5/bd97HAzvD3bEFKsy6qPgITbtFZV5u
	m0TQNFJ/a7t0xIs60CetaDVrm0WRYJ2Enkfyanw8v8KxhCuW+V1eNE/VmYKHZ73EWpuKT0lko0K
	Q3THnAFc4YQY9xeuxx9HF766yn7+U16iEQuh6YgbK5IdwUd4AzjBc9AsGNck+600FeOYJTn1jXx
	iH6sDSpob4qtOaY/uhzhr8xZhGjH2e+HqY+W/8Yrc4ccMHJjRLna5qPheIrAC4vj/B6e+asBjCq
	6DDyXNdh7S68vd9RVrF/I1kJX/OWGGhPhhIZvWxu7ptV2tkEpsmQz/FkOn4WF36maCMVA4NL4Jh
	ypeuIDI4EiH139mHOMyu0lZS2a8ynsYFF5Ke2vI/Qmz2V3vP+zZ11vHPkQVPyCHxaXWbf3+n0YI
	9zL+
X-Received: by 2002:a05:6a21:4a8c:b0:3f2:acd9:132e with SMTP id adf61e73a8af0-4014db57e24mr33278091637.61.1796073561515;
        Mon, 30 Nov 2026 13:19:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/9] libplist, libusbmuxd: Drop the _git recipes
Date: Mon, 30 Nov 2026 13:19:08 -0800
Message-ID: <20261130211916.1887290-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133598
Content-Type: text/plain; charset="utf-8"

libplist_git (2.3.0+git) and libusbmuxd_git (2.0.2+git) build old
snapshots that are older than the release recipes next to them,
libplist 2.8.1 and libusbmuxd 2.1.1. Nothing sets a PREFERRED_VERSION
for them, so bitbake always picks the releases and the _git recipes are
never built.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libimobiledevice/libplist_git.bb          | 42 -------------------
 .../libimobiledevice/libusbmuxd_git.bb        | 15 -------
 2 files changed, 57 deletions(-)
 delete mode 100644 meta-oe/recipes-extended/libimobiledevice/libplist_git.bb
 delete mode 100644 meta-oe/recipes-extended/libimobiledevice/libusbmuxd_git.bb

diff --git a/meta-oe/recipes-extended/libimobiledevice/libplist_git.bb b/meta-oe/recipes-extended/libimobiledevice/libplist_git.bb
deleted file mode 100644
index 82ff08706e..0000000000
--- a/meta-oe/recipes-extended/libimobiledevice/libplist_git.bb
+++ /dev/null
@@ -1,42 +0,0 @@
-SUMMARY = "A library to handle Apple Property List format whereas it's binary or XML"
-HOMEPAGE = "https://github.com/libimobiledevice/libplist"
-LICENSE = "GPL-2.0-only AND LGPL-2.1-only"
-LIC_FILES_CHKSUM = "file://COPYING;md5=ebb5c50ab7cab4baeffba14977030c07 \
-                    file://COPYING.LESSER;md5=6ab17b41640564434dda85c06b7124f7"
-
-DEPENDS = "libxml2 glib-2.0 swig python3"
-
-inherit autotools pkgconfig python3native python3targetconfig
-
-PV = "2.3.0+git"
-
-SRCREV = "2cd858c679d25633077ca78b67182a9b77653816"
-SRC_URI = "git://github.com/libimobiledevice/libplist;protocol=https;branch=master"
-
-
-CVE_STATUS_GROUPS += "CVE_STATUS_LIBLIST"
-CVE_STATUS_LIBLIST[status] = "fixed-version: The CPE in the NVD database doesn't reflect correctly the vulnerable versions."
-CVE_STATUS_LIBLIST = " \
-    CVE-2017-5834 \
-    CVE-2017-5835 \
-    CVE-2017-5836 \
-"
-
-do_configure:prepend() {
-    rm -f ${S}/m4/ax_python_devel.m4
-}
-
-do_install:append () {
-    if [ -e ${D}${PYTHON_SITEPACKAGES_DIR}/plist/_plist.so ]; then
-        chrpath -d ${D}${PYTHON_SITEPACKAGES_DIR}/plist/_plist.so
-    fi
-}
-
-PACKAGES =+ "${PN}-utils \
-             ${PN}++ \
-             ${PN}-python"
-
-FILES:${PN} = "${libdir}/libplist-2.0${SOLIBS}"
-FILES:${PN}++ = "${libdir}/libplist++-2.0${SOLIBS}"
-FILES:${PN}-utils = "${bindir}/*"
-FILES:${PN}-python = "${PYTHON_SITEPACKAGES_DIR}/*"
diff --git a/meta-oe/recipes-extended/libimobiledevice/libusbmuxd_git.bb b/meta-oe/recipes-extended/libimobiledevice/libusbmuxd_git.bb
deleted file mode 100644
index de480dacbf..0000000000
--- a/meta-oe/recipes-extended/libimobiledevice/libusbmuxd_git.bb
+++ /dev/null
@@ -1,15 +0,0 @@
-DESCRIPTION = "This daemon is in charge of multiplexing connections over USB to an iPhone or iPod touch."
-LICENSE = "LGPL-2.1-only"
-LIC_FILES_CHKSUM = "file://COPYING;md5=6ab17b41640564434dda85c06b7124f7"
-
-DEPENDS = "udev libusb1 libplist libimobiledevice-glue"
-
-inherit autotools pkgconfig
-
-PV = "2.0.2+git"
-
-SRCREV = "36ffb7ab6e2a7e33bd1b56398a88895b7b8c615a"
-SRC_URI = "git://github.com/libimobiledevice/libusbmuxd;protocol=https;branch=master"
-
-
-FILES:${PN} += "${base_libdir}/udev/rules.d/"
