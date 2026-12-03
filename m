Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11880.1796296714665219749
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qpfxGg/x;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso553755a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296714; x=1796901514; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDzk5moFVx4YA7vqL8u+HLo0zrCjd24P9GErpazIASs=;
        b=qpfxGg/xQv4ITrIBFrv7FDJoT0CWe15qGQC9fBtPJIZvMkXFqAOTeGWE1A5EHhJGan
         qzdfe4lgrokYaKmtOWYVHVFMy4sN+4E8V8X+m+wiNz+z/f9cm7ruEr9ialmOX602B5W+
         BmYkGxIML/CQVWgxZiJJpfmeF4oK+eZVGM4/vi7RjZM4dJsIYF7TGk5apodfXHzW1HFE
         OIXzlRQuW5yBMk2iLOkh0lOviC52UkSm4UjIjDYn19iJDS6smmg+Kd2zfmxfBSxQVDHY
         2sqvHWvPsSVcXdD5/BB/MacdSqY542a8NQ1QzCsg5TZqbyoYxwLtn6GvsqyR5bjZm8Id
         ksAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296714; x=1796901514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QDzk5moFVx4YA7vqL8u+HLo0zrCjd24P9GErpazIASs=;
        b=ubdidwMDeqB1pLxuEjC5sMWfhBV36eusuGDKvilaB9r2GJ5gLJuMpdiWlO07reQBbs
         NF85S0jz7xbxpst54n0lu87Ez7xGl0o8j9Xy/mGNYgsO/JeovffOscm8vFx2/QcwKR03
         Ec0lSvveCf7xZDtp6ZR6VqzynMlef5fd3XFmUUKxZ0/LzzLVnmhj+fLp9ZdkbX1vPzuS
         ps1fB+Y9Bq8R4kGAZxRN4Wavb1Laa7gcfIYmGxWyZiZyI8k/7n5zWhNhrOc7mL+LyYRD
         iTzC+EqE0WbNY47ADO0kP9LiXVglM+NqRAATylGee33BXP6lFuqgm5rbvKdxttij12Dl
         9utw==
X-Gm-Message-State: APuU4Z/X8FbD6UVR+2XbhYzvAYM+vEcPRaggiVrOeYM6IVM2J7UsFGTY
	8Q7c3jwn0xrNTHRYr8+zJ2n8a3cyuCZU1sADtz/0lnJkufqIQJm67ikCn3M2RRj1
X-Gm-Gg: AZFdTZeHkGP6DBv39P7uPRvoQomeFGJsT+hu8g3kqA9y9AkmQqCWBWMcrGk15uMZe6Z
	i67DnpPyCdfhUYZlwJATKf0ZkIc7FAKejDtqzRHuwD0lS0EIsrvXHu8d6gz5nc/WRqUfv+sUtKc
	HqNNUnq9eFNvPPz67wFUpIdQA/Nz+J6eEV6hcYuK0+AO4nbvCyRJIiFLytsX1BlDEWPY8YLKkUb
	HlxGkUJspCThFFQu9/lBVL1PEqXy8+qHDDE0NPMoLZDMBZZvhVt77Brcy6Glr64QXxcJSWft93D
	SVeJUyc8SIRHa7p7BKPBrKIt2aQnc2jW2jp0YMlvd4Ht6jPeFoxf8Y36smL0kwCRcThnLboOvCk
	vBFnR4wD+1o+7KuTGUGNUG9r7KHYLsV4NQ/Cw/rE16TheeaFrQpdzlyUDEWnv98HvwYr2DXMFjE
	3E5JmnRVyc7YWlP2VuWHdzZKQBy6tpMg7d6A5HWLaml/QGTfR5ziDwBVFJ/OGhHXDpslEZsZ3gF
	KPfersJ1KAt1QR6ze52EvIOJP1jIxp4GXlH8eUsu123IFiBNURDF77t1Pe9lejPh429Us+sK5/J
	IPBfq4vjT1kbnTs4eQA1TuMhMisP5VAhBn6gz/iSrizc/e19z7ASWOc3Qo3Q6NZOESJPYjNRBo+
	g4LCpy/CFpmW+UGKyaocIxQ==
