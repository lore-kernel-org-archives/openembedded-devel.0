Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30702.1798699612078708143
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 22:46:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0vM9BZjL;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1dc305320baso2358910c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 22:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699611; x=1799304411; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMzV4hKCDnLf/P0YgVfznZQ+BOyPmyARcfGebUnLAOw=;
        b=0vM9BZjLw10i9bgd8OpAF32drnoFPT+TR3Zh3nOByYkcUP03KnWwQqA0KxJh4DNu+H
         OQa/iSPw6nk0wDOcHm1YdSps/Vd8MA295IcE/zPF8+qUG1dwVBq0IrbrhMQHHrwpBL+A
         pMu3gPbezamN+9IU2tbNfgh8d7fpsdZwvEtQA3iTGuC1wbQn3m3/mEkcF/9dCtzV1d7P
         94ejaxKi5DVsyg0S7y29wRjxV8bJQxcG/4u4dpB5O8rTQZSC0Ptrm8jxWBmj7v+7Jq/s
         oGVRdreyJDRYiNFgvFtk+HoILWNrdkzLFKn6iDXKm3Bn/YIC9VaTQks5Kg0xUdmg0vCE
         qtag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699611; x=1799304411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RMzV4hKCDnLf/P0YgVfznZQ+BOyPmyARcfGebUnLAOw=;
        b=zI49Z+Thz+i9dK6ubdL47cVSDWsMWunv7RuUEYwk8YZwU6l5HdgTQpuGJdaItK1RS8
         CoaBweOXpRb6QxVyQF1L4Iq8RTzmlA5y1rPNUYF+0okbuXwaDAh48GP9Qzlgo5keUhzV
         ISCyeGwS/cLavWmmp+5h2v1BB1dvJ/iLve3kp7SMObUd50VsUrU4CvANaHhh44+O3nqe
         5GyDfrq5hMUNtaCmoK+ShWg8qMdwqKVfJXyRBvYvb3C5gpvT3Se6SOcbFfz6ss8JkTZS
         4qVd1A1O26tP1VzBWnjASAlDjhDn3hO+PBSwiLvWhrU6nKtNASfJ05Vn43ML2aefFd/Y
         z04Q==
X-Gm-Message-State: AB4q+uF0reP8lGLEEODSrFqaoSPer9n1ap7lxTeKpHbdl5P8MPdmnd0A
	S401XGUz33ZB8EaBgEAuUmYyGnMC/bAZe5rKAnhowACnvuGQNo9V6BmyTRUuL7M7KAs=
X-Gm-Gg: AZFdTZfcbEVtT0FwPwLic1zBbahrJ9yTlMqBKnQ5jSdYbVSMj48URADtJTJWlFU/XWg
	ibE6+xziRQTpgbacFHw+os5WDDjRVBgOp9UKH2OvxFtpH2H/h6xKkqbjM9W1mEsDrsV93479guc
	7k+NmS+HFGAt3/H8ilcNAFHGb9PyHlA0fExE1YzAu9Dq45eT3zkdnkt4OAfOGZyBNXKujj7pSuq
	FUyg6qRn+kWXXWsVZwm7jzdj4FUJdzzLJeALdBCRGhV+mkXQkzgXPmKc828Y76l07O+nd2deZ9i
	tB3HDypKmO20ZKN0OV+/iO2Lg7STWzHnt7Qbc6te5CJXhkHhzXoSoinArvEDS7N2vMwDtLnlU/w
	nYj0vYXMj+YFu16mIhfO7gUpiWhcqlomOs0YI1nFIituhieV/FbTOL0td5FHv654RJAF7rorV52
	K/X/eGvk/P6hDGzYPynGuSeECPxaY5bbneF/C9Af5XwCN8zH/sisFp4jE8pqhynMlyuOzew2Uxz
	CwHHyhKzrhvlT41VLfZD47Yo3BkOjuwM9Ngqtyp/jfOgT8OsZYyh14XFbnQZMi2lSuHwUIhmuv/
	U5QbrjEhUqLgcHcc3b+BzP8O/8DGOZFxWiJw0VXlBO0cPlmIhL5q3uw8LgbH1JSSwIDH9wIIiBD
	LKt1fTF4gQfXVpTKBlDSNBRw5ez6WsEt5+qh6KMQouiVAFsWkfQxbLAQpyMaP5BvLL/KF0vdpID
	4azrEhBrqtW01GAeiEmnYBA9mRILtaXbUstUUqjp9Wmg+Jt9FUmMg/JsCOBwkAIOi6A/F0Q3gMb
	RtjMSrh3TTdIqyNjaUHYp9HusBz/bwSkxG33BXYVKwLR0Mipz2lFqa8JkRDqzNCI2PjwYUcvoSu
	uYigBmWX18vdaFeO3P5kfPslQQ==
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c9b837494bmr27693022c88.32.1798699610989;
        Wed, 30 Dec 2026 22:46:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm104368848c88.7.2026.12.30.22.46.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:46:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH] frr: Fix build with the grpc PACKAGECONFIG
