Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10331.1797657096770233809
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0cXzo/Pv;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2898875c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657096; x=1798261896; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/tEK8zyW8vuCEZwoQaLpljdgF/eZIU1uEOl0Qq2OU8=;
        b=0cXzo/PvCmyyfjp3rBgXAlDLJftlvmuxPLoXEualchkZL75gsDSkDYYsHeo3KyS/w5
         ILyxsHPV0Z5CDjOBBZ/Y0uhhbCH7l+sZ0OvQGOL+b9dgBi4qMtn6VqnBTyPi/epfwEm+
         CiF10L/+tU0MZf6CTOYvxur4VfocRiWVUTpmkMHCoB0ZvIdcgOQC8bjUX/9Ap1WjU6jE
         nPKsWq9ORVzWtpN/EeD9Q4ItaigiUsa9+tBtWPPvvTYJpryTBhRvH5+nMhgmEDCoSt6C
         5kaw5AM9PC9hxOFP5dYA6UaGon+qTNQrWSn0xKT9EsO3Lz6vKg4x8YQc00SW2Fn5zsLk
         zT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657096; x=1798261896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E/tEK8zyW8vuCEZwoQaLpljdgF/eZIU1uEOl0Qq2OU8=;
        b=jTx/YgYTMaNZC7YR+ElPqDNAN703zJLPDBLeTuDxMr3hVGMmnpwHC77MdDKh8Mi774
         KtPXZROMA8Rdl6UC9PesCV5o1kKKeV11mWzmJyOE9tMpgv5yu3CSKyJ+hpDMOr60/8C1
         1cmNaspKiDc0dqmWbfeKQCKKrvKRPq0xLUbFFn8bHj2ltBMOyA+6yndpn2mDC58lUHJT
         Ts2LSaZoP/uhYTAByV/lXP1gqJi7Bs0/pAGIGWfglkExWOEYoPWNJRG6Rv6WmFe+ow1Y
         9WPLygmUWXno4l4pgVMRoXC2yLzq1r4WRD60VjZwu7bo9GSxVbbrVZcwokaAb4ESKv0J
         WJrg==
X-Gm-Message-State: AB4q+uHbM+OUEycTqxSYJD0sOxLQLjcEy53+Vcdoa0laVUCL4os7ROCm
	1w0B5wnpPS5u6GkgAoP/6QBoo2UJiLpUsOyh0jg1DsEkJkyzjcgQliO3A3Q6n76/ARM=
X-Gm-Gg: AZFdTZfQCiW3wAqwhRAMdM7vAK6NfW8dx9AGm5GHf7+M34duHKmvHbTMvgUyX3dOLKt
	rRxX6WmNu9p0niilzys4829ckfH+Xpq83uFvIn/XvSw8jfPz+prsdQRSudVZII7UhGIYWWSWiVP
	WR3kscl6/m7n1uHoyBfGqbCDXfhHIysB6mf1+F0bwwrBMC+z+2PGXPsT8bU5bYxbgNlliAfv1r9
	joT9SYny0IyPd4OyVeSpXO4qKdpxzqb5cZN6hehsTBSHe9sn7YTX0El86BeSBySJqXF/IxlBOx/
	2Ra3tT43o51s52qDuXeO4dJILEXD40DdLSzFisJFklnWUfM/+IvluOMnsV04t+gqT8WLU+ecqfq
	Y21qFgv3w0QWY5pqM+twULNFRUTLlOxqxp24oR0Io3rXOdx8qABsY3piWDe/AvZCe6panj1rkvP
	2r9myDzQYShTL1Uhy58actPBAFvuTZsQLftEwclm7vYrT0ipcsbgqqIpm6YHlDyQ3ZkDle4BqWi
	XqF/9VqELFPYL3xrm1h2ORRKdUTCWnakuv9PqB+mEG6MmkjMJY/ytddvDBFpNLlZ2j3CqTUf/4B
	AGmn/npP0zA29z3xNq3B8IVcwdieGTFL0iGPz/WaaadsC8ZkD1QU8p0GIBXPlU5GMd6c9Mu05nk
	xFAT2HLDdNkxSBcM6ymUvbFhC1eTVwuH2Wq6/yAvf1xaFeTZskMvJ4kcs4+BwcCxGHIK4qtVono
	jwFxK5J8bEfYceotrjrWAtIZJdd1U+RddRfAo+qBPF+vZ8qE0MMpPCX16CTfo+Jo5d1kMwv0z5n
	j94AhK3TILv1NSA2J6lpIKo1PEicZ2zDBxfMAe8AUee7ogCpSYcNvcNUKGOzQh3IPV6SF6l7QLy
	5E2Kf7U4piJI14K1AAhO9Ggtk40=
