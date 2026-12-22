Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4724.1797971908363861447
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 12:38:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=BEOi2Zxn;
 spf=pass (domain: konsulko.com, ip: 209.85.128.51, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so9173815e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 12:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797971907; x=1798576707; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CaJntc9wC4h9/pPxCPzE6PHME9HjKvCcFX8sUwMqROY=;
        b=BEOi2ZxnixQ+XtkQQQHSWRTbbTfhFIg0DoufibW4PojTHOt6H5yoSuwpDiVCe0L4sh
         fbJu+xg2uGqeniel9QKf+CVhs1+Syt7M/486RPU8Hi26Gp0JJeFUAwWLiFPPXcwdRQZ5
         ghKuBXcr53ooCRREa3DTh0ToXbfawbbTavZYQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971907; x=1798576707;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CaJntc9wC4h9/pPxCPzE6PHME9HjKvCcFX8sUwMqROY=;
        b=slS/mbDHEevaIDXGiREqOkM8KWzpowovZdGkLDCKDXvAJLo959nBwxvZg0dmQr6Uy8
         6DZHkyY9EuiRI2SP6b7T2iIyZyt7wx9BYAFtoml0A1rUNICUZTKD4jPJZLgudgsLQyYe
         dgkt7IqithxyxYHNQnm4aZfpIw64nd0T68fGPkAI6Otr4ppmNnBhNBRk4/4a4IDIP7dv
         h6ENWYsdwG7EISpKTA8iz3H5/Ksxv1ND8JlkctJa7jH5lT6rTG+ZIy2AW/nyrQfMBkbv
         MVYLZaB4hb2dZXTFfvfkAArdJ1t//mxTCBHjsUm873rudGDszWNn0Dl++7+Pd9WuKMga
         JQxw==
X-Gm-Message-State: AB4q+uHwW72bPeajC6s+QdH66G9b7uvlbX+jfb/J4oqMdU4+Z3RMI6fH
	q0j72nl6e9meXOL6COdQRRHwUP6nw9+AG4NDDCavq7d9WGlM/JXFpuw/gGMriUZyBs2KHfwFlSa
	+VekRqPs=
X-Gm-Gg: AZFdTZeaNp5zsELCV0DwWml+FHo06k6RxltqzF88RUeEQvT+2B4mQrcP+Qlzgn9iXp9
	PdjEK4SvhdLibkq/RtWRjQ75aUrFALlnXEyBTptuXta9udLYRPUz3BECs/tgNqVXVgZ5ZS0i5A6
	Tm6sQIDgbthoJNFWuO6Gs0KUYw0OJ2QdEF2gLxN7DYl/0Sa7Vsj2J+dZiIFx7sRRNMWIUyG6qts
	8trGVbqiol3I/1a0zOoApQ51qdugZu/EwqHJup3Fm1B8b+ErLk+ekSw6bfNgTdsxuhxTcLXFjY6
	i6X12XFEoJ2cK6QRrkBZ7+qrUXOG3tWa19TXZljHY1rXwUZLqT3uMsfhzZdNK8pn4Hb8F05l8Tm
	EoD0AuMXdG5Ik+sM4YW2gfKk7aK+1/6CbW14X9BocdW8xjH6yNOofDr4cfHmbvJD7WfiHAZIFKG
	AzPj0fDeEJlr0XdOCFIvMtqTIZOtUoAGOd6dZU8OiQeHjrFp7Kz3zESptkVhrY2k1sTMiKSfzZc
	pjZ11wW3Tgt3usa2X/0hpqHe6sxYlS/vPPIE5IS/Be37acDum6WS0HOI9URUn5pcjGZX6GvnQ/y
	aub0HukiwOW2JulBohUsC7916mU3G0uLHFWLTWeDYX5nx53WA6gigdWhPLMH7b/b167Fk8Cnc/s
	LYYwuyR766oqf2kfNp43gCXYgmZDwr/Y5ak08CRpF0tw1EpGuV5nspkCaXWfiqBh6ri54zilgQR
	TOfQlGYYSjPwaj1z5J/F9z
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr60389845e9.10.1797971906915;
        Tue, 22 Dec 2026 12:38:26 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm309528915e9.5.2026.12.22.12.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:38:26 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH 3/3] wireshark: Upgrade 4.6.10 -> 5.0.1
Date: Tue, 22 Dec 2026 22:38:22 +0200
Message-ID: <20261222203822.1885633-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222203822.1885633-1-leon.anavi@konsulko.com>
References: <20261222203822.1885633-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:38:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134883
Content-Type: text/plain; charset="utf-8"