X-Received: by 2002:a17:90b:5684:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b5cb6571b7mr1119573a91.15.1796296713830;
        Thu, 03 Dec 2026 03:18:33 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 80/95] php: upgrade 8.5.12 -> 8.5.13
Date: Fri,  4 Dec 2026 00:13:51 +1300
Message-ID: <20261203111406.4182597-80-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133970
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

This is a security release.

Patches updated with devtool.

CVE-2026-15353  CVE-2026-48841  CVE-2026-115560 CVE-2026-126714 CVE-2026-127960 CVE-2026-128064 CVE-2026-129182
CVE-2026-129289 CVE-2026-129291 CVE-2026-129292 CVE-2026-129438 CVE-2026-129474 CVE-2026-129481 CVE-2026-129496
CVE-2026-129501 CVE-2026-129506

Changelog: https://www.php.net/ChangeLog-8.php#8.5.13

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit eae5b750c20747cd1001864e63c6e0f8f9258d8f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...onfigure.ac-don-t-include-build-libtool.m4.patch |  9 +++------
 ...-ext-phar-Makefile.frag-Fix-phar-packaging.patch |  9 +++------
 .../php/php/0003-iconv-fix-detection.patch          |  6 +++---
 .../php/0004-pear-fix-Makefile.frag-for-Yocto.patch | 13 +++++--------
 ...-not-generate-phar.php-during-cross-compil.patch |  5 +----
 .../php/{php_8.5.12.bb => php_8.5.13.bb}            |  2 +-
 6 files changed, 16 insertions(+), 28 deletions(-)
 rename meta-oe/recipes-devtools/php/{php_8.5.12.bb => php_8.5.13.bb} (99%)

diff --git a/meta-oe/recipes-devtools/php/php/0001-configure.ac-don-t-include-build-libtool.m4.patch b/meta-oe/recipes-devtools/php/php/0001-configure.ac-don-t-include-build-libtool.m4.patch
index fae8697fd4..ae57c012ff 100644
--- a/meta-oe/recipes-devtools/php/php/0001-configure.ac-don-t-include-build-libtool.m4.patch
+++ b/meta-oe/recipes-devtools/php/php/0001-configure.ac-don-t-include-build-libtool.m4.patch
@@ -1,7 +1,7 @@
-From 6da78888b934dc10720a6e0e520536077cc2aac2 Mon Sep 17 00:00:00 2001
+From 18ab3bb29863f639c6f69d8464f5e31223425f63 Mon Sep 17 00:00:00 2001
 From: Claude Bing <cbing@cybernetics.com>
 Date: Tue, 9 Nov 2021 13:03:46 -0500
-Subject: [PATCH 1/5] configure.ac: don't include build/libtool.m4
+Subject: [PATCH] configure.ac: don't include build/libtool.m4
 
 we delete build/libtool.m4 before do_configure,
 we will use libtool.m4 under ACLOCALDIR
@@ -17,7 +17,7 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
  1 file changed, 1 deletion(-)
 
 diff --git a/configure.ac b/configure.ac
-index 9d79720a2..9353e2f6e 100644
+index b0ea82bf..31933cca 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -6,7 +6,6 @@ dnl ----------------------------------------------------------------------------
@@ -28,6 +28,3 @@ index 9d79720a2..9353e2f6e 100644
  m4_include([build/php_cxx_compile_stdcxx.m4])
  m4_include([build/php.m4])
  m4_include([build/pkg.m4])
