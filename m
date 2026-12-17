Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17764.1797503755093214981
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E7E9Jff3;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so927049eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503754; x=1798108554; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0FKQ3wR9FHeFjjfz2afK9f+ufn7fw8I8yGMfGsM0kA=;
        b=E7E9Jff3w1qvIbFitPLQnWjXSwdPcY02a8EuqpgHJbg9k9dIB88dv3xGZyJqkJ06Mo
         Kx5mRf1rLzJsp10ymBFrxhy/Prd5Bxj2K3yPYh3UpWmp1ew/3IBNOj47mYP23ou4HDMF
         3i+/RXzV2rVnAhslOrU1GBIau9QFUXRpgrSt1u2TJYZ+1aI3yZIVm6V7fTv4igyTlCVJ
         egK7TNgLyXQ4w2cve4ygC7baKW33sp/yIOaJpvpAGeoB7fpIYWwScpE89wM8op5vvYFT
         wTKFHAd9qFYhiA/V8MAmCmks0Jd1+ZrHrWEtW3RcSnBGLtJPxjE2tzO58CW/kBVY4aeJ
         zuow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503754; x=1798108554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F0FKQ3wR9FHeFjjfz2afK9f+ufn7fw8I8yGMfGsM0kA=;
        b=B3z31s6evU93DeC+usekpjpamjl5wAW4Yzc8YeXCEgcj8ZxdrjGxRVJioh5silZ9dl
         M/18vyh8pWI+Mp428f22JRoupWGanw0xMtpoHdh6vZ1czH3yaKu84l3VhBkQ9M2NPNRv
         f1WepVMI+dRgIw1cKiGkwx6YZnJg1eeJjrTzTSICl4cKkWBFM88UYoDdoHy+yb2znwHM
         KYgEtH75RBV2mcDX8tr0uQpAq2K0w3A57pGeM9Wt+bpeQwB8RhxUhBCZwjVBhgVoXTTz
         NZQ/xm0QmQfV4A06H2hH/z4ou2I1e+VCqvI3fwQ3NhqAK2J5Sw60+bX4rYAvffOsKaHB
         FH6Q==
X-Gm-Message-State: AB4q+uF72vLrfFBjkP03ts1s7xeSUk0q0AJs89PwGLeod6dzL86Y/vIN
	cVTTDmKLT0ebLV+uJJ6rqtoM7sZYozyfDZrZsVwSmYrvq4jOqbDZ4cC31Khnsl42uwU=
X-Gm-Gg: AZFdTZfam+qxoJVdcpBFUGumP2PSSbQKNKyzjWZN4LHqCGUM0rxgXK0OnnCt2uIo/Et
	lGtsn1jDF86dHyTZF11i+XE8E1caYxXQEm1MPSExjLiKDb42aVYL20BCATf3NYlmz8iaArTbiUQ
	7SeIve3NHHAECDtIzR6rGEk3tBf/0/MWVsMtz/PRI7eHS5vXN0dPdIW1/qIcqFpm/ZG3k+vqu4T
	R/Lg+Ly07EOBnFz8mNwjDDSDEqzqKx62cA7flvCaDvGptFaWPgMppoMV71GL5wGcscn/rHqLaX3
	V1XRBdBGkQ8etlMAb5rLqPdADootLEjnV2gl/4gOUw4mUIcMR1HHqbqTvFlXzipISJ7uDcjUcIN
	xKeDBGn9uLYq5D1Wl7x+JhYGtWy40q7aL02ZRwiiB8C6DSsSLBaADpUNNqLkCxC6EzlY4eCs2V3
	Ggc6ldwM8Jly1ACrt5PvJjWwGJ9Lo4SFeD1I0KTrVYEGdoQhhQ+sPgiQrTBhXke17+u5WF7hCnb
	wATQa/QwU7wu549c3rnExLC5f3oNHzF41MK7/+tayFqb1Lg6nnDfP2j/Ae83Fun6nJuX1clhaO4
	6108svzxaji63552RY2vcc8AARJ6lAbFZLx38wPqw/pHQJwNsANq6E6wYj0BFeBYC0smtYDQhI0
	NfEQmeXfu8rvPYAmf3sR2Rhp4QwgyCDHtCdU3Lqp2R79A29RV8hDVUQhPdrLKV9ESmNMoSTaaef
	8G9yOTiWsV1UJr3lQTvoLuZ8lMCueFOo9juQcAstBirmHS8vn8m9ldecHUivUuaEN80jU/Gqlo7
	IQ5HPThpDrOLP9MRNbMKSmTlY69M6Nau3KjsZGpumgpozr3uXYv8nzzs+2JolI88IZJINBbdTFB
	6lIoPc/quUMUazKZ447H5gxnbA==
