Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1805.1798798105064936064
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 02:08:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AP2WzKWG;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so11562715eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 02:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798104; x=1799402904; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iKO3Q3Iste2CJJquzUycElkSVuh59T8FmM3gN/iQVQA=;
        b=AP2WzKWG91iV0f59L6ofkmKQVDeyint2yoOm7bHAZ04a67BA+JLBIY/7nNNBE056p2
         od3riUHH38/9hHyQc1w75j9fiZ9aNXQpe3tx/hXpWQYnM+dxNo9ysWu/SPkCEdO0cy16
         3j72kG5fDJ8WCNfNg/Tmd6iD51CLse+I3j7G2KpVk6srg4IM5Z6jug5S+IPqMiffmVkk
         yVSS6WlgATYfFvGKhPwGxdTIgX1zBDOAssbC0InKFTfjqzKPfUmup+11gnYq/gYPBLey
         oWsfqgDorMFVkUvfXCWT/Dix5/CH+Asv1gr3hkyi8WCyCFMMY9Jf9yCMqewZadgRD6ft
         WtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798104; x=1799402904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iKO3Q3Iste2CJJquzUycElkSVuh59T8FmM3gN/iQVQA=;
        b=xRuboZZ5xpZvCeY0LIZu0h0UtJP4OobVdqgzh0R+4G23EMmdFO5YQw4zo6MdoQb6/v
         du2I7c8dvfuUakqwjvf9tLBGwZL8Xd8Qn84Oh1NrO1nEaH+1+K8+xmF5X0BgOuPm0qw5
         B7kFZCYcIeuSGqky88yzow8RKGfFP1PJJsHz8JeDJwIVPCRuNXblvbtWCwGv3a/esVSV
         VWT/+PzxXLJ5dtTzlSaSBp/sg7UKoZLKxbetdRW5s+0avxrfN0LmOJpLhLzdy80v8b17
         tkIhLwvtz7E4SvS1MM7+L/5VkosBfifHO2eh5j3p4ea68r0oMsBYjTWX6EaFQ+ky9pb5
         l4cg==
X-Gm-Message-State: AB4q+uGrB1ZpJQTJkEYbjSvDnoyMllzTMIBzEPAEVP4zSJt95Z+w0Ivd
	qy47AUTAButGJWLyQ9w7N2LvcVMmeJfLPgzAqO+7NoNeaDVMNh93C42yHgKjL7Zy9QI=
X-Gm-Gg: AZFdTZe/w/r9+pLHhE+hHJSB9bq4YmG7PYyHi1IufVB1E2L9vGttgckt/LFIEw4cpkm
	M5D0N1Y9kUVhtjAjTKBj9GqXTw7SdbI6A86REKIMzlYeVlMZYSd82ghoSJ7MlNJZAC8WIhIxrd2
	UQJA+6+yKqIeWCdVtRj1XG+R7rojaFycyFNrTWCZ23SK3VX0k7njkTvtD041dUHaM2GfynMzyaf
	W1RX3Vh+EGDYrXXKFMSRjRvK/jzn4/7kDIW2lWE3zZgpeWgnmUhYnu+jrdePcm8vqRAlG9qc3Hk
	8uC8njF4TYzX4/mPgfG+3Qibtp10cEbsvvv5UbUX6l/YikFFwrH4jUlecTh14clfIehvsoy0m4L
	DRmgL/MYHfH7/SdVPS58fciE8WDFkVefkGYfoBCwhvWTlolFKpOq1H+zVRFB7/AgUUdLeYXA9SC
	WuTjcvbtObpQfy+rm2smz0wZ3yM65OEmKuVNncVT1uwVI5i1H3VIFfmnmSj8F4kTjCJUQhCJr7l
	DlDwtsuY88Q6kDXR6D7ukq318IyTv01Dz8nrzUC2mdjUjETAz48wiof81pgvSfKpRrEtJ+YbZEu
	eYmHVL1hMB/2YIi8NovzUWKqFvi2MLfvIoVPMBzpyBFsCVjJuGP/QOOLue/W2tfXiXs4TjCn/O1
	/K9AlZwvS01wcuGvlfPkbWtjst5jdljCmobWQEUdSpAqXUws2wVBM+fgGQKfEjOo2zVQfE8ApgS
	E6OsExTIFTt2/3BxufGLMPq2/inDwewmi051UEPk/FGR4wrSEUbSiQAUKwAGJXfsRtye/eJ+MJn
	5HsiHyUe+ajFZAEb/gmsuISLuFisH5SA/CqzwuXBNG4xvfWf6c6r8F3sQYfOAKmumh9pA1BbdTq
	VPPbrDziMLutCaNJ+bGIDgPTfA==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr44385801eec.22.1798798104369;
        Fri, 01 Jan 2027 02:08:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm77892916eec.20.2027.01.01.02.08.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:08:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/4] kernel-selftest: Fix building the kvm and net tests