--- 
-2.25.1
-
diff --git a/meta-oe/recipes-devtools/php/php/0002-ext-phar-Makefile.frag-Fix-phar-packaging.patch b/meta-oe/recipes-devtools/php/php/0002-ext-phar-Makefile.frag-Fix-phar-packaging.patch
index b2c4f8840f..fe1393cc6f 100644
--- a/meta-oe/recipes-devtools/php/php/0002-ext-phar-Makefile.frag-Fix-phar-packaging.patch
+++ b/meta-oe/recipes-devtools/php/php/0002-ext-phar-Makefile.frag-Fix-phar-packaging.patch
@@ -1,7 +1,7 @@
-From f7724d7ccd157058630e6a887798ab6d3e34c6b7 Mon Sep 17 00:00:00 2001
+From 36809a52857fd60f2a4707d4db2514072ceffe61 Mon Sep 17 00:00:00 2001
 From: Claude Bing <cbing@cybernetics.com>
 Date: Tue, 9 Nov 2021 13:07:25 -0500
-Subject: [PATCH 2/5] ext/phar/Makefile.frag: Fix phar packaging
+Subject: [PATCH] ext/phar/Makefile.frag: Fix phar packaging
 
 Inherited from OE-Classic, with some additions to fix host paths leaking
 into the target package.
@@ -19,7 +19,7 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
  1 file changed, 3 insertions(+), 14 deletions(-)
 
 diff --git a/ext/phar/Makefile.frag b/ext/phar/Makefile.frag
-index cedde76df..09d577d73 100644
+index cedde76d..09d577d7 100644
 --- a/ext/phar/Makefile.frag
 +++ b/ext/phar/Makefile.frag
 @@ -10,20 +10,9 @@ pharcmd: $(builddir)/phar.php $(builddir)/phar.phar
@@ -46,6 +46,3 @@ index cedde76df..09d577d73 100644
  
  $(builddir)/phar/phar.inc: $(srcdir)/phar/phar.inc
  	-@test -d $(builddir)/phar || mkdir $(builddir)/phar
--- 
-2.25.1
-
diff --git a/meta-oe/recipes-devtools/php/php/0003-iconv-fix-detection.patch b/meta-oe/recipes-devtools/php/php/0003-iconv-fix-detection.patch
index 745bc2140d..91e4563292 100644
--- a/meta-oe/recipes-devtools/php/php/0003-iconv-fix-detection.patch
+++ b/meta-oe/recipes-devtools/php/php/0003-iconv-fix-detection.patch
@@ -1,4 +1,4 @@
-From d9fc6b314cefe010a0deb6e591719cfb0ff226a5 Mon Sep 17 00:00:00 2001
+From 4f65f373989fab85328be28423e97c70bce3ec08 Mon Sep 17 00:00:00 2001
 From: Claude Bing <cbing@cybernetics.com>
 Date: Tue, 9 Nov 2021 13:10:33 -0500
 Subject: [PATCH] iconv: fix detection
@@ -20,10 +20,10 @@ Signed-off-by: Chen Qi <Qi.Chen@windriver.com>
  1 file changed, 2 insertions(+), 1 deletion(-)
 
 diff --git a/build/php.m4 b/build/php.m4
-index d8a5cbf0..aee21924 100644
+index 0a2169f6..a93ce1f5 100644
 --- a/build/php.m4
 +++ b/build/php.m4
