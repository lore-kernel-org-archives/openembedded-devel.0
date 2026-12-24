Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4839.1798097505254738254
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WNMZd5tR;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2704732c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097505; x=1798702305; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ISLnIdCvWvamxtuRLf9LfxtgM/uJ0TjXpXqh15TLcy0=;
        b=WNMZd5tR4ya3a8YMv9W+DqRa9p+4t3KyIgzhMfGiJ0v3oddKOoPtUR+bVkSNWhe/P5
         CBW1jOXDQ+en7jpwqs/sTMa+IWYCna3jQvtOu+2cENDQENeZ9O2+kPkpzjAROkJW54yR
         j51Ni21CwNGPWejGJ2zFiGmib96vYnTnIJIS6XCyPtEiyFT6h2or1OexEJ0BBq6Fw49z
         GAcCn+piDyrpS2L8/W2EWb2lCzRqDGuONnKONfxJ1wELmDnMYGQ73uyV2zIqg0f521xU
         UIsomKJY7f2vIRa0Be+oYLkAMoj7L6+J3N95DXp2Rd3Vc6LAhVERYf/Txrc5rNk/7TDW
         /Qjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097505; x=1798702305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ISLnIdCvWvamxtuRLf9LfxtgM/uJ0TjXpXqh15TLcy0=;
        b=dphFbUs6kXTVHKTW9ZclBg+cL14RVet4UO2g5rHGiE/lU3jrF6s07YZAFcmnQQqvV2
         p0Ln6caTplopqwNuN9ecJxqrZVt2dnvTdy+dajNh/hRBzZJ9XxYf4NNIdhvNbp3EAeNI
         6uxepPLW6Ar5i/+lcfq8/VuAskFlnSWQ6t3lzGc2k2lqIDXPyu7r0gfwRkP6PQ0u5WPC
         xbbBkAIqzZKAPNQEgn539lRO5uoNA+7/0EBK4+RqpR+ueOP5SY8kiiLMDUs7m1qfaDhj
         IR8PHsFt1nXx9w0KisfSmln9E8hp3m0SNfyzmAEhwQT9uwpWvxGq6R38wRmOMLUUWprI
         Tn3g==
X-Gm-Message-State: AB4q+uHrKHmNm954ZHXCt366Z5TRJOr9Y+3WVJ4UJ8N/p3a4igRGwM4p
	vnpxk4eYmc/5hDDvz7+69V2f8wfX+WhJ+ijcaSN7Ry/KGcRVhcpNwxaGbCKP0KWUfIbko+de
X-Gm-Gg: AZFdTZfSlcITrsYiKJ0l4YrAaqPTL+Ymk2lNXpAbn/k3uevfeZWgBwZlrzKHfq8yYH5
	kwr8l0hoqHb2cmMBmzBQCNvoYq+XCijamW2UkHFaenN0scq7YEnKYkFEvJP9l+4vZx744VAVeZ1
	PSd3BimvcA1mcQovUDdtDU9Ul9Kx8NBsDSJNkSYqjNv5LS8jFr9DqvNjJvSLrwQkSUQFZI+bQE8
	BTAYl3Uzb8BydjLHzoa4K7IOW9upTLp2DBFOEjxqwbs3DhOzw5sx/skfkkv1G3X3hu+S8Jkkny7
	CBMo1zxSKKxPtYo2rMr2BX5oRqvaqtRbTWkcsx52aXKb81IW3DrmQT6ncIa1HZ+4jzmrgRczunY
	3dZd25UEYuWx+GExOtw1ItjBwyrQaH8UWxfvMc6pScwKUuHWu7voYz51ANsIV/U6GLuaD4blKBH
	zVtKgsoyac9C0PwD/0fCfql5jP2BSzPqIt0xNWvt/+8O2yZ6/VYsA6Eo3IkKlReqaCXMKW/KoM8
	0mRd+EXQd0u0ddSVfOWtvq8HeLrfvqKdCltpzUwUQynBQDPTM8fMT6kaQ12z6d+T6JYpto4Y8MF
	lpGFLy31BzFZlaNEafXnznR8sr4UcICATfQ1V939d3pq/5EQZbjYaXtKmtPCvZEAZrMp0Mya6/S
	butMz07bETF8rs21Y56Dkyw/PdVEgIVMWgXljUPyniU8+OQGXmuR6e0kYD92EYcmQqXEX5v7KsR
	VmxWafnInXmuCJh35N1My3EXdxyU9CSqAb4xGEA20lLOHdakGe/fhAM2XvLV5y31oD+CYAARiLX
	90xSOdhlENuRoDgkxQIH5uNtGJM7ycIB+leAcvWi3KYusRQ1L6o5048IKb3DcyqhxMDkW0SmFBW
	lq3n8hU/6P2lZGP4PK4MpLMOBg==
X-Received: by 2002:a05:701a:cc50:10b0:1b7:8467:f7ee with SMTP id a92af1059eb24-1c9b893e84amr7374299c88.31.1798097504470;
        Wed, 23 Dec 2026 23:31:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 13/17] pcp: Upgrade 7.2.3 -> 7.2.4
Date: Wed, 23 Dec 2026 23:31:18 -0800
Message-ID: <20261224073122.706848-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135014
Content-Type: text/plain; charset="utf-8"

- pmdalinux: new hinv.cpu.topology metrics, skip filesystems below an
  autofs indirect map
- libpcp: harden PDU decoding of value sets and event parameters, fix a
  pmParseUnitsStr hang and a nanosecond carry bug
