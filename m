Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1806.1798798106246559682
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 02:08:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qAkMN561;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so11562726eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 02:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798105; x=1799402905; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jPfBsW/5sgQnbHmp7RTtiyWFBeETU+Q5sJYv8he03AA=;
        b=qAkMN5615ZWnPSY+H+qjuAvdxOtVSZZWDfDbqTqfbTEldkO+BHXb4VZmU4tOJjIgVO
         hGh+AeC9tWGgX/8oz/09kHTnuLds+wz8u2Z6PY45AzsApOs18xQjCEIwtMlkfuLF/+aa
         nWsXEE/IoOaTGt+0KwcGSAhzvtBst0TNRXN59EEFOLZt07afR6oIZXDqvXcyg48/9L7J
         Yfuje8LAnRRQu6emDAF3FV7HZQq+q9Em7XjUt6n75petPZNj6JiTASU61BFOPFcJZybb
         euRRThLTTuJNFGXQQa8Agi4WO8vc+zXznIjueWXA2mFM+MENyl5mFrg+7fWo94YkoQaz
         0COA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798105; x=1799402905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jPfBsW/5sgQnbHmp7RTtiyWFBeETU+Q5sJYv8he03AA=;
        b=kGSyfa078BfV4Yh2ccop3Ugf6Tzx0ff1N6m1kTEoK3dHTtrhrctghQmkJq/eBgLWX1
         QWEfM+zsWm9ZYz13RcPHNVInrUGgvsKxpjyHrA5PqPLDwP+xv/dmbwFBoJL9eK7gVoW9
         +/zQSHLE2zBoisp/qMsKLTFP945NbBFxGwGAU4RtWFOjWKEvS1xYEiXhsj6Umy1sqsG4
         60FEC1dVaMZMwadid9FG1vrtC1pYbejlAeaj1kaNJTkfuZ68PPZ7hrOQVx4m/WzbJjDq
         hBLdkqTvqS7JI4SGSn14XtISFGYtMLRROUb6fF399hc/BSY7RcK7RRpYNAC4lV9Dpjdb
         XsXA==
X-Gm-Message-State: AB4q+uE8h4udKj2YDmNI3Vpoy6hDikGoNyMCf2aT0gcD3p0to4jFRVUS
	Wt7cSmBqc/Es+vuPSEnKRDYYkEmdJcNmkjCN2i45YjN8Kd+UNDZdVDCp9Aa0drAxaV0=
X-Gm-Gg: AZFdTZdyFtySS2W1nYglp+OxFws5SUdSVxbmfHzrRO+b8KMYZ+DHfp6yykuoH0PHeVS
	asQ7MuaZd0o6MiHPcaXrNcPFtfoxJ+pFxrwfIlUyn+YR9HFg+VZWi8f9KFg0oQ2abZRX66RIYW3
	+CGXf2tjZFy+klb/H/Ec0VcaEhfzPTrwCJ+2QjLBtADbwqX5eR56BfmJro1Rf5HFoWQ9UHdPjVi
	XbyBemfXrScNWUeKaEvIRFv6HikdQNf0Sxn3sNzognxi2jx1ISsSTk60pm1lxlFdrqS8/Z28J2v
	ufvCtKv07DWOGWXPKXEtNJ1/3BHn7JL+7yCfACh2bb/DupAiCz5Zd/LYoL9eJWu0S70jp6dey4p
	Gmu0F0YuJk8InYyFrHS8JDrGGTy9JvHFODhC+vGATu3K1l69NmUhpHxtvZ4qsmI9eryLSYyL7rE
	UaLLrcdq82wCqIzzaCdOZSAdyo+BnPA2gySorwkKOZA76YLjfkHFzbQrPO3GTCcMOWg1yTbesa7
	qcZ9aAROjTbP9U4TB0zA2upJJRpPvn0fEnr+3NK2cOBM6j0n2IDActq8UWuE9KJcxPOEOg3LuYH
	TEoQVEPVSVi8oVMl/+BeMS7B5RZSkv8mi9PkeLlBkknoVWKfLlUk8KGyPW1beZGOZGyx8G4SgL+
	6CURZ+vzxRNOp+h2LS/cdiZdGjeBFxw0C+0oV7+gmFI366e+YU6UUCT0Fe40FVpP0hK2uMMS1xE
	DEAByJwFat6+fLztASWkFRYtuXAnULpl2vIFT3ljCeUjdzDA42KOKm6vgim36A9vomUV0/SvBk3
	ZtD4oDLJ7HT6M8GIP0Rwro/INll0HHCW71dB6ZhvgGtIz6ABaA/YdMEpVM9fDlK6mx2UDanbpu6
	AnBkwylLtgirHJSjony6ywp/dw==
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr50860936eec.11.1798798105329;
        Fri, 01 Jan 2027 02:08:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm77892916eec.20.2027.01.01.02.08.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:08:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/4] kernel-selftest: Fail when a test collection doesn't build
Date: Fri,  1 Jan 2027 02:08:18 -0800
Message-ID: <20270101100819.699076-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
References: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 10:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135254
Content-Type: text/plain; charset="utf-8"

By default the selftests Makefile succeeds if any of the TARGETS builds.
The tests that didn't build are missing from the package, but some are
still in the list to run and fail on the target. Set FORCE_TARGETS, so
that do_compile and do_install fail instead.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index 222340aba3..41196f667c 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -149,6 +149,7 @@ TEST_LIST = "\
 "
 # __MHWORDSIZE: the multilib header wrappers can't detect the word size when
 # clang builds for the bpf target.
+# FORCE_TARGETS: fail when any of TEST_LIST doesn't build, not only when all do.
 EXTRA_OEMAKE = '\
     CROSS_COMPILE=${TARGET_PREFIX} \
     ARCH=${ARCH} \
@@ -158,6 +159,7 @@ EXTRA_OEMAKE = '\
     CLANG="clang -fno-stack-protector -target ${TARGET_ARCH} ${TOOLCHAIN_OPTIONS} ${DEBUG_PREFIX_MAP} -ffile-prefix-map=${KBUILD_OUTPUT}=/usr/src/kernel -isystem ${S} -D__WORDSIZE=\'64\' -D__MHWORDSIZE=${SITEINFO_BITS} -Wno-error=unused-command-line-argument" \
     DESTDIR="${D}" \
     V=1 \
+    FORCE_TARGETS=1 \
 '
 EXTRA_OEMAKE:append:toolchain-clang = "\
     LLVM=1 CONFIG_CC_IS_GCC= CONFIG_CC_IS_CLANG=y CONFIG_CC_IMPLICIT_FALLTHROUGH= \
