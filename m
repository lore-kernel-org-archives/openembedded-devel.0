Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9288.1796284344009668187
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n8Cj14pg;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7949567a91.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284343; x=1796889143; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRpAiUXm5EYDGGab6Q3zdhA5uarD+7YdzOuXwoCCJWA=;
        b=n8Cj14pgmnOc6GYb4pMXeIkyWFW5Ae1yXofDamWCdl+hHdNzeDY1s52JAV0VNWnhNp
         01NT2PmuPR3po5529trvE1Ma+m1yKecbjgmEkG8y+kVRsuZifZx6PKHSJUTAiuYx7CtC
         IKcOsZCbBJATvTKuBJhakEEXKA5mfDOFktdEyX7cdZ5Bqn7rlEusCH5vHXO7OBukMiiq
         9hojdnu4NmN+6HPGNp6ZHkasalZzT3HCZz4mmELPrPJ6JNZmB6v4RfXWfhgNRx3kcJpw
         /kynyuHENRc+i0z0GWTqdygILdPkYDbfY0vEY34W0z7sT2sIdGaegxrz+h8FEVHHiqlA
         lAEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284343; x=1796889143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRpAiUXm5EYDGGab6Q3zdhA5uarD+7YdzOuXwoCCJWA=;
        b=KyvK6ewKXCYTatzYfuYlbzEB4wKUmAD38xratBEBbKBKTC0w6nLUFA4B4OLmm/Wflv
         S0A5cxnCOKtHpHQtQsz2c8iF8JgyO+5axW1qXA6LJUE3ZwuQrNFPCba0BJJrpHHCa3/D
         O8FHZg0vBJ5Ldr3DJGzpcrGe5EBjJqAmFLxVYoUEPpo3MBmU1yBegyK7But8DdCJ4GcN
         eY6MsI1L6ygw/jM6IcaiLsBKbgrm1dFqtTVXyiKtfyYkNQ0H9B+xiZJwun1+lVMmEjme
         ejB+O19hybRdpEYNBZqQdT7Ceay8cUNRKPPYR/EKi9oSwgPgL6MqoL7DjlBAoIa0SM5F
         51IQ==
X-Gm-Message-State: APuU4Z8C8G5CWZf0qtYLarwy/iWhv00PJY74Q5PhdZ2cVgDEAx3NI1eH
	8+RoA3jaSBl2wNsqWDpuKxgaiwOCkjAwLsYZsOza3mrWk2XSwq4Rxmk3trH3hLsN
X-Gm-Gg: AZFdTZc1RUaRF06CtXoaRyQ8vFW4R/Fxlw6fuN6XnGTYNpnTWfjAhZH/fhTxepWqMxW
	SsWq4gZEnweCIA3TKyUZqgzRlWxdQ0R5b2BPxF46RnqV7v4SeseZyjybnYbFIypLapExtv1hlY9
	1ufBD0HgIe1Q6pVazWWl0+i204V7R4CjHqOQpO+kV1S7mLV8X3fobgiLviadS663pXTINgr4KF7
	yKCq2QFrudTqhKwU6aajyPdlNVO30qA8piyWfBAhCtFt84uPUJBMr1szY5Skn9l3JCMjMYyENfo
	1wn0kBvK3xCbMDmq8m+EZKKdJ/TblocXD/JWgUKYPDEa5TS0g49wqnzZNQuKetfWAWywCBvEOcd
	38S103RaJ2rxKGljP8Az9ndrtlBfBdIqaPpW9vi+KuadeV1cVimcRESuF/QSjIfvTuMuxPY1hEl
	GU1issweUU1nzFobwwQYLfvodjyFgK3mTkVPKt5SPuUzxQ6UWXa6OW4hpXkBJ3GG1JV8UH+UqrG
	5dupH1Z6Tcdu8c5gIftr2BZD06+u9EsqMHrEdh8CpB35EwnnNifc63TwALKvl2wNxoLst/xMWbJ
	1jBYpmO4I3Pg6DT8xTu0ehYcMMxmzUn+qpqfTFAPB2D3iUyKp+/lTHS2MmRh3TspFM2e1O8uj/U
	RAnrHhUJygz2PnLaNUlXNYwY2/DcA9bYoWLIlKm2POsXa9GthQtDmXwDupQbto/C2QQkP8PK4za
	dA2XpddpwSmkMiHTdwU1yF0xjlQp0mCpkkNdlFy5wgjIld0qaPw5DFxg4BKS7uA7Ft1cFFVoqsP
	yqjAK6rXdIDlgjfN3BkDCG32HOCwxqanyCfIX0KvoHDWMYHtG/ziruIuwG88M7UpmHFB/M6LzPD
	N47S
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b41c9e52bamr43214978a91.34.1796284343268;
        Wed, 02 Dec 2026 23:52:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 3/5] ot-daemon: Upgrade 2026.11.0 -> 2026.12.0