Date: Wed, 30 Dec 2026 22:46:48 -0800
Message-ID: <20261231064648.1753825-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 06:46:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135194
Content-Type: text/plain; charset="utf-8"

northbound_grpc.cpp and the generated protobuf code do not compile with clang:

  absl/strings/internal/str_format/extension.h:293:19: error: static
  assertion expression is not an integral constant expression
  absl/crc/crc32c.h:186:35: error: 'FormatSpecTemplate<void>' is
  unavailable: Format specified does not match the arguments passed.

The abseil and protobuf headers use offsetof and assert() in constant
expressions, but frr replaces both with versions that do not work there
in C++. Use the system ones instead. A failed assert() in C++ code still
aborts, but no longer logs through zlog with a backtrace. C code keeps
the assert() of frr, which does.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../0004-lib-Use-offsetof-from-stddef.h.patch | 50 +++++++++++++++++
 .../0005-lib-Use-the-system-assert-in-C.patch | 56 +++++++++++++++++++
 .../recipes-protocols/frr/frr_10.7.1.bb       |  2 +
 3 files changed, 108 insertions(+)
 create mode 100644 meta-networking/recipes-protocols/frr/frr/0004-lib-Use-offsetof-from-stddef.h.patch
 create mode 100644 meta-networking/recipes-protocols/frr/frr/0005-lib-Use-the-system-assert-in-C.patch