X-Received: by 2002:a05:7300:b213:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38a7262c847mr2063155eec.15.1797503754271;
        Thu, 17 Dec 2026 02:35:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 10/21] webkitgtk3: Fix a race on GeneratedSerializers.h
Date: Thu, 17 Dec 2026 02:35:28 -0800
Message-ID: <20261217103539.603366-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134553
Content-Type: text/plain; charset="utf-8"

With clang, WebKit builds the UIProcess, WebProcess, GPUProcess and
NetworkProcess sources as OBJECT library subtargets with their own
precompiled prefix header. Ninja only orders those compiles after the
generated headers listed in WebKit_HEADERS, and GeneratedSerializers.h
and GeneratedWebKitSecureCoding.h are not listed there. The prefix
headers include ArgumentCoders.h, which includes GeneratedSerializers.h,
so with enough parallelism the PCH compiles start before it exists:

  FAILED: Source/WebKit/CMakeFiles/WebKitUIProcess.dir/cmake_pch.hxx.pch
  Source/WebKit/Platform/IPC/ArgumentCoders.h:31:10: fatal error:
  'GeneratedSerializers.h' file not found

Add both headers to WebKit_HEADERS, the same patch oe-core carries for
webkitgtk. webkitgtk3 is the gtk3 build of the same source; the patch
applies unchanged to 2.54.5.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...it-process-subtargets-after-generate.patch | 49 +++++++++++++++++++
 .../webkitgtk/webkitgtk3_2.54.5.bb            |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch

diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch
new file mode 100644
index 0000000000..1eab0fc531
--- /dev/null
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch
@@ -0,0 +1,49 @@
+From bf9ae5a7ea3414d900d19391fcf03675980fe3bb Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 8 Dec 2026 23:56:49 -0800
+Subject: [PATCH] [CMake] Order WebKit process subtargets after generated
+ serializers
+
+With clang, WEBKIT_DEFINE_SUBTARGET_WITH_PREFIX moves the UIProcess,
+WebProcess, GPUProcess and NetworkProcess sources into OBJECT library
+subtargets with their own precompiled prefix header. A subtarget gets
+the parent's WebKit_HEADERS as sources, so Ninja orders its compiles
+after every generated header listed there.
+
+GeneratedSerializers.h and GeneratedWebKitSecureCoding.h are only
+listed as outputs of the generate-serializers.py custom command, which
+belongs to the WebKit target. The prefix headers include
+ArgumentCoders.h, which includes GeneratedSerializers.h, so with enough
+parallelism the PCH compiles start before the header exists:
+
+  FAILED: Source/WebKit/CMakeFiles/WebKitUIProcess.dir/cmake_pch.hxx.pch
+  Source/WebKit/Platform/IPC/ArgumentCoders.h:31:10: fatal error:
+  'GeneratedSerializers.h' file not found
+
+Add both generated headers to WebKit_HEADERS.
+
+Upstream-Status: Submitted [https://github.com/WebKit/WebKit/pull/84023]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ Source/WebKit/CMakeLists.txt | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/Source/WebKit/CMakeLists.txt b/Source/WebKit/CMakeLists.txt
+index fd21e35..8b1ea6d 100644
+--- a/Source/WebKit/CMakeLists.txt
++++ b/Source/WebKit/CMakeLists.txt
+@@ -1228,6 +1228,14 @@ add_custom_command(
+     VERBATIM
+ )
+ 
++# The WebKit*Process subtargets only order their compiles after the generated
++# files listed in WebKit_HEADERS. Their prefix headers include
++# ArgumentCoders.h, which includes GeneratedSerializers.h.
++list(APPEND WebKit_HEADERS
++    ${WebKit_DERIVED_SOURCES_DIR}/GeneratedSerializers.h
++    ${WebKit_DERIVED_SOURCES_DIR}/GeneratedWebKitSecureCoding.h
++)
++
+ # These files are very large and exhaust virtual memory on 32-bit ARM.
+ if (WTF_CPU_ARM AND NOT CMAKE_CROSSCOMPILING)
+     set(GeneratedSerializers_COMPILE_OPTIONS -O0 -DRELEASE_WITHOUT_OPTIMIZATIONS=ON)
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
index c8f7e8dad4..bdc129013a 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
@@ -23,6 +23,7 @@ SRC_URI = "https://www.webkitgtk.org/releases/webkitgtk-${PV}.tar.xz \
            file://fix-ftbfs-riscv64.patch \
            file://0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch \
+           file://0001-CMake-Order-WebKit-process-subtargets-after-generate.patch \
            "
 SRC_URI[sha256sum] = "006a84c92c71a7f168d4dce7db8b3cbe7bd92fe6cb5c87565cdbfd56aedbd7b1"
 
