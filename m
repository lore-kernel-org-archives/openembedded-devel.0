Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1926.1797386165424362937
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 17:56:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MKsGnxRc;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso940678a91.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 17:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386165; x=1797990965; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3p3lXRchgHb1sLJBwZvVCPjdBFsSLtjGKjqdV3K5CFE=;
        b=MKsGnxRclK4fbPFPx6rW9yGHLsjx00aJt/r/xgEBgluI2WEeMczsoCCG2NEjYZPj2p
         uD3I581EJRuhanwfzrnaGBnLnFfuTR0LPG7eJBl3sc/T2Ck4BxCmgNmAxSMz8SOzKGXI
         /duBuSszSW37yWGgGMJGpL1yyKSqdqPuaJgjBhf/q1LKHKtEiWdYQFklLd8NWaBdxxpR
         Rt4y/AUuS1rd3ASMSpHJru75j9LXHuZ/9tHnevFWCNle6cIwy64FlWZKQ0OgvJ4iqNW1
         ICvJemjtlCHye5B/CWQKaYM/tXvq0E8DcTwFBzvuy6y1BdcamnowW7xuY5Cxn1aEcg5D
         XbKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386165; x=1797990965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p3lXRchgHb1sLJBwZvVCPjdBFsSLtjGKjqdV3K5CFE=;
        b=vRDle8saGHxwQy38oQV0ZGqBYUTHO+cIZ+X+8lu/JXiZ9YGg3XgX20GLwx8LmN4P7V
         KuQFg/EMI+Xs4z8sXMrLIyLLyBiSayinHQj2ox7UrErVDS6YPxm6oedmPh7dcL5QkMt3
         iFa2fxIxjQq+FZ4vs242Ta4hxhJgI6bkoLpQ/j0qvwtEOGP6DCeIctm9KB2MZ/EIM+sQ
         33tLCL3G9b8y8zeJC5QYUi007MBl3Le7IwZFH0IN6NDrB8hTbvpCXGrNBFDdCaDKqMnK
         5qqndNJCcJKvQP18tsWbetkvKqs6pMHbvOIpgZy8SMN0BTMgDm8vXFjE1Vk8A5Tl0BFM
         nskA==
X-Gm-Message-State: AB4q+uEC9EVr1QcP+jmODFbDakTDC5L2WP45miVMvnVXBOig3LobgVIJ
	/9JJMmPeQbnB+gQd6cWqdbTGL4uFoEGmK7X4X8W2g/fUUhrvAG2GbtDpO27ZtP/eLqw=
X-Gm-Gg: AZFdTZdHEDqfP4R8te1WFEr4BAnvlOD3p56bsVmsbCMUd5fwdkYgOdPRtt+9w2PWj+B
	yg2WCf2gMMVvR9klSeTJNhgLhJrZiMW2/Z+Ou/HSv5LHB17XsdaBWItuj9Ey4USgQpg1Mmv0Jfo
	qf0zv/hn5kV17XtU7baDRfFErtXVZPSvYZCXoO57pIoHBYa27DAEI12cBTQ3SoD86f4o7YD7M6v
	DDUP9ToK33bFdTbb3cRMOYLIb34Ai0kNP9P++cA+COltDjVP6tHDgN3IIEHmeGzXKDla+p+rUI8
	qbiHnZLKpMkbQG3+Fa1QP/tWpQg8L4/Wsq5+57xK34DrfTedp4shWbJdWje0HdwAJrmftoJQf+b
	1BAC0igt/XVDFuGhzOeBCPmcT53CXOY/Mo+bRJldi4AROJuEuciI9sSLp2j3LShoBWC1IcZ+X0d
	/H9g3rbX0Nfov+NL5uH004B/YCgBdfF4+Mh/wDi/uNu8kKhBj5FE04qjU2riruGDdajIZm98NBY
	vOLM0jkQNq100KYjjYR4Erybvq9+njjcNohLC5ANqC8YP4rXySwdRAcgjf1SZlMzDAAEf6rzenF
	ubAQ9dwsqJPyER7DG2lTUq12H/ap1Tg2sdWUVDWLcP2jrFaLE8TdynVD9FVBOTnggjPHRsFNnyg
	OzDppq2m0
X-Received: by 2002:a17:90a:d153:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b94c945a9cmr334653a91.26.1797386164528;
        Tue, 15 Dec 2026 17:56:04 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm3371527b3a.15.2026.12.15.17.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:56:04 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] whisper-cpp: add ptest support
Date: Wed, 16 Dec 2026 01:56:03 +0000
Message-ID: <20261216015603.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 01:56:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134508
Content-Type: text/plain; charset="utf-8"

Run the upstream tests that work with the test models and jfk.wav in
the source tree. test-vad-full needs the full base.en model and
reports SKIP.

Under TCG a run took 137 to 162 s on qemux86-64 and 207 s on
qemuarm64, so add it to PTESTS_SLOW_META_OE.