diff --git a/meta-networking/recipes-protocols/frr/frr/0004-lib-Use-offsetof-from-stddef.h.patch b/meta-networking/recipes-protocols/frr/frr/0004-lib-Use-offsetof-from-stddef.h.patch
new file mode 100644
index 0000000000..aa27329abd
--- /dev/null
+++ b/meta-networking/recipes-protocols/frr/frr/0004-lib-Use-offsetof-from-stddef.h.patch
@@ -0,0 +1,50 @@
+From 5be078c15b1d53e6bcc49862d9eb375f2f2975b4 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 30 Dec 2026 03:24:31 -0800
+Subject: [PATCH] lib: Use offsetof from stddef.h
+
+compiler.h defines its own offsetof if stddef.h has not been included
+yet. It casts a null pointer, which C++ does not allow in a constant
+expression, so northbound_grpc.cpp fails to build with the abseil and
+protobuf headers and clang:
+
+  absl/strings/internal/str_format/extension.h:293:19: error: static
+  assertion expression is not an integral constant expression
+  ./lib/compiler.h:261:32: note: expanded from macro 'offsetof'
+
+Include stddef.h, which always defines it, and drop the fallback.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ lib/compiler.h | 10 ++--------
+ 1 file changed, 2 insertions(+), 8 deletions(-)
+
+diff --git a/lib/compiler.h b/lib/compiler.h
+index d52db13..aef66ea 100644
+--- a/lib/compiler.h
++++ b/lib/compiler.h
+@@ -6,6 +6,8 @@
+ #ifndef _FRR_COMPILER_H
+ #define _FRR_COMPILER_H
+ 
++#include <stddef.h>
++
+ #ifdef __cplusplus
+ extern "C" {
+ #endif
+@@ -254,14 +256,6 @@ extern "C" {
+ 		(_cmp_a < _cmp_b) ? -1 : ((_cmp_a > _cmp_b) ? 1 : 0);          \
+ 	})
+ 
+-#ifndef offsetof
+-#ifdef __compiler_offsetof
+-#define offsetof(TYPE, MEMBER) __compiler_offsetof(TYPE,MEMBER)
+-#else
+-#define offsetof(TYPE, MEMBER) ((size_t) &((TYPE *)0)->MEMBER)
+-#endif
+-#endif
+-
+ #ifdef container_of
+ #undef container_of
+ #endif
diff --git a/meta-networking/recipes-protocols/frr/frr/0005-lib-Use-the-system-assert-in-C.patch b/meta-networking/recipes-protocols/frr/frr/0005-lib-Use-the-system-assert-in-C.patch
new file mode 100644
index 0000000000..643058a42c
--- /dev/null
+++ b/meta-networking/recipes-protocols/frr/frr/0005-lib-Use-the-system-assert-in-C.patch
@@ -0,0 +1,56 @@
+From e0a5cf12d5f6562ffe22827fa8119951493f490b Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Wed, 30 Dec 2026 03:38:36 -0800
+Subject: [PATCH] lib: Use the system assert() in C++
+
+lib/assert/assert.h replaces the system header, and its assert() is a
+statement expression with a static variable, which is not allowed in
+constexpr functions. abseil uses assert() in the ones that check format
+strings, so everything that includes its headers fails to build with
+clang when gRPC is enabled:
+
+  absl/crc/crc32c.h:186:35: error: 'FormatSpecTemplate<void>' is
+  unavailable: Format specified does not match the arguments passed.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ lib/assert/assert.h | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/lib/assert/assert.h b/lib/assert/assert.h
+index 97c7460..b1cf902 100644
+--- a/lib/assert/assert.h
++++ b/lib/assert/assert.h
+@@ -19,6 +19,14 @@
+ 
+ #include "xref.h"
+ 
++#ifdef __cplusplus
++/* assert() below is a statement expression with a static variable, which can't
++ * be used in constexpr functions.  C++ library headers do that, so use the
++ * system assert() in C++.
++ */
++#include_next <assert.h>
++#endif
++
+ #ifdef __cplusplus
+ extern "C" {
+ #endif
+@@ -47,6 +55,7 @@ extern void _zlog_assert_failed(const struct xref_assert *xref,
+  * _zlog_assert_failed() is noreturn, the while condition will never be
+  * checked.
+  */
++#ifndef __cplusplus
+ #define assert(expr_)                                                          \
+ 	({                                                                     \
+ 		static const struct xref_assert _xref __attribute__(           \
+@@ -61,6 +70,8 @@ extern void _zlog_assert_failed(const struct xref_assert *xref,
+ 			} while (expr_);                                       \
+ 	})
+ 
++#endif /* !__cplusplus */
++
+ #define assertf(expr_, extra_, ...)                                            \
+ 	({                                                                     \
+ 		static const struct xref_assert _xref __attribute__(           \
diff --git a/meta-networking/recipes-protocols/frr/frr_10.7.1.bb b/meta-networking/recipes-protocols/frr/frr_10.7.1.bb
index a8e2f0e3ae..4f04fd27d5 100644
--- a/meta-networking/recipes-protocols/frr/frr_10.7.1.bb
+++ b/meta-networking/recipes-protocols/frr/frr_10.7.1.bb
@@ -15,6 +15,8 @@ SRC_URI = "git://github.com/FRRouting/frr.git;protocol=https;branch=stable/${@oe
            file://0001-lib-Don-t-use-paths-in-bison-output-defines-directiv.patch \
            file://0002-configure-Only-try-the-OpenBSD-libunwind-location-on.patch \
            file://0003-lib-Support-libyang-5.x-and-6.x-API.patch \
+           file://0004-lib-Use-offsetof-from-stddef.h.patch \
+           file://0005-lib-Use-the-system-assert-in-C.patch \
            "
 SRCREV = "f8c0b08dcb0c78f9e42b9b86ae70b049e4e617c1"
 
