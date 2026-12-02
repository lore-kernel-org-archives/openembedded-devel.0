Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32832.1796207062650787482
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DvqpFdvc;
 spf=pass (domain: konsulko.com, ip: 209.85.128.49, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so162078895e9.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207061; x=1796811861; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QoEYiZr3G6pw/P4xfGM6gR9b6SGL9Pqvyw1fnrVrZZs=;
        b=DvqpFdvcNujYX4BYnC/NhYHuFY4tPkpJqacx4X81IH/bJrVRNpPWaPvGHfLYds1nFR
         Uv5v4j4FfdlSPktv9MW7H4mfN/z09Z3sYXYsohkSwp+a0JTIKbGaGKF4yoju6AgalT8p
         wqG3QZ2K5Z6D+UhYSCCtacLsWd1JLeZR3nyJM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207061; x=1796811861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QoEYiZr3G6pw/P4xfGM6gR9b6SGL9Pqvyw1fnrVrZZs=;
        b=12h8Ciy/xVHjcnNpd3T1lBAn0LMDYFXzBfAqVZfapF1sjO2tATAbIeJiRm4If9PtG7
         bb6W0GrkqBJXLZK7yhDkDQOWwrtEAaP37EKwYK/A6FH86L16j4O/fUm+9qcKfAdrG1oG
         d90yWfmicZMvr4X6mYtoVXSqrYtI+rSrJM2M35Xu+vcJQ8mJBV6zTgyti69J27GPG0Qr
         9ETNXtJE/0cOzbrj4VDkJfwo/X2WJ2uaurktcS0eMGvGlnaFVlc9foIF8m3Lsa5shBQq
         TF9vbiLj+yddoke5vNS+QPjo2PlLWKwlMTNVFCezg0hgNiRdujEj6IP4ylXcyuhuUyZ/
         YEMA==
X-Gm-Message-State: APuU4Z8O8JSo8Epnegx4/dZjPlZUQocG6N2olhYxeIezLP6j3ODE0s4d
	tw6xKC2c1rU0CBb0mPukXKYUF6mLR21nNRM3JfQWrZq5WlaRNtV3stoeaSjTBrM0uMp5JedGepN
	FHnb4
X-Gm-Gg: AZFdTZfzkBNW8Q1tIR56H865GIW8IvIx57MlBytO2MfcO3wPtQfrrP0uj9grPgqx16O
	ejzIdi0Fd8vcMalcwAi+6gh2cgZbrBKfJj+wKU6fDU9sQEkZViLGlHLveubSPPlmroTaHkWMOFu
	/WLz0potvvoreYRH+UTsOGTB625MWjIBUISTJ8U4Q5Rbm47AhIl5Z7+bTQQACfnWQA8BaLRvO1C
	HyZoiPs6KN4dtQru2ZcqEcsDN3bbkLnwQ/YcFFFZDNNSFY+4UkzldNG/HXUNBZBZINy5O37L2ZI
	09PN2pdNYBqqKf17MNPt35sWV2d/PoEvh5NDWxMH0ywokatQE7EWOEvY+yxHhz5Q1usL0oI48+I
	EAZUuTG9FhoBySi+BFSyaDUcNjnEHxBLLl1AQiL+RXCzqu2DMY4Snq3jheQUTE1YyM5HXCaS+0D
	RKmDTl9t8kcuQYoEAp4p0wnKWX/2neYyf+pP3HfF/KC8QbUEMj57zBEsEzhV6mP92ByqsMq4WOU
	HEmU9DRl0ZUdIuxZhzpKXYdckaYsm0CZ8XbOc9v9107MpoTZHkozYVaSr8drm+STI2xdrHfDkdB
	n6mAOZdnJLHXyCeC9yM688R5swNmn/NbCNalqLDfY1zWW0tXGnLqhsrzjKUP9dxcityTV9QDyI9
	0Wo2qjymc5eFHr167V+yJnEl6gX4wgi0LDr18dekzUvk9xPK6RmC1tg==
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr784633425e9.16.1796207061133;
        Wed, 02 Dec 2026 02:24:21 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:20 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 5/6] webkitgtk3: Upgrade 2.54.3 -> 2.54.4
Date: Wed,  2 Dec 2026 12:24:14 +0200
Message-ID: <20261202102415.431921-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202102415.431921-1-leon.anavi@konsulko.com>
References: <20261202102415.431921-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133830
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.54.4:

- Handle setting the GTK_INPUT_HINT_NO_SPELLCHECK when the spell
  checking input hint is not set for input elements.
