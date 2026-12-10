Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13818.1796875480395231166
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tLuoubcQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso467656eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875480; x=1797480280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW4xif37Aer8ZQWDj/YGU58wtRbXri7/mbsA2NIDZMk=;
        b=tLuoubcQaMsKIwbY77BuF09saZFiP/PwsQRCacdq5J/cObEjFkW6aOdU/4a5Mc9MKM
         xB010l28OKGvIC4TNEjkKKKDDSGETJO09WbHXmzvXT38pawKmbyBFAtUXSSpz8i+bfxc
         aFZPGZVGcjnw6i+67O6Zr4JnSftXRkZo+e033CtNzeJ1iCj3RGYtRa5Go8p1bEyVKF/z
         KmR4F7RfdDb1igRczEkqap99xt4WBc0E2vlZ3xfiUBhAv/eivvPti7ik2RRp5/w/Oa0R
         kmiWTL/qgj4yLVNHhrfl2izcENDntUv/BZN/Hgsfbs1Cqww9qmpNAYx+SE7nyAZhuTby
         nkBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875480; x=1797480280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW4xif37Aer8ZQWDj/YGU58wtRbXri7/mbsA2NIDZMk=;
        b=xlSRy2Uk2TERIB2IrJB8Wordi13W/tYmjsAWutfQ6afYrrrCjEIQhX4cGxYGJHHZRp
         JSj9mW6tUlcGbjJ7AgPNEaLXkqAfTWzt7q4Xf5BkdoEayPKx04iOuq8DSuhdEooZbmX/
         QaGj0LOmVp/x8YQgZpGiBwWM2ydt1y3iPNZo63YDfTc/R7itRrna56j3km4ZNjmlZNav
         2AYTR9/AdIkKE43wduoTI7kmavOnQSkuJhW2P7LcAM5XlOGYukS6lsuT+S5/zc0PQ89u
         dDc/5wyXJDLf0B4VzBG8Uof6DKC4c7eYXufpD/WI7c+szLHnRols7j+Fg2my/2IQqv7h
         E9zg==
X-Gm-Message-State: AB4q+uGIBRyW5SRgNxCHbuDN59l++rCMuYhYvoTz7a3fnhOlaYAPYI1X
	GRyitPMYs4auMTSzmQ1esL+pNygOtDd9T1cUvna3Pt0j9nqiTKCRPYGq/xJq3FCHf2m0tw==
X-Gm-Gg: AZFdTZeTb0V0Rzl/zvIVpnTqWueyHZIrGJrgKRXJKxgeSv8tY4Wh0otgj1NAri7A8ZY
	95/HcJDWhfl9RjALAII8u14eBxTvrAks5N/R6+Gi6Ag1McAfVzRuJeeHqVd6+UZouVvzelDl9o2
	pO++8QCY9E6t0XZcOYHLDODO+iswsLozQZYRoOZBAdCrFu1mRVcUv0JauGmIXIlML2nA4O7qKj2
	CtMFVhxxxZEGR2qujppD6D0ELvUUA2piK67XzVUi9nvStxF4BVLXSr+fCmxKr3aZKCDLekfgAhx
	r0G2j6SqcFwtNaiRjT0qBlRDcxT8T7Gx9kVwX7JvczOuiWxZTskHltVkTrMri8lvxfXtXwIP66t
	/9X2wlrLcKM3hl7WQCdmPkZGF6H2B5SdsA515llZea+82UHeo+/AtmJiiZOv7IPrVwvIaFBErmZ
	zLOhuMVaDwmHRHMcs9DiMsC5bvQlny7k3NWJqRiU9iSlkTmpI7KPrlSmnBlJ7UCciI8e5GxuRBE
	vUPjmypZ31zhpXhBZpFE8/RfONx1dpsayAMwYOEF4bafF/cH1LCVabDlWd2v1t2sTCEu10CPawG
	CDVO47Sptp+c8TFatgwft2AaSUftJUGraRs5S+hp1lQd08jPapDIGYKjZARW/QCzJ4QHorWY7JA
	Upv50YKDgOKQSonPyjoJkz3fFKo/+C6P3ECidYpBZfy3bOI+HXqf4DzjNiToSnNfyxP/Nqc8O+4
	im09gUxeSU9pJLPv7bVWYCE0gbE4ZUUN1DQWrrr//6fv6m9MCfkO2colUMes9ugyDmNDEUnOnWc
	TvuL/cJdlbap0fLy/c4kfOflOapSx5Lc9vPOJH0J5kVurYU54XFxf7wctu5O2r9hN5WVRdPqfcm
	5XQ4
