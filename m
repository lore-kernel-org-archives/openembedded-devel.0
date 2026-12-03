Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9394.1796284343010371598
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BnOps48n;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so8946511a12.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284342; x=1796889142; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1aoZ+3F7J3bYD5h5MW4qE7QE5hgNreNnH2P9GwCVZXU=;
        b=BnOps48nunRyCWQkszWbUfnxQl5TPw57wpBj7WwZQvaWj+T8doRUPJEk3FgAt3l6Qk
         DsmMLOyrMwErZI7t51SVp1hwRc/mJpVLHiv7OUL6iAZ2cudanCsFONFchla4eHTl8uof
         Op6xgVFbIrI1DvqF6LOwtmhUA1elzrAo1YTdPR+XCATZAbVKnoRYiIEdYYh6uXFxmmhw
         y5SDU4G4L6adQkhEFleySpxh0lWgxmjBMiVK9wHRwagWXMwNSG32PoR2sUDimmi9qxDR
         O4fOAlJJnUGkAhPaOFcwmwMDLjJvjLxN1dosnmmWIaXK+guYs1enBHHxVNKOWVsnfnP4
         o0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284342; x=1796889142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1aoZ+3F7J3bYD5h5MW4qE7QE5hgNreNnH2P9GwCVZXU=;
        b=ifkn4QBTkdmefKt12Yen5EqdO5e1CpLCSUF9ul/moHEQ+OJxxXIWdTnXrjrbyK1E23
         cgF/STpUsaP4jdCtLttXSpdYn+aBY42SsyNbuqqTJ7vnuIv3Z2yb8sjm3JcjhEc3vSIM
         0C4RpHkhfrAlZbKpOpW95k101JRqto+l7S0XUqKEXnEZiVI/CEw8dkTLJG4jQnexTqPX
         3khNolhSOotxAcmed/d7uccJboSPA8NVVcDYkQSkO/u5aMqJ5Ii5rrWfAYxYQQ82XPGS
         q9dHQrYH2KGR4yXvdiSmK4669GP1bP6U81XukeaUp0TIeGXxIv++eN31KvB/XS19d5Kr
         MIjw==
X-Gm-Message-State: APuU4Z/6nBURbcHKWpt0k1rmPS0cRXVrL+YHAcxxhkzeFmJHWJiuthDx
	35PZNipQw+QFXe6ZC51ci/NtbE/MP8QTa9irxQFQSuWdng57IeWYrM/CXNxCOFzV
X-Gm-Gg: AZFdTZfS0oT6vknw24+xl5hRk/r75Rt/2tZaaQdWL2TDI7ujnrrLDqFJiVPTSEjcNC9
	hfqWMCoSxC2c9sTXXBD72v68mMUWJaCR1ZIuiVK+Q8pHwjoXRRisudYVIJUgzQs/lfGskzI8bqP
	VqSO6w8wM5/JxUwJhbWWvCzpxQ9JWMqCD3EpMySi3DvGk/fJ7GW48Gk3UXT8UhMM9NRYkjz+xxs
	Je2UFFQNZxxpyCvJpUVGLWuAkM2r1Fu/iBXaU4dSHZPg/BBarqiW6PtPwRFfth65IrdtTe3jU8W
	IUDaMDXJ8hGxk++twCHJE/ajm7YmnU2liiWS75nn4DRKe25FWI10Uuc+vsVmmfvVgZasjmNyIyf
	Dtn69bMp3vrviQ56SKt4J4nQIT1wpcwtVKGvsEZ8INGzZ+ifVyxbYgBWkP2839haTYbR//UFG03
	UwSzBXGATS/dr53wjyV6dZjss+DriVW7vGX9ruY7IbS5F41Lc+ScqgXMuzMYVKn0nLf/BMyWby6
	Y6HjzXeHMhpPY3e1+UTyV5OZGjniEPjZ5kDXBENSc+y/hWeKaD7DAloYTQJM/V1GFEDtAqRKg91
	WYmUnoYLKOhGlHX2lVTsBQaMvv6K9r5Athp/wEV81259RWGeqCJXVKxNO+UxWLJUVJOgPJ7iDGe
	o4E6blK0iiF6s5m9AXEl8ocVbw4n63eB/KWcK5pwuBgCBnyTImm1azN9souA/j1KYVzBLQvKtdU
	kwlrpOzuU0X1lPGlXeRBYs3COfQXzXleu8MKp3wEQExdjk07wxw8j2t9Su0O5KW6k63E0ww/RXf
	bMFKZkvxsnFb48X3KM/d9kwQyz++erT5znnnF4xJRBMZZaljGWcN8WOnj19n62VBShPdVGSJBSX
	MpR5
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b41c8d47a1mr43158108a91.15.1796284342294;
        Wed, 02 Dec 2026 23:52:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/5] ot-br-posix: Upgrade 2026.11.0 -> 2026.12.0
Date: Wed,  2 Dec 2026 23:52:15 -0800
Message-ID: <20261203075218.3404567-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
References: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133880
Content-Type: text/plain; charset="utf-8"

ot-br-posix changes:
- REST: support unicast IPv6 destinations in action tasks.
- Host: use MGMT_ACTIVE_SET for non-disruptive migration and accept
  active datasets; re-apply vendor info and MeshCoP service identity
  after an RCP reset; keep only the latest join pending behind a
  graceful detach.
- SRP/advertising proxy: abort outstanding SRP updates on stop.
- netif: lower default prefix route metric on Linux.
- Telemetry: report child CSL period and sync state.
- CMake: protobuf is now looked up in CONFIG mode first; protoc is
  taken from PATH when cross compiling.
- macOS support (launchd services, pf backend, utun) improvements.