-@@ -1829,7 +1829,8 @@ AC_DEFUN([PHP_SETUP_ICONV], [
+@@ -1786,7 +1786,8 @@ AC_DEFUN([PHP_SETUP_ICONV], [
      [Define to 1 if you have the 'libiconv' function.])
  
    dnl Check libc first if no path is provided in --with-iconv.
diff --git a/meta-oe/recipes-devtools/php/php/0004-pear-fix-Makefile.frag-for-Yocto.patch b/meta-oe/recipes-devtools/php/php/0004-pear-fix-Makefile.frag-for-Yocto.patch
index 23641be2c6..635f19b744 100644
--- a/meta-oe/recipes-devtools/php/php/0004-pear-fix-Makefile.frag-for-Yocto.patch
+++ b/meta-oe/recipes-devtools/php/php/0004-pear-fix-Makefile.frag-for-Yocto.patch
@@ -1,7 +1,7 @@
-From 35d7d40ac49c96b7a9a19b2f6593abb9f18ade2b Mon Sep 17 00:00:00 2001
+From c4bb3b277abe7867e0eb9f5170195a865a3876b2 Mon Sep 17 00:00:00 2001
 From: Claude Bing <cbing@cybernetics.com>
 Date: Tue, 9 Nov 2021 13:04:29 -0500
-Subject: [PATCH 4/5] pear: fix Makefile.frag for Yocto
+Subject: [PATCH] pear: fix Makefile.frag for Yocto
 
 Upstream-Status: Pending
 
@@ -14,11 +14,11 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/pear/Makefile.frag b/pear/Makefile.frag
-index 9408757a3..69072f39e 100644
+index fc56dfcb..e39472b4 100644
 --- a/pear/Makefile.frag
 +++ b/pear/Makefile.frag
-@@ -10,7 +10,7 @@ PEAR_SUFFIX = -ds a$(program_suffix)
- PEAR_INSTALLER_URL = https://pear.php.net/install-pear-nozlib.phar
+@@ -7,7 +7,7 @@ PEAR_PREFIX = -dp a${program_prefix}
+ PEAR_SUFFIX = -ds a$(program_suffix)
  
  install-pear-installer: $(SAPI_CLI_PATH)
 -	@$(top_builddir)/sapi/cli/php $(PEAR_INSTALL_FLAGS) pear/install-pear-nozlib.phar -d "$(peardir)" -b "$(bindir)" ${PEAR_PREFIX} ${PEAR_SUFFIX}
@@ -26,6 +26,3 @@ index 9408757a3..69072f39e 100644
  
  install-pear:
  	@echo "Installing PEAR environment:      $(INSTALL_ROOT)$(peardir)/"
--- 
-2.25.1
-
diff --git a/meta-oe/recipes-devtools/php/php/0005-explicitly-not-generate-phar.php-during-cross-compil.patch b/meta-oe/recipes-devtools/php/php/0005-explicitly-not-generate-phar.php-during-cross-compil.patch
index 469d26e06b..de2b5dcdce 100644
--- a/meta-oe/recipes-devtools/php/php/0005-explicitly-not-generate-phar.php-during-cross-compil.patch
+++ b/meta-oe/recipes-devtools/php/php/0005-explicitly-not-generate-phar.php-during-cross-compil.patch
@@ -1,4 +1,4 @@
-From 41c8c5821fc74efea8b086927a17aa3bc7aef6bb Mon Sep 17 00:00:00 2001
+From c99cba1ddfaea0839240220129727c8411ee46f0 Mon Sep 17 00:00:00 2001
 From: Hongxu Jia <hongxu.jia@windriver.com>
 Date: Tue, 18 Nov 2025 16:25:28 +0800
 Subject: [PATCH] explicitly not generate phar.php during cross-compile
@@ -30,6 +30,3 @@ index 09d577d7..2f85847c 100644
  
  $(builddir)/phar.php: $(srcdir)/build_precommand.php $(srcdir)/phar/*.inc $(srcdir)/phar/*.php $(SAPI_CLI_PATH)
  	-@(echo "Generating phar.php"; \
--- 
-2.34.1
-
diff --git a/meta-oe/recipes-devtools/php/php_8.5.12.bb b/meta-oe/recipes-devtools/php/php_8.5.13.bb
similarity index 99%
rename from meta-oe/recipes-devtools/php/php_8.5.12.bb
rename to meta-oe/recipes-devtools/php/php_8.5.13.bb
index f9759cf7a5..0fbcfd6ea2 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.12.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.13.bb
@@ -32,7 +32,7 @@ UPSTREAM_CHECK_REGEX = "releases/tag/php-(?P<pver>\d+(\.\d+)+)"
 
 S = "${UNPACKDIR}/php-${PV}"
 
-SRC_URI[sha256sum] = "ffb60edc437ced63b5137e4984db379a8111c50049c711510d8b958277efc1a8"
+SRC_URI[sha256sum] = "47d50c36016784a4a71f019cd7bfa29c31e4be0de22d3fa06095b280a6299e2f"
 
 CVE_PRODUCT = "php:php php_group:php"
 
