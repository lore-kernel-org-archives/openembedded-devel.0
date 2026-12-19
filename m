Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10275.1797657084148951557
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rctJbXbq;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4553919eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657083; x=1798261883; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwKAxYS+xRl+Xho0ccOUKZB5ou7Hu5wULsAE2xh13io=;
        b=rctJbXbqo24qSqBNNaA55gfgw2s3IcpA67TyMxPHBhCokIxrFWMUaP1fT0PLgg0hCN
         9pDNDMVxEjK9GWRfB9ygV7RGjYaQirab03J803UCnDxKtz8p6qWcqpDIldJrvyjg+OzE
         +R2jw5IJaklQnYWzrDj5c/HxBpxN4TK0C+sBmwrpkKd7jDi/s2ZmFcBrjql0ewoTwDj2
         Xo6X8JZ9tyJOO+YuX24a0qm8Oo2ykbJMhVESOfy33E8qGQg173BDMtN5sQXAcbcHnsai
         +ClMuX3925jzRNHZEqRCwqa+4OhxTpfqbTrkyR7n3tg2fF5BBKisnH7LaG0Wyp6gVmss
         u5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657083; x=1798261883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwKAxYS+xRl+Xho0ccOUKZB5ou7Hu5wULsAE2xh13io=;
        b=xGxTKm7fTxrO+SM9cqzOaxzbXNCaTJSeBvOeF8NwoAaLrhnIhDmTazuNrrlqolH9di
         Yah0lQS3dcon0VX04QLfXi6XDDUwkECq84Ja4KYfmi6vK6Ex5hqwIHFgGFd6XZmVspYI
         l6hJvLJJqoNkrcK61vgGEvsrhSpr2Gs6dps1RQcMyZ75U60xYgevuM+MDek4WGTjmO4q
         R3CsH34qRJAewgZxOWuzx9TGRcSOWpIYApX7JGhJkteAep+ZhDqMc8tvMh8D0vOpbobH
         Os6Ovw8BX8LnVIVFLkIYC4xndRjFEX4raOXWBth3nd1VkER3X3iu9P5nThknZ7ANT2Ld
         1BAg==
X-Gm-Message-State: AB4q+uFO72v3eKIa5KN9AprTqZlxScdZTjbDsNfYLSIHo3J7wrWIW/Iy
	ZUpmNoNU345CXhX0KMg9ILiZUARloLeJu9BA3+Z397Ywig8XjEDABW/WfWydhBoy2YU=
X-Gm-Gg: AZFdTZfavXJh82q1YUV4x8UXHKgqJegamNbJQq4bX9x2NjGqVQOeaS7XA+wR5JMIJ6b
	T0TFujry/m4/DvRAVlDdETUpVUvPVBAnsVIm/ASCpulDwm5eIYKtiEuVNPaGgLGpEpidlucWqpk
	MM5zQ2QgNLPaRwYjDZHSV3CEUP8V/DV3qLo1lfGvQny6QLGgzBPITbW+GzpieDD3WFqK9pMpJVr
	+OqEwFwmNSzCjIksiLwOsz+Nz8yXgdgzt8OFIoRb2PzNJdpnTBW1bT2Prnj5PrelnQZ/Bgy+xdr
	mbIsEOMjPl/zbZqt2ZxlHckMJ4EKSG5I12zrlRqWwdJR+z8e4Jjq/iubRk0sTacL/okKXcPCTm5
	Q6S4afmN0Fo1uHQMCX/Z7ZiUFQluOalsI/Jbvy+FVLQPoh3WTpe+NQBAPMJ79Usy8PjY7lIzP1t
	VF9llvEF3PoTCcqchhxNfZ2/2Xoyaq5Ti8sfJl5X50bRpxzow2LNrQlXGtTXatGfvndxYnu177i
	WSrtPiXzM98Xb7rloFmxSiN6UqJY5wdjKflXFQ/juPpQMleU6im2X1w/hKZvBXXJ5sV3UL0pdcw
	o5S/vNDkw4TuKW2fQkSmSTgXB7W/qQPVK1A0oQ2cOzub96llMuEyyJ3bAJBORbPwZhyrD3ptSz2
	VMZMLSaV/qW58vh2GfOKHarbiIJpuFNlIwOVtkcGUxAZoDwOzG8iOG8XKmOr6E3r4jDGF21z2Av
	muEg1IO5zOl4KKO+uRJT/PjRG4QOYE4D5eaZNL9mqhi3KEDNS0gvXKGaZKQ4P2p86vexHHKJGeC
	5xocd4Kj0JOn4McfleA/dni25pAn7VI1tTUSkCZoe81UvmH+PJyp/QupvzoW32UVaW+55Ao7n7f
	XrCLcJsVDQtJtpH5sCLIS5hMkClijxVApTlPIpqCfnB1XKM=
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr1025724eec.25.1797657083333;
        Fri, 18 Dec 2026 21:11:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 3/9] libtalloc: Upgrade 2.5.0 -> 2.6.0
Date: Fri, 18 Dec 2026 21:11:12 -0800
Message-ID: <20261219051118.75060-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134647
Content-Type: text/plain; charset="utf-8"

Security release for CVE-2026-151236: the talloc array functions took
the element count as a 32-bit unsigned value, so a count above 4G
from 64-bit callers was silently truncated and the caller got a much
smaller array than requested. 2.6.0 adds size_t variants
(_talloc_array_size_t, _talloc_zero_array_size_t,
_talloc_realloc_array_size_t, _talloc_realloc_array_zero_size_t)
and the macros use them.