Date: Fri,  1 Jan 2027 02:08:17 -0800
Message-ID: <20270101100819.699076-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
References: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 10:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135253
Content-Type: text/plain; charset="utf-8"

kvm includes mm/gup_test.h from the kernel source, which was only copied
with the mm PACKAGECONFIG:

  lib/kvm_util.c:23:10: fatal error: ../../../../../mm/gup_test.h: No such file or directory

On aarch64, the multilib wrapper headers take the word size from
bits/wordsize.h, which reports 32 bits when clang builds for the bpf
target because __aarch64__ is not defined. No net test was installed:

  asm/types.h:37:10: fatal error: 'asm/types-32.h' file not found

Define __MHWORDSIZE so that the wrappers don't have to guess.

Both failures went unnoticed because the selftests Makefile succeeds
when at least one of the targets builds.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index d1a1be370f..222340aba3 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -147,13 +147,15 @@ TEST_LIST = "\
     watchdog \
     zram \
 "
+# __MHWORDSIZE: the multilib header wrappers can't detect the word size when
+# clang builds for the bpf target.
 EXTRA_OEMAKE = '\
     CROSS_COMPILE=${TARGET_PREFIX} \
     ARCH=${ARCH} \
     CC="${CC} ${DEBUG_PREFIX_MAP}" \
     AR="${AR}" \
     LD="${LD}" \
-    CLANG="clang -fno-stack-protector -target ${TARGET_ARCH} ${TOOLCHAIN_OPTIONS} ${DEBUG_PREFIX_MAP} -ffile-prefix-map=${KBUILD_OUTPUT}=/usr/src/kernel -isystem ${S} -D__WORDSIZE=\'64\' -Wno-error=unused-command-line-argument" \
+    CLANG="clang -fno-stack-protector -target ${TARGET_ARCH} ${TOOLCHAIN_OPTIONS} ${DEBUG_PREFIX_MAP} -ffile-prefix-map=${KBUILD_OUTPUT}=/usr/src/kernel -isystem ${S} -D__WORDSIZE=\'64\' -D__MHWORDSIZE=${SITEINFO_BITS} -Wno-error=unused-command-line-argument" \
     DESTDIR="${D}" \
     V=1 \
 '
@@ -180,7 +182,7 @@ KERNEL_SELFTEST_SRC ?= "Makefile \
                         tools \
                         scripts \
                         arch \
-                        ${@bb.utils.filter('PACKAGECONFIG', 'mm', d)} \
+                        ${@bb.utils.contains('PACKAGECONFIG', 'mm', 'mm', 'mm/gup_test.h', d)} \
                         LICENSES \
 "
 do_compile() {
@@ -247,6 +249,7 @@ python copy_kselftest_source_from_kernel() {
         if os.path.isdir(src):
             oe.path.copytree(src, dest)
         else:
+            bb.utils.mkdirhier(os.path.dirname(dest))
             bb.utils.copyfile(src, dest)
 }
 