X-Received: by 2002:a05:701a:cbcd:20b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c1c3fb749emr450998c88.28.1797657096042;
        Fri, 18 Dec 2026 21:11:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 05/12] fastfetch: Upgrade 2.72.0 -> 2.73.0
Date: Fri, 18 Dec 2026 21:11:22 -0800
Message-ID: <20261219051129.75099-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134659
Content-Type: text/plain; charset="utf-8"

- New NPU and PowerProfile modules; SATA/SAS disk temperature via the
  drivetemp hwmon driver and friendly names for dm/md/zd virtual disks
  on Linux.
- Many fixes: UTF-8 aware format string truncation/padding, nouveau GPU
  detection with kernel headers older than 6.6, building without libdrm
  or DRM headers, out-of-bounds reads in OS/Wifi/Guix parsing, DRM
  connector property leak, D-Bus media crash, NVMe temperature with
  hwmon index >= 10, CPU temperature for x86_pkg_temp zones.
- Builds without utmpx.h and links with LLD in the dynamic/static
  BINARY_LINK_TYPE modes (libxcb/libX11 linked explicitly, no more
  --copy-dt-needed-entries).

Drop the three patches from PR 2714, merged upstream for this release.
Add UPSTREAM_CHECK_GITTAGREGEX for the X.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...opy-dt-needed-entries-if-the-linker-.patch | 37 ---------------
 ...ent-to-endutent-when-utmpx.h-is-unav.patch | 29 ------------
 ...cb-and-libX11-explicitly-when-not-us.patch | 45 -------------------
 ...astfetch_2.72.0.bb => fastfetch_2.73.0.bb} | 10 ++---
 4 files changed, 4 insertions(+), 117 deletions(-)
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch
 delete mode 100644 meta-oe/recipes-support/fastfetch/fastfetch/0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.72.0.bb => fastfetch_2.73.0.bb} (90%)