Tested on qemux86-64 and qemuarm64 with ptest-runner: TOTAL: 1 FAIL: 0

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
This applies on master-next, which has the sdl2 and ffmpeg changes to
the same recipe.

 .../include/ptest-packagelists-meta-oe.inc    |  1 +
 .../whisper-cpp/whisper-cpp/run-ptest         | 34 +++++++++++++++++++
 .../whisper-cpp/whisper-cpp_1.9.6.bb          | 23 +++++++++++--
 3 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100755 meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/run-ptest

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 7191a96765..122e80a5e0 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -94,6 +94,7 @@ PTESTS_SLOW_META_OE = "\
     re2 \
     rocksdb \
     tbb \
+    whisper-cpp \
 "
 PTESTS_SLOW_META_OE:append:x86 = " kernel-selftest"
 PTESTS_SLOW_META_OE:append:x86-64 = " kernel-selftest"
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/run-ptest b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/run-ptest
new file mode 100755
index 0000000000..911a0b4383
--- /dev/null
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp/run-ptest
@@ -0,0 +1,34 @@
+#!/bin/sh
+
+cd "$(dirname "$0")"
+
+result() {
+    if [ "$2" -eq 0 ]; then
+        echo "PASS: $1"
+    else
+        echo "FAIL: $1"
+    fi
+}
+
+# expected to exit non-zero, but not to crash
+expect_error() {
+    [ "$1" -gt 0 ] && [ "$1" -lt 128 ]
+}
+
+for t in tests/test-*; do
+    ./$t
+    result ${t#tests/} $?
+done
+
+whisper-cli -m models/for-tests-ggml-tiny.bin -l fr -f samples/jfk.wav
+result test-whisper-cli-tiny $?
+
+whisper-cli -m models/for-tests-ggml-tiny.bin -f run-ptest
+expect_error $?
+result test-whisper-cli-bad-audio $?
+
+whisper-cli -m models/for-tests-ggml-tiny.bin -f samples/jfk.wav -otxt -of non-existent-dir/out
+expect_error $?
+result test-whisper-cli-bad-output $?
+
+echo "SKIP: test-vad-full"
diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
index f1945fa6c8..8086130ad1 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -11,20 +11,37 @@ DEPENDS = "ggml"
 SRCREV = "96ec4d9823e9d0211944172da35f9f29134af990"
 SRC_URI = "git://github.com/ggml-org/whisper.cpp.git;protocol=https;branch=master;tag=v${PV} \
            file://0001-cmake-add-option-to-disable-building-talk-llama.patch \
+           file://run-ptest \
            "
 
-inherit cmake
+inherit cmake ptest
 
 EXTRA_OECMAKE = " \
     -DBUILD_SHARED_LIBS=ON \
     -DWHISPER_USE_SYSTEM_GGML=ON \
     -DWHISPER_BUILD_IS_DEV=OFF \
-    -DWHISPER_BUILD_TESTS=OFF \
+    -DWHISPER_BUILD_TESTS=${@bb.utils.contains('PTEST_ENABLED', '1', 'ON', 'OFF', d)} \
 "
 
 PACKAGECONFIG[ffmpeg] = "-DWHISPER_COMMON_FFMPEG=ON,-DWHISPER_COMMON_FFMPEG=OFF,ffmpeg"
 PACKAGECONFIG[sdl2] = "-DWHISPER_SDL2=ON -DWHISPER_BUILD_TALK_LLAMA=OFF,-DWHISPER_SDL2=OFF,virtual/libsdl2"
 
+do_configure:prepend() {
+    sed -i 's|\${PROJECT_SOURCE_DIR}/|${PTEST_PATH}/|' ${S}/tests/CMakeLists.txt
+}
+
+do_install_ptest() {
+    install -d ${D}${PTEST_PATH}/tests ${D}${PTEST_PATH}/models ${D}${PTEST_PATH}/samples
+    for t in test-common-utf8 test-whisper-buffer-loader test-whisper-zero-samples \
+             test-whisper-lang-detect-abort test-vad test-parakeet; do
+        install -m 0755 ${B}/bin/$t ${D}${PTEST_PATH}/tests/
+    done
+    for m in ggml-tiny ggml-parakeet-tdt ggml-parakeet-tdt-bad-nfft0 silero-v6.2.0-ggml; do
+        install -m 0644 ${S}/models/for-tests-$m.bin ${D}${PTEST_PATH}/models/
+    done
+    install -m 0644 ${S}/samples/jfk.wav ${D}${PTEST_PATH}/samples/
+}
+
 PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-parakeet ${PN}-stream"
 
 RRECOMMENDS:${PN}-cli = "whisper-models"
@@ -41,3 +58,5 @@ DEBIAN_NOAUTONAME:${PN}-server = "1"
 DEBIAN_NOAUTONAME:${PN}-tools = "1"
 DEBIAN_NOAUTONAME:${PN}-parakeet = "1"
 DEBIAN_NOAUTONAME:${PN}-stream = "1"
+
+RDEPENDS:${PN}-ptest += "${PN}-cli"
-- 
2.43.0

