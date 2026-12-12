Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28792.1797051961049737361
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:06:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fvVljhDZ;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f045b921caso9971215ad.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 21:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051960; x=1797656760; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fp6Fm33JU69ZLr85nBE9SMW13SWnuvCM+Q+5dxmGM4U=;
        b=fvVljhDZuyIZ66euFfiQ2lWWPpJKLGjBJnGHuM1D4hPurYCEgj9kjk775bbVIjvCKz
         V8WcFM5nQDOB+b6ImEA04NbXEvMz55CHugGCJpTmUyob6ICIKwZKXp79juD/uvLEfu7C
         uoD26enEH8zM1IIuGf1nltis+gWpKqdnannxkw2nP7EjQo/KFX/ZJXWd2AxvboB93pTe
         GX2R3/QaNYnTbGW4kR7ylvb27z5tBrlI23y9IR+OUR9tLNyZSzYh4h+2YXPBxoc+Isbp
         qU8r3Pdu6kENsKQA5R4ZGZjK2z7t4kssYbL9pTQ615WdhyALrLxBAdmhtrFnNe6rL79i
         jGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051960; x=1797656760;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fp6Fm33JU69ZLr85nBE9SMW13SWnuvCM+Q+5dxmGM4U=;
        b=XioLZUo6OY5zampsiuyZ/72xMrBGQ/MmVnlb/zxFnhJJIseN8fjipP8+4TQ+AxoDBY
         wROZWiy0QQqtnmGk1IfPmZKxrXzpSFPm9K/LEhEfJ1KoPgsw+UiFBc+IFaHPXFJLGfVO
         /j6mcvH58cSLbI6HzISc7WWGpojikmG8+ItYV6uJiyuvpz27nkTQY7Mm4U/EkCYdFAb4
         VXfaUANA8W02wmYjcWr0NJsf2Ysbe8CLnaum3kqyy7bB3N29dG/zstiuAs7vbEqWoWEI
         c0qkMKFReexRboiMg/oCCjsibB80L5SRPYujBIJU2tzp4Qt+NcF1TAo1Ik32h59yxF/B
         vuHg==
X-Gm-Message-State: AB4q+uF0yc4EZYNjuwe5Vm7Ur1gMshC3ry66flMgT4wakcpmihsJ0WiK
	rfqzoMisIusiZjwpUC3iyXXIG3uvDM5V2poUj6cd+8AlbB196YbtWBczdAA4merKOMA=
X-Gm-Gg: AZFdTZetH7KJZfTL5XrhJs2B7NMNOQkpZSwiOMW/9CkNSbS1pgRHRImqqJQzvc3tfyk
	p09FBggAZzEmbhDSTq+5TQeiZMXA6IgJ8D7l/2OCcQKp4IIhI59NmncXlSdzXudUFdFglcM6GOU
	wiHNgQlaUUsgrYFFPL545Xi7nGtBjptXtz1hur+YJOxB0v+yXyw/zE0CGR5iAG3DIj8rT2sePsy
	cDC9j1MJvDZeOmBWpobs+mGgH2Wc6LAS5/3B8QADrdQyowfdheRWPePzJp2/OvDqs2f/fTM5An7
	L9wqYYEPjP9ucuBd6yQd6qH3/kTFdeSQApiN5alRTiA5T0x2Hgz1SXDTFUf1R1h0cbLyZkQatf/
	M0wiE1vgpJTs+7dx6RDjSzvbgi059IqT3uSxbr41kZXoaEGy8/J+P0a2JJhUby/2g9N55j9tUIn
	HLffboNiKlbHuqyGPXPA+kQ3n3PQ06K6j6ySXltS61mZm3RdAiBsgP4e+AEiAFhwY7AeXCUDWNJ
	fj9PUNZ16qrzhTF3SWX4HlOHwgidjNeE2AUKsYxduOFCXqTNkeMOg9sXhGzJyfel87crU9cG9jk
	tRuMwaR7SI/ezt7IhaR6nmg8o1NPjtQHjabBKNOIn7gvqzsotuU0wHN/wX/X3xg=
X-Received: by 2002:a17:903:2289:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f4a93e12f9mr187635ad.57.1797051960308;
        Fri, 11 Dec 2026 21:06:00 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d04a8sm32201495ad.9.2026.12.11.21.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:06:00 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] whisper-cpp: add sdl2 PACKAGECONFIG
Date: Sat, 12 Dec 2026 05:05:58 +0000
Message-ID: <20261212050558.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 05:06:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134348
Content-Type: text/plain; charset="utf-8"

whisper-stream transcribes live microphone input through SDL2. Add a
PACKAGECONFIG for it, disabled by default.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
The carried cmake patch is whisper.cpp PR 4252. It lets the recipe leave
out talk-llama, which fetches llama.cpp at configure time.

 ...ption-to-disable-building-talk-llama.patch | 41 +++++++++++++++++++
 .../whisper-cpp/whisper-cpp_1.9.6.bb          | 11 ++++-
 2 files changed, 50 insertions(+), 2 deletions(-)
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/0001-cmake-add-option-to-disable-building-talk-llama.patch

diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/0001-cmake-add-option-to-disable-building-talk-llama.patch b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/0001-cmake-add-option-to-disable-building-talk-llama.patch
new file mode 100644
index 0000000000..15bb85c775
--- /dev/null
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/0001-cmake-add-option-to-disable-building-talk-llama.patch
@@ -0,0 +1,41 @@
+From a221c908398b2c2e88ddaeb3d5c229fd0add7fb8 Mon Sep 17 00:00:00 2001
+From: Babanpreet Singh <bbnpreetsingh@gmail.com>
+Date: Fri, 11 Dec 2026 13:54:07 -0700
+Subject: [PATCH] cmake : add option to disable building talk-llama
+
+Adding an option to allow users to chose talk-llama when building with SDL2 enabled. This is also useful to complete the port of whisper.cpp with SDL2 in openembedded meta-oe layer.
+
+Upstream-Status: Submitted [https://github.com/ggml-org/whisper.cpp/pull/4252]
+Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
+---
+ CMakeLists.txt          | 1 +
+ examples/CMakeLists.txt | 4 +++-
+ 2 files changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 491266db..603c8ff0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -88,6 +88,7 @@ option(WHISPER_ALL_WARNINGS_3RD_PARTY "whisper: enable all compiler warnings in
+ option(WHISPER_FATAL_WARNINGS   "whisper: enable -Werror flag"                    OFF)
+ option(WHISPER_USE_SYSTEM_GGML  "whisper: use system-installed GGML library"      OFF)
+ option(WHISPER_USE_SYSTEM_LLAMA "whisper: use system-installed llama.cpp library" OFF)
++option(WHISPER_BUILD_TALK_LLAMA "whisper: build the talk-llama example"           ON)
+ 
+ if (WHISPER_USE_SYSTEM_LLAMA AND NOT WHISPER_USE_SYSTEM_GGML)
+     message(STATUS "WHISPER_USE_SYSTEM_LLAMA=ON: setting WHISPER_USE_SYSTEM_GGML=ON")
+diff --git a/examples/CMakeLists.txt b/examples/CMakeLists.txt
+index 7aedb9df..039cc483 100644
+--- a/examples/CMakeLists.txt
++++ b/examples/CMakeLists.txt
+@@ -112,7 +112,9 @@ else()
+     if (WHISPER_SDL2)
+         add_subdirectory(stream)
+         add_subdirectory(command)
+-        add_subdirectory(talk-llama)
++        if (WHISPER_BUILD_TALK_LLAMA)
++            add_subdirectory(talk-llama)
++        endif()
+         add_subdirectory(lsp)
+         if (GGML_SYCL)
+             add_subdirectory(sycl)
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
index 6b2767c3a3..40a1be99e2 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -9,7 +9,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=223b26b3c1143120c87e2b13111d3e99"
 DEPENDS = "ggml"
 
 SRCREV = "96ec4d9823e9d0211944172da35f9f29134af990"
-SRC_URI = "git://github.com/ggml-org/whisper.cpp.git;protocol=https;branch=master;tag=v${PV}"
+SRC_URI = "git://github.com/ggml-org/whisper.cpp.git;protocol=https;branch=master;tag=v${PV} \
+           file://0001-cmake-add-option-to-disable-building-talk-llama.patch \
+           "
 
 inherit cmake
 
@@ -20,16 +22,21 @@ EXTRA_OECMAKE = " \
     -DWHISPER_BUILD_TESTS=OFF \
 "
 
-PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-parakeet"
+PACKAGECONFIG[sdl2] = "-DWHISPER_SDL2=ON -DWHISPER_BUILD_TALK_LLAMA=OFF,-DWHISPER_SDL2=OFF,virtual/libsdl2"
+
+PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-parakeet ${PN}-stream"
 
 RRECOMMENDS:${PN}-cli = "whisper-models"
+RRECOMMENDS:${PN}-stream = "whisper-models"
 
 FILES:${PN}-cli = "${bindir}/whisper-cli ${bindir}/whisper-vad-speech-segments"
 FILES:${PN}-server = "${bindir}/whisper-server"
 FILES:${PN}-tools = "${bindir}/whisper-bench ${bindir}/whisper-quantize"
 FILES:${PN}-parakeet = "${bindir}/parakeet-* ${libdir}/libparakeet${SOLIBS}"
+FILES:${PN}-stream = "${bindir}/whisper-stream ${bindir}/whisper-command ${bindir}/whisper-lsp"
 
 DEBIAN_NOAUTONAME:${PN}-cli = "1"
 DEBIAN_NOAUTONAME:${PN}-server = "1"
 DEBIAN_NOAUTONAME:${PN}-tools = "1"
 DEBIAN_NOAUTONAME:${PN}-parakeet = "1"
+DEBIAN_NOAUTONAME:${PN}-stream = "1"
-- 
2.43.0