- Ensure that the on-screen keyboard is correctly requested when
  using GTK 4.14 and newer.
- Improve memory usage when reading WebSocket incoming data blobs
  into ArrayBuffer.
- Improve handling of critical memory pressure conditions.
- Workaround GL/EGL fence file descriptor leak in certain versions
  of the Nvidia proprietary GPU driver.
- Fix fullscreen video playback in Reddit and potentially other
  video sites.
- Fix gamepad input not delivered when web views are mapped and
  visible, but not focused.
- Fix the build with release logging disabled.
- Fix the build when using the bundled libsysprof-capture library.
- Fix several crashes and rendering issues.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...ake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch | 2 +-
 ...ndGObjectIntrospection.cmake-prefix-variables-obta.patch | 4 ++--
 ...urce-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch | 2 +-
 ...bpas-Do-not-include-stdatomic.h-from-C-translation.patch | 2 +-
 .../webkitgtk/webkitgtk3/fix-ftbfs-riscv64.patch            | 2 +-
 .../webkitgtk/webkitgtk3/no-musttail-arm.patch              | 6 +++---
 .../webkitgtk/webkitgtk3/reproducibility.patch              | 2 +-
 .../recipes-support/webkitgtk/webkitgtk3/sys_futex.patch    | 2 +-
 .../webkitgtk/webkitgtk3/t6-not-declared.patch              | 2 +-
 .../{webkitgtk3_2.54.3.bb => webkitgtk3_2.54.4.bb}          | 2 +-
 10 files changed, 13 insertions(+), 13 deletions(-)
 rename meta-oe/recipes-support/webkitgtk/{webkitgtk3_2.54.3.bb => webkitgtk3_2.54.4.bb} (99%)

diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch
index 5e1fb8b265..63e4af15a7 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Add-a-variable-to-control-macro-__PAS_ALWAYS_I.patch
@@ -1,4 +1,4 @@
-From 73f7316ee08a5369555e3e631d48ba6a5a01cf9e Mon Sep 17 00:00:00 2001
+From 91f030f9a436e71e729f3036f06ac02c92898add Mon Sep 17 00:00:00 2001
 From: Kai Kang <kai.kang@windriver.com>
 Date: Fri, 11 Aug 2023 14:20:48 +0800
 Subject: [PATCH] Add a variable to control macro
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-FindGObjectIntrospection.cmake-prefix-variables-obta.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-FindGObjectIntrospection.cmake-prefix-variables-obta.patch
index 5a9be94836..504b72333f 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-FindGObjectIntrospection.cmake-prefix-variables-obta.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-FindGObjectIntrospection.cmake-prefix-variables-obta.patch
@@ -1,4 +1,4 @@
-From 773c76b7f22c213fd8b67dc6952c3c715973ee4d Mon Sep 17 00:00:00 2001
+From e8c0a75b4f0b792efd6bcdbd2d03348360090c75 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 27 Oct 2015 16:02:19 +0200
 Subject: [PATCH] FindGObjectIntrospection.cmake: prefix variables obtained
@@ -14,7 +14,7 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
  1 file changed, 3 insertions(+)
 
 diff --git a/Source/cmake/FindGI.cmake b/Source/cmake/FindGI.cmake
-index a8a56fdd..572ca99c 100644
+index d7f8ccad..7c7fe3d6 100644
 --- a/Source/cmake/FindGI.cmake
 +++ b/Source/cmake/FindGI.cmake
 @@ -72,6 +72,9 @@ if (PKG_CONFIG_FOUND)
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch
index cabdd3dab1..38732da1d3 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch
@@ -1,4 +1,4 @@
-From f4361f879eefd480197ba0210d102c2100a4c24b Mon Sep 17 00:00:00 2001
+From 5cce89562573eb67fe4beb8551154b0ecbaaac89 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Sun, 21 Jun 2026 22:57:24 +0200
 Subject: [PATCH] Source/cmake/FindGLib.cmake: do not set include dirs from
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch
index ef962bd742..6da158d508 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch
@@ -1,4 +1,4 @@
-From ed10e504c0a627769973d3078548bbd54ed750f9 Mon Sep 17 00:00:00 2001
+From 0051007aa4e857fa8c1d5c30b99741c10ceb5c57 Mon Sep 17 00:00:00 2001
 From: Pablo Saavedra <psaavedra@igalia.com>
 Date: Thu, 17 Sep 2026 12:05:38 +0200
 Subject: [PATCH] Do not include <stdatomic.h> from C++ translation units
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/fix-ftbfs-riscv64.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/fix-ftbfs-riscv64.patch
index 5d1687f039..260e429650 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/fix-ftbfs-riscv64.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/fix-ftbfs-riscv64.patch
@@ -1,4 +1,4 @@
-From c9ef6dd13cbdc16b1ba50757451d631f572c723d Mon Sep 17 00:00:00 2001
+From b4cdfadcba0b4a77539bc36220c4d8b924a7f27c Mon Sep 17 00:00:00 2001
 From: Alberto Garcia <berto@igalia.com>
 Date: Fri, 19 Dec 2025 10:10:41 +0000
 Subject: [PATCH] Use WTF_CPU_UNKNOWN when building for riscv64
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/no-musttail-arm.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/no-musttail-arm.patch
index 411164433a..17c08fbc59 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/no-musttail-arm.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/no-musttail-arm.patch
@@ -1,4 +1,4 @@
-From 4602261fa44d6bbb4c3698c79e08a6a40a6edc5a Mon Sep 17 00:00:00 2001
+From 4cc89b90b1a5e2eaf3eef1d9e98cbf2bb7c82df6 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Fri, 12 Jan 2024 09:21:39 -0800
 Subject: [PATCH] clang/arm: Do not use MUST_TAIL_CALL