- pmproxy: fix a memory leak and undefined behaviour
- pmsignal: optional audit log
- several pcp-dstat fixes

Drop the vendored libvalkey parallel build patch, it was merged upstream.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...cp-native_7.2.3.bb => pcp-native_7.2.4.bb} |  0
 meta-oe/recipes-support/pcp/pcp.inc           |  3 +-
 ...red-objects-depend-on-their-symlinke.patch | 53 -------------------
 .../pcp/{pcp_7.2.3.bb => pcp_7.2.4.bb}        |  0
 4 files changed, 1 insertion(+), 55 deletions(-)
 rename meta-oe/recipes-support/pcp/{pcp-native_7.2.3.bb => pcp-native_7.2.4.bb} (100%)
 delete mode 100644 meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
 rename meta-oe/recipes-support/pcp/{pcp_7.2.3.bb => pcp_7.2.4.bb} (100%)

diff --git a/meta-oe/recipes-support/pcp/pcp-native_7.2.3.bb b/meta-oe/recipes-support/pcp/pcp-native_7.2.4.bb
similarity index 100%
rename from meta-oe/recipes-support/pcp/pcp-native_7.2.3.bb
rename to meta-oe/recipes-support/pcp/pcp-native_7.2.4.bb
diff --git a/meta-oe/recipes-support/pcp/pcp.inc b/meta-oe/recipes-support/pcp/pcp.inc
index 5efe58bc07..5fef020aa8 100644
--- a/meta-oe/recipes-support/pcp/pcp.inc
+++ b/meta-oe/recipes-support/pcp/pcp.inc
@@ -10,11 +10,10 @@ COMPATIBLE_HOST:libc-musl = "null"
 SRC_URI = "git://github.com/performancecopilot/pcp;branch=main;protocol=https;tag=${PV} \
            file://0001-configure-Limit-the-header-search-to-sysroot.patch \
            file://0001-htop-Change-dependency-order-of-header-and-sourcefil.patch \
-           file://0001-build-Make-vendored-objects-depend-on-their-symlinke.patch \
            file://config.linux \
 	   "
 
-SRCREV = "0b812a88d6236f3b29c0e9b0bfedfae8eed7bfae"
+SRCREV = "5264586e6d0f39238896c42e8339f05c447a5aee"
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 
diff --git a/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch b/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
deleted file mode 100644
index 608d2cbc07..0000000000
--- a/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 80c93b77f2abba2fd63f04ee8902754d00cdfe39 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Mon, 30 Nov 2026 23:28:21 -0800
-Subject: [PATCH] build: fix parallel make race for vendored libvalkey and inih
- sources
-
-libvalkey and libpcp_web symlink the vendored libvalkey and inih sources
-into deps/ and add the dependency with
-
-  %.o: $(LIBVALKEY_XFILES)
-
-A pattern rule without a recipe is ignored by GNU make, so the objects
-only depend on their .c file through the built-in rule. With parallel
-make an object can be compiled before the headers are linked:
-
-  deps/libvalkey/src/adlist.c:30:10: fatal error: adlist.h: No such file or directory
-  make[3]: *** [<builtin>: deps/libvalkey/src/adlist.o] Error 1
-
-Make $(OBJECTS) depend on the linked files instead.
-
-Upstream-Status: Submitted [https://github.com/performancecopilot/pcp/pull/2816]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- src/libpcp_web/src/GNUmakefile | 2 +-
- src/libvalkey/src/GNUmakefile  | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/libpcp_web/src/GNUmakefile b/src/libpcp_web/src/GNUmakefile
-index 759c372..20b00d3 100644
---- a/src/libpcp_web/src/GNUmakefile
-+++ b/src/libpcp_web/src/GNUmakefile
-@@ -164,7 +164,7 @@ $(LIBTARGET): $(VERSION_SCRIPT) $(XFILES) $(INIH_XFILES) \
- 		$(TOPDIR)/src/libvalkey/src/libvalkey.a
- endif
- 
--%.o: $(INIH_XFILES)
-+$(OBJECTS): $(INIH_XFILES)
- 
- jsmn.o:		jsmn.c jsmn.h
- discover.o:	discover.h discover.c
-diff --git a/src/libvalkey/src/GNUmakefile b/src/libvalkey/src/GNUmakefile
-index c1608bb..03270c7 100644
---- a/src/libvalkey/src/GNUmakefile
-+++ b/src/libvalkey/src/GNUmakefile
-@@ -48,7 +48,7 @@ deps/libvalkey/include/valkey/adapters deps/libvalkey/include/valkey deps/libval
- $(LIBVALKEY_XFILES): | deps/libvalkey/include/valkey/adapters deps/libvalkey/include/valkey deps/libvalkey/src
- 	$(LN_S) -f $(realpath $(TOPDIR))/vendor/github.com/valkey-io/$(@:deps/%=%) $@
- 
--%.o: $(LIBVALKEY_XFILES)
-+$(OBJECTS): $(LIBVALKEY_XFILES)
- 
- install: default
- 	$(INSTALL) -m 755 $(STATICLIBTARGET) $(PCP_LIB_DIR)/$(STATICLIBTARGET)
diff --git a/meta-oe/recipes-support/pcp/pcp_7.2.3.bb b/meta-oe/recipes-support/pcp/pcp_7.2.4.bb
similarity index 100%
rename from meta-oe/recipes-support/pcp/pcp_7.2.3.bb
rename to meta-oe/recipes-support/pcp/pcp_7.2.4.bb
