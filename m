Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24115.1796918686671742644
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=pjPZgiQA;
 spf=pass (domain: konsulko.com, ip: 209.85.221.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1378582f8f.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918685; x=1797523485; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQHnL1fvrqyTFfwiuKjWEq7vV2X4i4emMCI8he5R1V8=;
        b=pjPZgiQAnBuGr540YaVpSa5Na1NWsdMzSnPmMTQQZxQlY1CoLm57xNnqJ/PWmfiF7k
         UZCkwbSDcNjkvGdaGl6Aufl1oGmC9ZB/wqHoH7coO+n5c57o9Z1JBfuLXbFQfjIPQz2W
         12/bxfKx9qo+z37gylYzcbROXsZrpX4DBXh54=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918685; x=1797523485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQHnL1fvrqyTFfwiuKjWEq7vV2X4i4emMCI8he5R1V8=;
        b=zYeAXFEU7ffxsZeYDAKci1ja/qMoZCxot6D+3ImcVwDqmLEGN+ZWEZ2DjkWHyyxUqG
         19pRXTVA7TVR0mikXu+X9LOL38wuZ1Xd0SlzVJ1IM5DZDgQ60DZWySF9lr5g1Gs6a6XJ
         k4SkDVsge+RSVDkO7yTc3rGFv+j4IMYswyemMvMNVOx5wjxUlJOULv11gJoTYF16VW4P
         T3kGX3bIDBbBWKFHbjBQuUnIWiRsdd7UK0ZCofXPWf9spmT6vr5ibXuKc70752cWMCvV
         vSND7ADa4XnW4ostletUuoe2WNbNmdWFktMviA0y1DyWAzjbVZcZfJGXlCgLhHsK1vmF
         SboA==
X-Gm-Message-State: APuU4Z/SVQVYThlFB3EVei/x+luR7iBNp8Eqqj/PFyhGxKAOX2M/LK20
	uCMgkS6GsN/0lyo4QWkuw1KMKOhbc7gNNFKMKs0yIKW1o2w06JUiOLlGIqOEC9ojbQ02wbJaX2P
	niCfV
X-Gm-Gg: AZFdTZeROsCCSOE8cb4kfiLu6iilRIEwgA4oCa/7RRaVd24bfRzteEMmB7gDBgG76Kn
	k/d14C3JKd2Pj1tMT40wMOGajETwSLMUZf0bE67oiDClULduHrZ7/ZBetBOun0+d+nuEnGMdD/B
	+WZFUA3ImF+seZRLCddTE9qqrk1SBDzPl61soDge4w4mi1LqfFIqBWTOXL9XwATYRTGV6qhmnfg
	pbAv8VtW5dQX+c8Y+D2dkq9BiY+S9uxz+xxwzf8++j+qmxd20Z1m1lWOGpT9G2Tl2sKWhTp14R2
	Nj1P/S/6M9NZByoayngPBJjIJQfGCUiVlwc9ODtCOhJO1tSBYLDmmCv3uVrK5ynSOrXwDD5Neab
	zUWFm3XZSg/a54kP9wrLNwhxgHnGwYmPbHMwZiBPOkY2vbp1JbYLbhnPcfH7OFgVZNDwRwiXUQo
	SgF5WKYuEes0bv5dqUsrBaXeaR/J8ASDZvx2ReMhgJ2Eb3YBIl4RzYTccYF8ZKgAkDPKuzeLu2P
	kX6jqsqeFGNrKuxRcXvJ9QaU/+gxIa0q1bqbo9dwdnXdoU2W2atcko89nprMjKMowrHVPRSqSjG
	1cYcMk+MTI7gF9xIrZOqvZk0mHff3Z9yrecdTZaVu454zmkJLOpgBPkrfCtKZ0XO7Ieq9oSZ7M+
	ypRk+Dk9kx0n1/GT0fYsWWCoQaIMEVTMM4HKzg6B6loT2VxRxc/JS+e8=
X-Received: by 2002:a05:600c:8010:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc1dcefbe8mr43233335e9.35.1796918685084;
        Thu, 10 Dec 2026 08:04:45 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:44 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 2/6] libabigail: Upgrade 3.0 -> 3.1
Date: Thu, 10 Dec 2026 18:04:37 +0200
Message-ID: <20261210160441.1619112-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134311
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.1:

- Bump SONAME to account for ABI-incompatible change
- Link tools with argp-standalone when the C library lacks argp
- fedabipkgdiff: Get all sub-packages (RPMs) of a build when -a is
  provided
- Bug fixes

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...argp-standalone-when-the-C-library-l.patch | 48 -------------------
 ...g-config-cflags-for-elfutils-header-.patch | 14 +++---
 .../{libabigail_3.0.bb => libabigail_3.1.bb}  |  3 +-
 3 files changed, 8 insertions(+), 57 deletions(-)
 delete mode 100644 meta-oe/recipes-devtools/libabigail/libabigail/0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch
 rename meta-oe/recipes-devtools/libabigail/{libabigail_3.0.bb => libabigail_3.1.bb} (76%)