Upgrade to release 5.0.1:

This release fixes quite a few vulnerabilities. This is due to an
internal review and a recent trend in AI-assisted vulnerability
reports from outside researchers. See issue 21795 for details.

- wnpa-sec-2026-150 XMPP protocol dissector memory leak. Issue
  21793. CVE-2026-152845.
- wnpa-sec-2026-151 TCPCL protocol dissector crash. Issue 21782.
  CVE-2026-152844.
- wnpa-sec-2026-152 Multiple protocol dissector crashes. Issue
  21843. CVE-2026-152843.
- wnpa-sec-2026-153 Multiple protocol dissector hangs and memory
  leaks. Issue 21847. CVE-2026-152842.
- wnpa-sec-2026-154 TTL file parser memory exhaustion. Merge
  request 28544 CVE-2026-152841.
- wnpa-sec-2026-155 Multiple protocol dissector crashes. Issue
  21848. CVE-2026-152840.
- wnpa-sec-2026-156 Multiple protocol dissector crashes. Issue
  21849. CVE-2026-152839.
- wnpa-sec-2026-157 Multiple protocol dissector crashes and
  infinite loops. Issue 21850. CVE-2026-152838.
- wnpa-sec-2026-158 Multiple protocol dissector memory leaks and
  exhaustion. Issue 21851. CVE-2026-152836.
- wnpa-sec-2026-159 Multiple protocol dissector crashes. Issue
  21853. CVE-2026-152837.
- wnpa-sec-2026-160 Multiple protocol dissector crashes. Issue
  21854. CVE-2026-152830.
- wnpa-sec-2026-161 ESP protocol dissector crash. Issue 21855.
  CVE-2026-152834.
- wnpa-sec-2026-162 Multiple protocol dissector infinite loops.
  Issue 21857. CVE-2026-152835.
- wnpa-sec-2026-163 SPDY and IMF protocol dissector crashes. Issue
  21858. CVE-2026-152833.
- wnpa-sec-2026-164 SMPP protocol dissector infinite loop. Issue
  21809. CVE-2026-152832.
- wnpa-sec-2026-165 The Export Objects dialog "Preview" feature
  could execute code. Issue 21815. CVE-2026-152831.
- wnpa-sec-2026-166 The Capture File Properties dialog could leak
  NTLM credentials on Windows. Issue 21820. CVE-2026-153957.

The following bugs have been fixed:

- Memory leak in NCP dissector. Issue 21526.
- Fuzz job crash: fuzz-2026-10-08-17023033144.pcap. Issue 21622.
- Wireshark 5.0.0 SIP REGISTER Info interpretation. Issue 21814.
- Wireshark 5.0.0 on macOS: sshdump runs at 97% on one CPU core and
  produces no capture data. Issue 21817.
- SMB2: Regression in 5.0.0 — unmatched SMB2 responses produce
  bogus Unix-epoch-scale SRT timings. Issue 21825.
- GTPv1: Incorrect decoding qos bit rate extended2. Issue 21842.
- Welcome page: Open/recent regression in 5.0.0. Issue 21862.
- Not working "Clear the filter" in Capture options in Wireshark
  5.0. Issue 21863.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...make-do-not-use-lemon-data-from-the-host.patch |  6 +++---
 ...-don-t-look-for-iconv.h-for-native-build.patch |  4 ++--
 ...01-wireshark-src-improve-reproducibility.patch | 15 +++++++--------
 .../files/0002-flex-Remove-line-directives.patch  |  7 +++----
 .../files/0004-lemon-Remove-line-directives.patch |  5 ++---
 .../{wireshark_4.6.10.bb => wireshark_5.0.1.bb}   |  2 +-
 6 files changed, 18 insertions(+), 21 deletions(-)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.10.bb => wireshark_5.0.1.bb} (98%)

diff --git a/meta-networking/recipes-support/wireshark/files/0001-UseLemon.cmake-do-not-use-lemon-data-from-the-host.patch b/meta-networking/recipes-support/wireshark/files/0001-UseLemon.cmake-do-not-use-lemon-data-from-the-host.patch
index 1903f38f5d..5a3008cd0d 100644
--- a/meta-networking/recipes-support/wireshark/files/0001-UseLemon.cmake-do-not-use-lemon-data-from-the-host.patch
+++ b/meta-networking/recipes-support/wireshark/files/0001-UseLemon.cmake-do-not-use-lemon-data-from-the-host.patch
@@ -1,4 +1,4 @@
-From 802d3cafa888b36aa72007d48232a010dbb0231d Mon Sep 17 00:00:00 2001
+From 0f2f20cb6278fe186d0c1931f9eaa537c3c63463 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Wed, 27 Dec 2023 16:57:28 +0100
 Subject: [PATCH] UseLemon.cmake: do not use lemon data from the host