X-Received: by 2002:a05:7301:d816:10b0:389:c322:d18a with SMTP id 5a478bee46e88-389ccbe69b3mr1404696eec.18.1796875479621;
        Wed, 09 Dec 2026 20:04:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/9] libabigail: Upgrade 3.0 -> 3.1
Date: Wed,  9 Dec 2026 20:04:28 -0800
Message-ID: <20261210040434.1701628-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134274
Content-Type: text/plain; charset="utf-8"

- dwarf-reader: many fixes (void type canonicalization, decl-only enums
  with size, static data members, typedefs with empty names, races in
  qualification stripping)
- ir,corpus,elf-reader: better locking against deadlocks and data races
- default-reporter: fix a segfault on added/deleted interfaces with an empty
  symbol
- abipkgdiff: --self-compare alias for --self-check
- new --{en,dis}able-parallel-sort configure option
- the library SONAME is bumped for an ABI-incompatible change

Drop 0001-Link-tools-with-argp-standalone-when-the-C-library-l.patch,
merged upstream for 3.1, and refresh the elfutils cflags patch.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...argp-standalone-when-the-C-library-l.patch | 48 -------------------
 ...g-config-cflags-for-elfutils-header-.patch | 13 ++---
 .../{libabigail_3.0.bb => libabigail_3.1.bb}  |  3 +-
 3 files changed, 6 insertions(+), 58 deletions(-)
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
index ebdc340118..d4cbb8c89b 100644
--- a/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch
+++ b/meta-oe/recipes-devtools/libabigail/libabigail/0002-configure-Use-pkg-config-cflags-for-elfutils-header-.patch
@@ -23,12 +23,9 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  configure.ac | 17 ++++-------------
  1 file changed, 4 insertions(+), 13 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index a8509d7a..64fef76f 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -1105,7 +1105,7 @@ dnl By default, look for elfutils in the default system prefix.
+@@ -1123,7 +1123,7 @@
  if test x$ENABLE_MULTITHREADING != xno; then
     saved_CPPFLAGS="$CPPFLAGS"
     
@@ -37,7 +34,7 @@ index a8509d7a..64fef76f 100644
     AC_CHECK_HEADER([elfutils/version.h],
  		   [HAS_ELFUTILS_VERSION=yes],
  		   [AC_MSG_NOTICE([could not find elfutils/version.h])])
-@@ -1210,15 +1210,8 @@ AM_CONDITIONAL([CTF_READER],[test "x$ENABLE_CTF" = "xyes"])
+@@ -1265,15 +1265,8 @@
  AM_CONDITIONAL([BTF_READER],[test "x$ENABLE_BTF" = "xyes"])
  AM_CONDITIONAL([ENABLE_LIBABIGAIL_MULTITHREADING],[test "x$ENABLE_MULTITHREADING" = "xyes"])
  
@@ -53,9 +50,9 @@ index a8509d7a..64fef76f 100644
 +saved_CPPFLAGS="$CPPFLAGS"
 +CPPFLAGS="$ELF_CFLAGS $DW_CFLAGS $CPPFLAGS"
  
- dnl Check if several decls and constant are defined in dependant
- dnl libraries
-@@ -1796,9 +1789,7 @@ if test x$HAS_DW_FORM_strx1 = xyes -a \
+ dnl Define a macro signalling that thread/address sanitizer enabling
+ dnl
+@@ -1864,9 +1857,7 @@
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