diff --git a/meta-oe/recipes-devtools/libabigail/libabigail/0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch b/meta-oe/recipes-devtools/libabigail/libabigail/0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch
deleted file mode 100644
index 77c9beef55..0000000000
--- a/meta-oe/recipes-devtools/libabigail/libabigail/0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 12 Nov 2026 00:00:00 -0800
-Subject: [PATCH] Link tools with argp-standalone when the C library lacks argp
-
-The tools now parse their options with argp, which glibc provides but
-musl does not, so linking them fails there:
-
-  ld.lld: error: undefined symbol: argp_parse
-
-As is already done for fts, look for argp_parse in libargp when the C
-library does not have it, and link the tools with it.
-
-Upstream-Status: Submitted [https://inbox.sourceware.org/libabigail/20261113043746.2721849-1-raj.khem@gmail.com/]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- configure.ac      | 9 +++++++++
- tools/Makefile.am | 2 +-
- 2 files changed, 10 insertions(+), 1 deletion(-)
-
---- a/configure.ac
-+++ b/configure.ac
-@@ -373,6 +373,15 @@ dnl glibc and BSD include fts into their
- dnl check if we need to explicitly link to the standalone musl-fts.
- AC_SEARCH_LIBS([fts_open], [fts])
- 
-+dnl The tools use argp, which glibc provides but musl does not, so check
-+dnl if we need to explicitly link to the standalone argp library.
-+save_LIBS="$LIBS"
-+LIBS=
-+AC_SEARCH_LIBS([argp_parse], [argp], [ARGP_LIBS="$LIBS"],
-+               [AC_MSG_ERROR([argp_parse not found])])
-+LIBS="$save_LIBS"
-+AC_SUBST(ARGP_LIBS)
-+
- dnl Older glibc had a broken fts that didn't work with Large File Systems.
- dnl We want the version that can handler LFS, but include workaround if we
- dnl get a bad one. Add define to CFLAGS (not AC_DEFINE it) since we need to
---- a/tools/Makefile.am
-+++ b/tools/Makefile.am
-@@ -19,7 +19,7 @@ else
- endif
- 
- noinst_PROGRAMS = abisym abinilint
--LDADD = $(abs_top_builddir)/src/libabigail.la
-+LDADD = $(abs_top_builddir)/src/libabigail.la $(ARGP_LIBS)
- AM_LDFLAGS = -lpthread
- 
- abidiff_SOURCES = abidiff.cc
diff --git a/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch b/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch
index ebdc340118..091bcfd3ab 100644
--- a/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch
+++ b/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From deeb4254e806e34069bf86b1a9b79dd717a34329 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Sat, 14 Nov 2026 00:06:03 -0800
 Subject: [PATCH] configure: Use pkg-config cflags for elfutils header checks
@@ -25,10 +25,10 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 4 insertions(+), 13 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index a8509d7a..64fef76f 100644
+index 157fdb7..859f185 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -1105,7 +1105,7 @@ dnl By default, look for elfutils in the default system prefix.
+@@ -1123,7 +1123,7 @@ dnl By default, look for elfutils in the default system prefix.
  if test x$ENABLE_MULTITHREADING != xno; then
     saved_CPPFLAGS="$CPPFLAGS"
     
@@ -37,7 +37,7 @@ index a8509d7a..64fef76f 100644
     AC_CHECK_HEADER([elfutils/version.h],
  		   [HAS_ELFUTILS_VERSION=yes],
  		   [AC_MSG_NOTICE([could not find elfutils/version.h])])
-@@ -1210,15 +1210,8 @@ AM_CONDITIONAL([CTF_READER],[test "x$ENABLE_CTF" = "xyes"])
+@@ -1265,15 +1265,8 @@ AM_CONDITIONAL([CTF_READER],[test "x$ENABLE_CTF" = "xyes"])
  AM_CONDITIONAL([BTF_READER],[test "x$ENABLE_BTF" = "xyes"])
  AM_CONDITIONAL([ENABLE_LIBABIGAIL_MULTITHREADING],[test "x$ENABLE_MULTITHREADING" = "xyes"])
  
@@ -53,9 +53,9 @@ index a8509d7a..64fef76f 100644
 +saved_CPPFLAGS="$CPPFLAGS"
 +CPPFLAGS="$ELF_CFLAGS $DW_CFLAGS $CPPFLAGS"
  
- dnl Check if several decls and constant are defined in dependant
- dnl libraries
-@@ -1796,9 +1789,7 @@ if test x$HAS_DW_FORM_strx1 = xyes -a \
+ dnl Define a macro signalling that thread/address sanitizer enabling
+ dnl
+@@ -1864,9 +1857,7 @@ if test x$HAS_DW_FORM_strx1 = xyes -a \
  	     [Define to 1 if dwarf.h has the DW_FORM_strx enumerators])
  fi
  
diff --git a/meta-oe/recipes-devtools/libabigail/libabigail_3.0.bb b/meta-oe/recipes-devtools/libabigail/libabigail_3.1.bb
similarity index 76%
rename from meta-oe/recipes-devtools/libabigail/libabigail_3.0.bb
rename to meta-oe/recipes-devtools/libabigail/libabigail_3.1.bb
index ebae94f5d7..2457a03765 100644
--- a/meta-oe/recipes-devtools/libabigail/libabigail_3.0.bb
+++ b/meta-oe/recipes-devtools/libabigail/libabigail_3.1.bb
@@ -5,10 +5,9 @@ LICENSE = "Apache-2.0 WITH LLVM-exception"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=0bcd48c3bdfef0c9d9fd17726e4b7dab"
 
 SRC_URI = "http://mirrors.kernel.org/sourceware/${BPN}/${BP}.tar.xz \
-           file://0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch \
            file://0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch \
            "
-SRC_URI[sha256sum] = "d34ea7c4b150f61e22edb1d16157e12c43fd18f8e8f09abce053d82ccaf92e06"
+SRC_URI[sha256sum] = "90486c23e5e46135340435bcdbd1d8a8a1a92c1a86c234f6fd109d48c62d4048"
 
 DEPENDS = "elfutils libxml2 xxhash"
 DEPENDS:append:libc-musl = " argp-standalone fts"
-- 
2.47.3