@@ -13,10 +13,10 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 insertions(+), 1 deletion(-)
 
 diff --git a/cmake/modules/UseLemon.cmake b/cmake/modules/UseLemon.cmake
-index fa4034e..83a7ca3 100644
+index 6c87e9a..58f89e0 100644
 --- a/cmake/modules/UseLemon.cmake
 +++ b/cmake/modules/UseLemon.cmake
-@@ -13,11 +13,12 @@ if(LEMON_EXECUTABLE)
+@@ -18,11 +18,12 @@ if(LEMON_EXECUTABLE)
  				${_out}.out
  			COMMAND ${LEMON_EXECUTABLE}
  				-l
diff --git a/meta-networking/recipes-support/wireshark/files/0001-don-t-look-for-iconv.h-for-native-build.patch b/meta-networking/recipes-support/wireshark/files/0001-don-t-look-for-iconv.h-for-native-build.patch
index 5cc16459ce..5f0a505ffe 100644
--- a/meta-networking/recipes-support/wireshark/files/0001-don-t-look-for-iconv.h-for-native-build.patch
+++ b/meta-networking/recipes-support/wireshark/files/0001-don-t-look-for-iconv.h-for-native-build.patch
@@ -1,4 +1,4 @@
-From 9a9d99fb57caa38c4bc045f544429ec919ec6158 Mon Sep 17 00:00:00 2001
+From fbdf3970b52bf330b2b20cc81f7cb5b5800a22b8 Mon Sep 17 00:00:00 2001
 From: Gyorgy Sarvari <skandigraun@gmail.com>
 Date: Mon, 26 Jan 2026 21:26:49 +0100
 Subject: [PATCH] don't look for iconv.h for native build
@@ -20,7 +20,7 @@ Signed-off-by: Gyorgy Sarvari <skandigraun@gmail.com>
  1 file changed, 1 insertion(+), 6 deletions(-)
 
 diff --git a/cmake/modules/FindLibXml2.cmake b/cmake/modules/FindLibXml2.cmake
-index d36b390..f3e4762 100644
+index 1c49db7..5517be5 100644
 --- a/cmake/modules/FindLibXml2.cmake
 +++ b/cmake/modules/FindLibXml2.cmake
 @@ -66,11 +66,6 @@ find_path(LIBXML2_INCLUDE_DIR NAMES libxml/xpath.h
diff --git a/meta-networking/recipes-support/wireshark/files/0001-wireshark-src-improve-reproducibility.patch b/meta-networking/recipes-support/wireshark/files/0001-wireshark-src-improve-reproducibility.patch
index 202de62606..c50093a8ac 100644
--- a/meta-networking/recipes-support/wireshark/files/0001-wireshark-src-improve-reproducibility.patch
+++ b/meta-networking/recipes-support/wireshark/files/0001-wireshark-src-improve-reproducibility.patch
@@ -1,4 +1,4 @@
-From d9c4cdad0c48becab491ea4e80e5cd81f7d1dc97 Mon Sep 17 00:00:00 2001
+From ee30f71555b4bd9d4ad066a01cd8871a30dc974f Mon Sep 17 00:00:00 2001
 From: Oleksiy Obitotskyy <oobitots@cisco.com>
 Date: Thu, 26 Nov 2020 05:38:31 -0800
 Subject: [PATCH] wireshark-src: improve reproducibility
@@ -8,16 +8,15 @@ comments.
 
 Upstream-Status: Pending
 Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
-
 ---
- tools/ncp2222.py | 2 +-
+ tools/dissector_generators/generate-ncp2222.py | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)
 
-diff --git a/tools/ncp2222.py b/tools/ncp2222.py
-index f14d0c5..05073b9 100755
---- a/tools/ncp2222.py
-+++ b/tools/ncp2222.py
-@@ -5891,7 +5891,7 @@ def produce_code():
+diff --git a/tools/dissector_generators/generate-ncp2222.py b/tools/dissector_generators/generate-ncp2222.py
+index ebb34ef..e06d506 100755
+--- a/tools/dissector_generators/generate-ncp2222.py
++++ b/tools/dissector_generators/generate-ncp2222.py
+@@ -5877,7 +5877,7 @@ def produce_code():
  
      print("/*")
      print(" * Do not modify this file. Changes will be overwritten.")