@@ -20,10 +20,10 @@ Signed-off-by: Kai Kang <kai.kang@windriver.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/Source/WTF/wtf/Compiler.h b/Source/WTF/wtf/Compiler.h
-index 16e416d..68dd9a0 100644
+index acfa14f7..035df5bc 100644
 --- a/Source/WTF/wtf/Compiler.h
 +++ b/Source/WTF/wtf/Compiler.h
-@@ -290,7 +290,7 @@
+@@ -304,7 +304,7 @@
  // written for 64-bit may fail to tail call on 32-bit.
  // It also doesn't work on ppc64le: https://github.com/llvm/llvm-project/issues/98859
  // and on Windows: https://github.com/llvm/llvm-project/issues/116568
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/reproducibility.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/reproducibility.patch
index 9ca40a0ad3..c7f169a306 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/reproducibility.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/reproducibility.patch
@@ -1,4 +1,4 @@
-From f0c2db534b2807465a36f6e23011dad9cf711da3 Mon Sep 17 00:00:00 2001
+From 6dedcb73982084241edfa17512ef1ad755f01856 Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Mon, 3 Jan 2022 14:18:34 +0000
 Subject: [PATCH] webkitgtk: Add reproducibility fix
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/sys_futex.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/sys_futex.patch
index decd5d0d5c..8d8bf3ba30 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/sys_futex.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/sys_futex.patch
@@ -1,4 +1,4 @@
-From d537da81bbec0c05e10525c0a29e0af9128c0ce4 Mon Sep 17 00:00:00 2001
+From a63e3b46d44304f492f0461aaf4725aeeb5262b3 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 18 Dec 2024 20:24:22 -0800
 Subject: [PATCH] Fix build on newer 32bit architectures with only 64bit time_t
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3/t6-not-declared.patch b/meta-oe/recipes-support/webkitgtk/webkitgtk3/t6-not-declared.patch
index 2a59f3b2d9..14ca314c80 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3/t6-not-declared.patch
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3/t6-not-declared.patch
@@ -1,4 +1,4 @@
-From 668ee03b07f9d64b1e7eaefba6c74ed1975f7b7c Mon Sep 17 00:00:00 2001
+From b8fa91264baa0c50bbccd10a00be1b42de8e0557 Mon Sep 17 00:00:00 2001
 From: Michael Catanzaro <mcatanzaro@redhat.com>
 Date: Mon, 5 Feb 2024 11:00:49 -0600
 Subject: [PATCH] =?UTF-8?q?LowLevelInterpreter.cpp:339:21:=20error:=20?=
diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.3.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
similarity index 99%
rename from meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.3.bb
rename to meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
index 2919fe53da..e5cb96bbac 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.3.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.4.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://www.webkitgtk.org/releases/webkitgtk-${PV}.tar.xz \
            file://0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch \
            "
-SRC_URI[sha256sum] = "2779c1b46f88762e8400650271ba14452dc4e30b37059981552d8b562b7d0862"
+SRC_URI[sha256sum] = "de57254e61b024d60f2a17455c7bcee50722a118f2b623afa0ad42ad1d2c0b6d"
 
 inherit cmake pkgconfig gobject-introspection perlnative features_check upstream-version-is-even gi-docgen
 
-- 
2.47.3