diff --git a/meta-oe/recipes-support/fastfetch/fastfetch/0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch b/meta-oe/recipes-support/fastfetch/fastfetch/0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch
deleted file mode 100644
index 5327a11eca..0000000000
--- a/meta-oe/recipes-support/fastfetch/fastfetch/0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From ded9ccd14cb81e19a3d9335f21f68bf76f0c5ebe Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 11 Nov 2026 17:50:38 -0800
-Subject: [PATCH 1/3] CMake: Only use --copy-dt-needed-entries if the linker
- supports it
-
-LLD does not implement --copy-dt-needed-entries. With
-BINARY_LINK_TYPE=dynamic the flag is added to CMAKE_EXE_LINKER_FLAGS
-before the configure checks run, so every check that links (utmpx.h,
-glob, wordexp, pthread_timedjoin_np, ...) fails and fastfetch is built
-with those features silently disabled.
-
-Check that the linker accepts the flag before adding it.
-
-Upstream-Status: Submitted [https://github.com/fastfetch-cli/fastfetch/pull/2714]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- CMakeLists.txt | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a2723050..93cb984f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1732,7 +1732,11 @@ if(NOT BINARY_LINK_TYPE STREQUAL "dlopen")
-     message(STATUS "Enabling custom link type: ${BINARY_LINK_TYPE}")
-     target_compile_definitions(libfastfetch PUBLIC FF_DISABLE_DLOPEN=1)
-     if(NOT WIN32)
--        set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,--copy-dt-needed-entries")
-+        include(CheckLinkerFlag)
-+        check_linker_flag(C "-Wl,--copy-dt-needed-entries" HAVE_LINKER_COPY_DT_NEEDED_ENTRIES)
-+        if(HAVE_LINKER_COPY_DT_NEEDED_ENTRIES)
-+            set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,--copy-dt-needed-entries")
-+        endif()
-     endif()
- endif()
- 
diff --git a/meta-oe/recipes-support/fastfetch/fastfetch/0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch b/meta-oe/recipes-support/fastfetch/fastfetch/0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch
deleted file mode 100644
index b96285fe5f..0000000000
--- a/meta-oe/recipes-support/fastfetch/fastfetch/0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From e1bd0ad4ce45a612db3db27687836036a3e76581 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 11 Nov 2026 17:50:39 -0800
-Subject: [PATCH 2/3] users: Map endutxent to endutent when utmpx.h is
- unavailable
-
-The utmp.h fallback maps setutxent and getutxent but not endutxent,
-which is called unconditionally, so the build fails with:
-
-error: use of undeclared identifier 'endutxent'; did you mean 'endutent'?
-
-Upstream-Status: Submitted [https://github.com/fastfetch-cli/fastfetch/pull/2714]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/detection/users/users_linux.c | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/detection/users/users_linux.c b/src/detection/users/users_linux.c
-index e304b29c..d39fb765 100644
---- a/src/detection/users/users_linux.c
-+++ b/src/detection/users/users_linux.c
-@@ -15,6 +15,7 @@
-     #define utmpx utmp
-     #define setutxent setutent
-     #define getutxent getutent
-+    #define endutxent endutent
- #endif
- #if __linux__ || __GNU__
-     #include <netinet/in.h>
diff --git a/meta-oe/recipes-support/fastfetch/fastfetch/0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch b/meta-oe/recipes-support/fastfetch/fastfetch/0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch
deleted file mode 100644
index 5b39e94846..0000000000
--- a/meta-oe/recipes-support/fastfetch/fastfetch/0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 43d0a65e74b2198b53e66b87499e2eb73c8701c4 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 11 Nov 2026 17:57:05 -0800
-Subject: [PATCH 3/3] CMake: links libxcb and libX11 explicitly when not using
- dlopen
-
-fastfetch calls libxcb and libX11 functions directly, but only links
-xcb-randr and xrandr, whose pkg-config files list the core libraries in
-Requires.private. GNU ld resolves them through
---copy-dt-needed-entries; LLD has no such option and fails with
-undefined symbols such as xcb_connect and XOpenDisplay.
-
-Link libxcb and libX11 explicitly in the dynamic and static link modes.
-
-Upstream-Status: Submitted [https://github.com/fastfetch-cli/fastfetch/pull/2714]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- CMakeLists.txt | 14 ++++++++++++++
- 1 file changed, 14 insertions(+)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 93cb984f..de6864a2 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1926,6 +1926,20 @@ ff_lib_enable(ELF
-     "libelf"
-     "libelf"
- )
-+# xcb-randr and xrandr only list libxcb and libX11 in Requires.private, but
-+# fastfetch calls into them directly, so link them explicitly.
-+if(NOT BINARY_LINK_TYPE STREQUAL "dlopen" AND PKG_CONFIG_FOUND)
-+    if(XCB_RANDR_FOUND)
-+        pkg_check_modules(XCB QUIET xcb)
-+        target_link_directories(libfastfetch PRIVATE ${XCB_LIBRARY_DIRS})
-+        target_link_libraries(libfastfetch PRIVATE ${XCB_LIBRARIES})
-+    endif()
-+    if(XRANDR_FOUND OR GLX_FOUND OR VAX11_FOUND)
-+        pkg_check_modules(X11 QUIET x11)
-+        target_link_directories(libfastfetch PRIVATE ${X11_LIBRARY_DIRS})
-+        target_link_libraries(libfastfetch PRIVATE ${X11_LIBRARIES})
-+    endif()
-+endif()
- if(ENABLE_LUA)
-     # Lua is a special case since its CMake config does not follow the usual pattern
-     find_package(Lua QUIET)
diff --git a/meta-oe/recipes-support/fastfetch/fastfetch_2.72.0.bb b/meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb
similarity index 90%
rename from meta-oe/recipes-support/fastfetch/fastfetch_2.72.0.bb
rename to meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb
index 63cbf479d1..0cbde246a9 100644
--- a/meta-oe/recipes-support/fastfetch/fastfetch_2.72.0.bb
+++ b/meta-oe/recipes-support/fastfetch/fastfetch_2.73.0.bb
@@ -10,12 +10,10 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2090e7d93df7ad5a3d41f6fb4226ac76"
 
 DEPENDS = "yyjson"
 
-SRC_URI = "git://github.com/fastfetch-cli/fastfetch.git;protocol=https;branch=master;tag=${PV} \
-           file://0001-CMake-Only-use-copy-dt-needed-entries-if-the-linker-.patch \
-           file://0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-unav.patch \
-           file://0003-CMake-links-libxcb-and-libX11-explicitly-when-not-us.patch \
-           "
-SRCREV = "27b8f8bb21f19241b7b68f79af49f35ad61f4edc"
+SRC_URI = "git://github.com/fastfetch-cli/fastfetch.git;protocol=https;branch=master;tag=${PV}"
+SRCREV = "189cc35a8b51be452cedac13b1147976176b47d3"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig
 
