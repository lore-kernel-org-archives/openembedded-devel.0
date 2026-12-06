Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9253.1796571780221398843
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 07:43:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DZ5whbBG;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1914578f8f.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 07:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571778; x=1797176578; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtcHBDd7zPqsnbIRBzEueoJEX7wSk/s4f3tkUb536AE=;
        b=DZ5whbBGttoXfjwKyE79BdwBJLmNV1SmYK5RhkD6LUR9Zi8BkCgWk6EdEM5N78qYxj
         rtsE06keT+mpEH+F8PZJLb5F0Ag/zXjYKqVwZuzGNA6QcLAfInKXkZm5NrY3XltxOKJ+
         pRU2QTrfu0dpB0YaAltNai15sPhYImIjQoCcPTeK47sFcHW0xGfrc0ZUVdO0guXo06T7
         RHSAVqUJcBQbq0kewVKjyNyc34sHUyNZCxIjqHnEA7WGjUgtmHL/cS96hCJQnP0sNRFp
         23ktWqDTLBKFuuP0xbhdy2y/wtglK6WLij8FVPDFhpIYVoZkTKnK0VjBSIk9uDovt2tZ
         yU+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571778; x=1797176578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtcHBDd7zPqsnbIRBzEueoJEX7wSk/s4f3tkUb536AE=;
        b=GVeundEZtynaDe8RneO95yWHqk5x0QLEGqTPx9995gevQvA6O2rdUSXaIsqXXvEN0B
         vySdBm3befJ4HcE6UmgQYwCQ3WZYkRFpRYDcOGE4HB4TSD/Aj/QIvmFeebqPO5tVM987
         NzQFpUUMTzPUAmdhQUZpUmT4jkWmraduOhQq2FuQwiFK15Ddg6J1MJ6h4NzAkSBUOvKr
         v3qrpjngFvGtOHBn+mP22gqJc8T1AZ5fZM5yGCufXTNeRr0DM/sBDqMaGTMzgdTTsSBB
         +pRGvLnrDm5WZBFR+6ZLc4DtMnV7Y3o+ShCplbjiUU9U2+hmlFKHalPkwtHfyepI7Ver
         hvKw==
X-Gm-Message-State: AB4q+uFvQq/Rmx4GUxp2y/NKzxpL299ZXgGfh2PxUznHtxAoMqNXduzE
	QZBB1/OhZCgUA0/m7GUpE5ViIp/9QRH6R5agimjSn+9CLohYuEfobW7ZCAukvw==
X-Gm-Gg: AZFdTZfntGJR8+DcRHzUNcvuihl21VZi9xZJa/kzfM3vRUk74BZs6wVSSg2nJlCcfMd
	FOuYMNNi9WfHrESQkrMJNQvFvquF0GZZaaqdlcw0KhLb+lntYOkdCBvPZyCHXlaLe1wT7huc7nk
	SXz040j5Tx+EbqslhMcf8u6AIEvPdDB/Rr9I8OlgBNqQd51nBcAbdKcPYntkGBIK/9LQDTLD66j
	yLUq9FY/0N2P2nMUan3YKb/xBJBSF/jVeppp2UQmix/g/RySsJhe1S47mal7MGD0DDZvIY8IJ0a
	PgjlwLlw3rpyVvo3mm0arvUZYjZE3LQW5JpjUVHNU11ul/rFLFIrEei8rVXmJF+LM5KNvoyRGHO
	OsQuo9KAyPGrSNKuPfL+MgwohqkREigBH+/onelVKD7+cfYh0yubU/B78e4k7Nxau+C37Vw30kd
	SKTEZqSNeBujM9EgF32tDvANV8UdmWypwtxerohHjIUSApN7D18X4NyUxhLMqNq993Vgv+N3hOn
	RHx1kJlCFYfb4oUh0uHKiMPGCNIHefan5NsEbtZ07xkEJkETkKCMFxvEzroGwDHgxYHuJZoHx9o
	i701vv2GNio7v8TC48kKgldKmgnenfmqBfUMvVDt65gguhCjjQ==
X-Received: by 2002:adf:e013:0:20b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4d1e8fa5e76mr12342077f8f.15.1796571778376;
        Sun, 06 Dec 2026 07:42:58 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from alexk.lan ([2a02:390:9c57:0:a025:4545:9506:e12d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c00sm14202582f8f.5.2026.12.06.07.42.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 07:42:57 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH 1/3] libopus: fix build on ARMv8 AArch32 with GCC
Date: Sun,  6 Dec 2026 15:42:47 +0000
Message-ID: <20261206154249.65083-1-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 15:43:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134148
Content-Type: text/plain; charset="utf-8"

opus 1.6.1 uses vcvtaq_s32_f32 on any ARMv8 target, as ACLE allows, but
GCC's AArch32 arm_neon.h lacks the float32 vcvta intrinsics, so an
ARMv8-A AArch32 tune fails to build with GCC. Take the fix submitted
upstream.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 ...1-Use-vcvtaq_s32_f32-with-clang-only.patch | 32 +++++++++++++++++++
 .../libopus/libopus_1.6.1.bb                  |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch

diff --git a/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch b/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch
new file mode 100644
index 000000000000..526c8a00047f
--- /dev/null
+++ b/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch
@@ -0,0 +1,32 @@
+From 395ca7f1475f9516dbe1732b32ef0dd3054eb922 Mon Sep 17 00:00:00 2001
+From: Michele Comignano <mcdev@playlinux.net>
+Date: Tue, 16 Jun 2026 00:37:05 +0200
+Subject: [PATCH] Use vcvtaq_s32_f32 with clang only
+
+While intrinsics vcvtaq_s32_f32 is present according to ARM docs,
+gcc doesn't make it available.
+The fix, ensure its only used when compiling with clang which is
+known to propertly make it available.
+
+Upstream-Status: Submitted [https://gitlab.xiph.org/xiph/opus/-/merge_requests/193]
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ celt/arm/mathops_arm.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/celt/arm/mathops_arm.h b/celt/arm/mathops_arm.h
+index b1f91699..3be61b23 100644
+--- a/celt/arm/mathops_arm.h
++++ b/celt/arm/mathops_arm.h
+@@ -37,7 +37,7 @@
+ 
+ static inline int32x4_t vroundf(float32x4_t x)
+ {
+-#  if defined(__aarch64__) || (defined(__ARM_ARCH) && __ARM_ARCH >= 8)
++#  if defined(__aarch64__) || (defined(__ARM_ARCH) && __ARM_ARCH >= 8 && defined(__clang__))
+     return vcvtaq_s32_f32(x);
+ #  else
+     uint32x4_t sign = vandq_u32(vreinterpretq_u32_f32(x), vdupq_n_u32(0x80000000));
+-- 
+GitLab
+
diff --git a/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb b/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
index 14c1cbe0cd6d..13469e15eeb7 100644
--- a/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
+++ b/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
@@ -8,7 +8,9 @@ SECTION = "libs/multimedia"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4b365c2155d66e550e1447075d6744a5"
 
-SRC_URI = "http://downloads.xiph.org/releases/opus/opus-${PV}.tar.gz"
+SRC_URI = "http://downloads.xiph.org/releases/opus/opus-${PV}.tar.gz \
+           file://0001-Use-vcvtaq_s32_f32-with-clang-only.patch \
+           "
 SRC_URI[sha256sum] = "6ffcb593207be92584df15b32466ed64bbec99109f007c82205f0194572411a1"
 
 S = "${UNPACKDIR}/opus-${PV}"

base-commit: 5fd679486f345f0c94abde7522bbc51eb8a5aeb6