Samba 4.25.4 requires talloc >= 2.6.0.

Refresh 0001-talloc-Add-configure-options-for-packages.patch for the
new lib/replace/wscript context (patch-fuzz QA).

Add UPSTREAM_CHECK_URI and UPSTREAM_CHECK_REGEX for the samba.org
talloc release directory.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...talloc-Add-configure-options-for-packages.patch | 14 +++++++-------
 .../{libtalloc_2.5.0.bb => libtalloc_2.6.0.bb}     |  5 ++++-
 2 files changed, 11 insertions(+), 8 deletions(-)
 rename meta-networking/recipes-support/libtalloc/{libtalloc_2.5.0.bb => libtalloc_2.6.0.bb} (91%)

diff --git a/meta-networking/recipes-support/libtalloc/libtalloc/0001-talloc-Add-configure-options-for-packages.patch b/meta-networking/recipes-support/libtalloc/libtalloc/0001-talloc-Add-configure-options-for-packages.patch
index 6c92beb30b..0a75785b53 100644
--- a/meta-networking/recipes-support/libtalloc/libtalloc/0001-talloc-Add-configure-options-for-packages.patch
+++ b/meta-networking/recipes-support/libtalloc/libtalloc/0001-talloc-Add-configure-options-for-packages.patch
@@ -33,7 +33,7 @@ Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
  2 files changed, 75 insertions(+), 32 deletions(-)
 
 diff --git a/lib/replace/wscript b/lib/replace/wscript
-index 77e655b..2fd7dfb 100644
+index 2ea7d61..74ec979 100644
 --- a/lib/replace/wscript
 +++ b/lib/replace/wscript
 @@ -25,6 +25,34 @@ def options(opt):
@@ -71,9 +71,9 @@ index 77e655b..2fd7dfb 100644
  @Utils.run_once
  def configure(conf):
      conf.RECURSE('buildtools/wafsamba')
-@@ -38,18 +66,27 @@ def configure(conf):
-     conf.DEFINE('HAVE_LIBREPLACE', 1)
-     conf.DEFINE('LIBREPLACE_NETWORK_CHECKS', 1)
+@@ -59,18 +87,27 @@ def configure(conf):
+                     strict=True, # -Werror
+                     msg='Checking for _Static_assert')
  
 -    conf.CHECK_HEADERS('linux/types.h crypt.h locale.h acl/libacl.h compat.h')
 -    conf.CHECK_HEADERS('acl/libacl.h attr/xattr.h compat.h ctype.h dustat.h')
@@ -103,7 +103,7 @@ index 77e655b..2fd7dfb 100644
      if not conf.CHECK_DECLS('malloc', headers='stdlib.h'):
          conf.CHECK_HEADERS('malloc.h')
  
-@@ -113,8 +150,9 @@ def configure(conf):
+@@ -134,8 +171,9 @@ def configure(conf):
      conf.CHECK_HEADERS('sys/fileio.h sys/filesys.h sys/dustat.h sys/sysmacros.h')
      conf.CHECK_HEADERS('xfs/libxfs.h netgroup.h')
  
@@ -115,7 +115,7 @@ index 77e655b..2fd7dfb 100644
      conf.CHECK_HEADERS('nss_common.h nsswitch.h ns_api.h')
      conf.CHECK_HEADERS('sys/extattr.h sys/ea.h sys/proplist.h sys/cdefs.h')
      conf.CHECK_HEADERS('utmp.h utmpx.h lastlog.h')
-@@ -443,31 +481,31 @@ def configure(conf):
+@@ -464,31 +502,31 @@ def configure(conf):
  
      strlcpy_in_bsd = False
  
@@ -173,7 +173,7 @@ index 77e655b..2fd7dfb 100644
      conf.CHECK_CODE('''
                  struct ucred cred;
 diff --git a/wscript b/wscript
-index 8b5e02d..b6e2614 100644
+index bba4afe..f388ee1 100644
 --- a/wscript
 +++ b/wscript
 @@ -31,7 +31,12 @@ def options(opt):
diff --git a/meta-networking/recipes-support/libtalloc/libtalloc_2.5.0.bb b/meta-networking/recipes-support/libtalloc/libtalloc_2.6.0.bb
similarity index 91%
rename from meta-networking/recipes-support/libtalloc/libtalloc_2.5.0.bb
rename to meta-networking/recipes-support/libtalloc/libtalloc_2.6.0.bb
index 83435b12aa..c5a6486c3c 100644
--- a/meta-networking/recipes-support/libtalloc/libtalloc_2.5.0.bb
+++ b/meta-networking/recipes-support/libtalloc/libtalloc_2.6.0.bb
@@ -14,7 +14,10 @@ SRC_URI = "https://www.samba.org/ftp/talloc/talloc-${PV}.tar.gz \
            file://0002-Fix-pyext_PATTERN-for-cross-compilation.patch \
            file://run-ptest \
 "
-SRC_URI[sha256sum] = "912afa237510ae542a7733998eb18a12bcda35ab6729c8e2ddb43e8d0ebab007"
+SRC_URI[sha256sum] = "26e4cfaaf37ef924b453079fcc08ef5deb612caf6579b11fe29ebedd6f60d93d"
+
+UPSTREAM_CHECK_URI = "https://www.samba.org/ftp/talloc/"
+UPSTREAM_CHECK_REGEX = "talloc-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 inherit waf-samba pkgconfig ptest
 