Bundled OpenThread is updated to d1f8c0a6b, with among others: Thread
Direct wake listener, ot-extcap Wireshark sniffer tool, multicast IPv6
fragmentation/reassembly, DTLS record reassembly, TCP use-after-free
and end-of-stream fixes, stricter MLE/TMF RLOC16 validation, SRP
server name validation and ICMPv6/TMF filtering before MPL buffering.

Bundled Mbed TLS is updated from 3.6.5 to 3.6.8 (and mbedtls-framework
to the revision it pins), which fixes CVE-2026-25832, CVE-2026-25833,
CVE-2026-25834, CVE-2026-25835, CVE-2026-35336, CVE-2026-49300,
CVE-2026-50579, CVE-2026-50581, CVE-2026-50582, CVE-2026-50583,
CVE-2026-50584, CVE-2026-50585, CVE-2026-50586, CVE-2026-50587,
CVE-2026-50588, CVE-2026-50640, CVE-2026-50713, CVE-2026-54435,
CVE-2026-54441, CVE-2026-73096, CVE-2026-90469, CVE-2026-90470,
CVE-2026-90475, CVE-2026-93776, CVE-2026-93777, CVE-2026-93831,
CVE-2026-93833, CVE-2026-93835, CVE-2026-93842, CVE-2026-93843,
CVE-2026-93844, CVE-2026-93845, CVE-2026-115488, CVE-2026-115489,
CVE-2026-115490, CVE-2026-115491, CVE-2026-115493, CVE-2026-116375 and
CVE-2026-116462.

Refresh default-cxx-std.patch (fuzz after CMakeLists.txt changes) and
0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch (context
now also mentions __APPLE__).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...backtrace-Reference-sCrashCallback-on-non-gli.patch |  8 ++++----
 .../openthread/ot-br-posix/default-cxx-std.patch       |  8 ++++----
 ...-br-posix_2026.11.0.bb => ot-br-posix_2026.12.0.bb} | 10 +++++-----
 3 files changed, 13 insertions(+), 13 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_2026.11.0.bb => ot-br-posix_2026.12.0.bb} (94%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch b/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
index 88c3b67314..256cbec735 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
@@ -21,14 +21,14 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/src/posix/platform/backtrace.cpp b/src/posix/platform/backtrace.cpp
-index 1111111..2222222 100644
+index 219412d..d4348da 100644
 --- a/src/posix/platform/backtrace.cpp
 +++ b/src/posix/platform/backtrace.cpp
-@@ -185,6 +185,6 @@ void platformBacktraceInit(void)
+@@ -187,6 +187,6 @@ void platformBacktraceInit(void)
      }
  }
- #else  // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__)
+ #else  // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__) || defined(__APPLE__)
 -void platformBacktraceInit(void) {}
 +void platformBacktraceInit(void) { OT_UNUSED_VARIABLE(sCrashCallback); }
- #endif // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__)
+ #endif // OPENTHREAD_POSIX_CONFIG_ANDROID_ENABLE || defined(__GLIBC__) || defined(__APPLE__)
  #endif // OPENTHREAD_POSIX_CONFIG_BACKTRACE_ENABLE
diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch b/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
index 4118887cb9..923d716187 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix/default-cxx-std.patch
@@ -5,9 +5,9 @@ Upstream-Status: Pending
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -46,16 +46,6 @@ set_property(CACHE OTBR_MDNS PROPERTY ST
- 
- include("${PROJECT_SOURCE_DIR}/etc/cmake/options.cmake")
+@@ -67,16 +67,6 @@ else()
+     set(OTBR_SERVICE_TREL_URL "")
+ endif()
  
 -if(NOT CMAKE_C_STANDARD)
 -    set(CMAKE_C_STANDARD 99)
@@ -22,7 +22,7 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  set(CMAKE_CXX_EXTENSIONS OFF)
  set(CMAKE_EXE_LINKER_FLAGS "-rdynamic ${CMAKE_EXE_LINKER_FLAGS}")
  
-@@ -63,6 +53,10 @@ if (CMAKE_CXX_COMPILER_ID MATCHES "GNU")
+@@ -84,6 +74,10 @@ if (CMAKE_CXX_COMPILER_ID MATCHES "GNU")
  	add_compile_options(-Wno-error=nonnull-compare)
  endif()
  
diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.11.0.bb b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb
similarity index 94%
rename from meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.11.0.bb
rename to meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb
index cdf0a124e1..c08c730db9 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.11.0.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.12.0.bb
@@ -25,11 +25,11 @@ SRC_URI = "git://github.com/openthread/ot-br-posix.git;protocol=https;branch=mai
            "
 
 # Submodules (recursively) listed in .gitmodules, at the revisions v${PV} pins
-SRCREV_otbr = "76fb21d666a41050b43f8eaabc30e71d9d75d9fd"
-SRCREV_openthread = "ecd308b4a00f76d643b352f8f5c4ffc287bb33a2"
-# v3.6.5
-SRCREV_mbedtls = "e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df"
-SRCREV_mbedtlsfw = "457996474728cb8e968ed21953b72f74d2f536b2"
+SRCREV_otbr = "5b0d73192274a325a311e2569c5324d244beabaf"
+SRCREV_openthread = "d1f8c0a6badbfbd3ed60b5ed62e82826c6ba1a84"
+# v3.6.8
+SRCREV_mbedtls = "82e69999f91126589a28b70dd75b69fbcabe2711"
+SRCREV_mbedtlsfw = "ced31491c5ec907a6be533512f19dc1779230ac1"
 SRCREV_cjson = "cf97c6f066d81fdbba4ef722cfd327bbbba2365c"
 # v0.19.0
 SRCREV_httplib = "03cf43ebaa55f27a2778bed870ea3549f7e84e2c"