Date: Wed,  2 Dec 2026 23:52:16 -0800
Message-ID: <20261203075218.3404567-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
References: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133881
Content-Type: text/plain; charset="utf-8"

Notable OpenThread changes:
- Thread Direct: wake listener with RX frame security processing,
  Wake Command encoding/parsing and radio availability tracking.
- New ot-extcap Wireshark sniffer tool and shared PCAPNG encoder.
- IPv6: fragmentation and reassembly for multicast datagrams, max-MTU
  multicast with MPL headers; ICMPv6 type allowlist and untrusted-origin
  TMF filter applied before MPL buffering.
- DTLS records are reassembled before delivery to CoAP; crypto uses
  the mbedtls HKDF and ECP public key export APIs.
- TCP: fix use-after-free on deinit, send-buffer access after the
  send-done callback, and end-of-stream handling with missing segments;
  configurable keepalive timers.
- MLE: validate RLOC16 and Router ID values in MLE/TMF messages, avoid
  duplicate Child Update Requests, reattach as former router after
  router ID deallocation.
- SRP server: tighter PTR service and instance name validation; mDNS
  local host name validation and query/cache fixes.
- New APIs: otDatasetAddTlv()/otDatasetRemoveTlv(), battery level and
  supply voltage net-diag platform APIs; new
  OT_RCP_ENERGY_SCAN_WAIT_TIME_SECS option and a spinel energy scan
  timeout.
- POSIX: withdraw border routing prefixes on fatal exit, Thread
  interface MTU set to 1280 everywhere, SPI/UART bus speed fixes.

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

Refresh 0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch,
whose context now also mentions __APPLE__.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ix-backtrace-Reference-sCrashCallback-on-non-gli.patch | 8 ++++----
 .../{ot-daemon_2026.11.0.bb => ot-daemon_2026.12.0.bb}    | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_2026.11.0.bb => ot-daemon_2026.12.0.bb} (88%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-daemon/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch b/meta-networking/recipes-connectivity/openthread/ot-daemon/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
index 88c3b67314..256cbec735 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-daemon/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
+++ b/meta-networking/recipes-connectivity/openthread/ot-daemon/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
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
diff --git a/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11.0.bb b/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb
similarity index 88%
rename from meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11.0.bb
rename to meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb
index 7c8ead6474..ddb6c681d6 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.11.0.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb
@@ -15,10 +15,10 @@ SRC_URI = "git://github.com/openthread/openthread.git;protocol=https;branch=main
            "
 
 # Submodules (recursively) listed in .gitmodules, at the revisions v${PV} pins
-SRCREV_openthread = "c6872259f4194fb76c7d333bda209343e8c88e71"
-# v3.6.5
-SRCREV_mbedtls = "e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df"
-SRCREV_mbedtlsfw = "457996474728cb8e968ed21953b72f74d2f536b2"
+SRCREV_openthread = "bc967cb5ef3f9a5cc880d2327b1c7a222768bb99"
+# v3.6.8
+SRCREV_mbedtls = "82e69999f91126589a28b70dd75b69fbcabe2711"
+SRCREV_mbedtlsfw = "ced31491c5ec907a6be533512f19dc1779230ac1"
 SRCREV_FORMAT = "openthread"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