diff --git a/meta-networking/recipes-support/wireshark/files/0002-flex-Remove-line-directives.patch b/meta-networking/recipes-support/wireshark/files/0002-flex-Remove-line-directives.patch
index c6f5909cc9..3c30e62bc9 100644
--- a/meta-networking/recipes-support/wireshark/files/0002-flex-Remove-line-directives.patch
+++ b/meta-networking/recipes-support/wireshark/files/0002-flex-Remove-line-directives.patch
@@ -1,4 +1,4 @@
-From e4e88c2f55286cf24af230b265d0e059363baa6c Mon Sep 17 00:00:00 2001
+From 412c6a41e5f9b7f20adbbb8cec9389e682f41fc8 Mon Sep 17 00:00:00 2001
 From: Oleksiy Obitotskyy <oobitots@cisco.com>
 Date: Thu, 26 Nov 2020 12:00:43 -0800
 Subject: [PATCH] flex: Remove #line directives
@@ -8,16 +8,15 @@ generate #line directives with absolute file patch.
 
 Upstream-Status: Pending
 Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
-
 ---
  cmake/modules/FindLEX.cmake | 18 +++++++++++++-----
  1 file changed, 13 insertions(+), 5 deletions(-)
 
 diff --git a/cmake/modules/FindLEX.cmake b/cmake/modules/FindLEX.cmake
-index 20caa09..174f452 100644
+index 7d74f94..630953c 100644
 --- a/cmake/modules/FindLEX.cmake
 +++ b/cmake/modules/FindLEX.cmake
-@@ -32,11 +32,19 @@ MACRO(ADD_LEX_FILES _source _generated)
+@@ -33,11 +33,19 @@ MACRO(ADD_LEX_FILES _source _generated)
        SET(_outc ${CMAKE_CURRENT_BINARY_DIR}/${_basename}.c)
        SET(_outh ${CMAKE_CURRENT_BINARY_DIR}/${_basename}_lex.h)
  
diff --git a/meta-networking/recipes-support/wireshark/files/0004-lemon-Remove-line-directives.patch b/meta-networking/recipes-support/wireshark/files/0004-lemon-Remove-line-directives.patch
index 5b4d5aaa82..0e7cffe561 100644
--- a/meta-networking/recipes-support/wireshark/files/0004-lemon-Remove-line-directives.patch
+++ b/meta-networking/recipes-support/wireshark/files/0004-lemon-Remove-line-directives.patch
@@ -1,4 +1,4 @@
-From 94b951c0cccf67b66749cc87c473e63fa5207e83 Mon Sep 17 00:00:00 2001
+From 926db94aea033111026b0344cfd2ba7342bb969e Mon Sep 17 00:00:00 2001
 From: Oleksiy Obitotskyy <oobitots@cisco.com>
 Date: Wed, 27 Jan 2021 06:47:13 -0800
 Subject: [PATCH] lemon: Remove #line directives
@@ -8,13 +8,12 @@ directives with extra option '-l'.
 
 Upstream-Status: Pending
 Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
-
 ---
  cmake/modules/UseLemon.cmake | 2 ++
  1 file changed, 2 insertions(+)
 
 diff --git a/cmake/modules/UseLemon.cmake b/cmake/modules/UseLemon.cmake
-index e419de1..fa4034e 100644
+index 5467b6e..6c87e9a 100644
 --- a/cmake/modules/UseLemon.cmake
 +++ b/cmake/modules/UseLemon.cmake
 @@ -17,6 +17,7 @@ if(LEMON_EXECUTABLE)
diff --git a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb b/meta-networking/recipes-support/wireshark/wireshark_5.0.1.bb
similarity index 98%
rename from meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
rename to meta-networking/recipes-support/wireshark/wireshark_5.0.1.bb
index 5dd610a45d..31da9ed66b 100644
--- a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
+++ b/meta-networking/recipes-support/wireshark/wireshark_5.0.1.bb
@@ -31,7 +31,7 @@ SRC_URI:append:class-native = " file://0001-don-t-look-for-iconv.h-for-native-bu
 
 UPSTREAM_CHECK_URI = "https://1.as.dl.wireshark.org/src/all-versions"
 
-SRC_URI[sha256sum] = "268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd"
+SRC_URI[sha256sum] = "5be0b0432a0d9db9a178d71ac3f58b7fc6b53471bfcbdd18be93d4caf79aa251"
 
 PE = "1"
 
-- 
2.47.3

