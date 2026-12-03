Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11842.1796296613778143493
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=smqt7xrA;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5823215a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296613; x=1796901413; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cinlSq6DIbR7OiUA/iLA5A39ul94RQ9mWzfpvEw725E=;
        b=smqt7xrAHNWxTGStZt9/YSuaHhCww5wbxVwPtmczc/zYandIlTKSGX95nLN1mOtQ/8
         o4SuHYVnvGYIaf3TdGssHToQwUviqesb0vcvnriyto0ougZDNatKwHYYcEzKuiQLBSvb
         42ydMUZzPpVd7Gw6uc6glgTuUP4FyOAhK7GeM/Iv37eH2leKdWdBlsenJ9u4PejEnHw1
         VXFR8sZlHntntQNMMEJBs0fGtv64JJqmpm+AGHIvE6fYkJmice63hZ2wdX9afQFOdfEG
         xbTpuUr2CYow20vRlrRT4WBTMgm7bQepQy5M6+cmx5Xky3bW2U3wR2O9JQYHUka9/Opm
         +lLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296613; x=1796901413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cinlSq6DIbR7OiUA/iLA5A39ul94RQ9mWzfpvEw725E=;
        b=jgHwBYnTMqh9O/T/TVszzLMXWlp5Nk7w8R7IB7IX192p44GLtuAgEpVd9W1rJqk68f
         rknWlDxAmdkESWh/efi12j+OJ6wRyDS8DojBPnw828DsXv+YMbfYmlyPuQesbcWcf40C
         fk2Lt5s9FdXOF2NRS4J9ReiNaAoQE54OO3MbcrQ7UeQT+PyqC9kwFn1ikUJ3/ggk2eYm
         OOLFK+lZtGvhWidq3VxXICV0ouCgYoqNQyn/8/TEmLN2DoflnD4aXy62WZSInTls0vWs
         D9ifUl1T5vf8zTft5XUUChzhEcBMLiIg78Fgtv6GURpaUwVgKnSF24DucWpZ9u76u3JS
         Pisg==
X-Gm-Message-State: APuU4Z+JZ5RQP2a71nJRT5UqAFSzKNtHUlYFIx6W8YC86CJcNjszbq/d
	tP6p1yNSdcvdbt5pcIQ5xvOfI4PsFot47zaastnYykyI/oI9ir16QBVS2gbV2IFs
X-Gm-Gg: AZFdTZfbjicY4qF3Iq/PeD+e4iozrjvsv66pxtC7uhUTlT/lBY/cBU2Jf8/6P7HiTef
	7WHad0YHEeTIUcovjKlCyFKQ1ooD/nA+EyDSd0mlk6I97OHqlgjCYp8Q8Jhwb7iaygzvRzzC+CV
	x9gPrgHhDMyxufaU4aEIxCplWbikUmg9inctiq1F2vvbXK0pt6788ZOwbL4ASEZ1E3Bg/ZOI71b
	sUqWlpWd5e7vdVkC8EhB6ZOR8rTozmV7/5PIRIsP+EDV5hOPrPi1l1kr7MwAoh8XsrZJuwrhuFI
	zR+B4PHIwj2tZH8nT8LPjCdCwdqtkw+m44daL5xkLT2y6KLt01Mzb5wJlxyWOZUAyyxVoloOf3s
	VJj0WqWdwYMVGZqI808+Z6Yi7iytkMDDIl2QmUwzYYvJevo4ao4QznfBB6S8YFHUbZGXQuncXSC
	/aGdraHx0Mq0Tdx/r8q/1V+I0FWzGCWBxlsZvNW6aFJRxDiluJJQ6ayvSiJw5vBDO2+kZ1MnBiH
	+UtzhG71J5bcvx0G5ZGbmxEjohFaVmr8lJ3pB3l/9huScy+mEkqmk/mLsW3V2dkXE8sUCegQi1N
	CDv8xz7Gwa5zOiG+ICwhFhXcA07+OhsGbqaGonrvN+5lTsxc406ibthvmSZuL3Nw8CYQRCbEn0p
	arUYx28XBf3jiz/Wxq+6pb1WR9ev/JwKJ9/ZIpYzFDqg=
X-Received: by 2002:a17:90b:5407:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b41c961528mr40959862a91.37.1796296613010;
        Thu, 03 Dec 2026 03:16:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:52 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 49/95] python3-jdatetime: upgrade 6.1.0 -> 6.1.1
Date: Fri,  4 Dec 2026 00:13:20 +1300
Message-ID: <20261203111406.4182597-49-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133939
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The new fold tests look up America/New_York and Asia/Tehran through
zoneinfo; add python3-tzdata to the ptest RDEPENDS.

Changes:
- Fixed: preserve datetime fold in datetime conversions.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 13b59f29ab77df2568d0046c0027e7d21cba580a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-jdatetime_6.1.0.bb => python3-jdatetime_6.1.1.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-jdatetime_6.1.0.bb => python3-jdatetime_6.1.1.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.0.bb b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-jdatetime_6.1.0.bb
rename to meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
index 5a7fcd7931..87f4a9cc8c 100644
--- a/meta-python/recipes-devtools/python/python3-jdatetime_6.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-jdatetime_6.1.1.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=c80be45b33471b4a23cf53d06a8172be"
 
 # The PyPI package omits some files for testing like tests/__init__.py
 # so use the GitHub source instead.
-SRCREV = "480b637d024555e1523b4652bd2b6c5b5fac33d4"
+SRCREV = "417d87bfc229987ce86b61992ae6d211a35c8f70"
 SRC_URI = " \
     git://github.com/slashmili/jdatetime;branch=main;protocol=https;tag=v${PV} \
     file://run-ptest \
@@ -25,6 +25,7 @@ RDEPENDS:${PN}-ptest += " \
     python3-core \
     python3-pickle \
     python3-unittest \
+    python3-tzdata \
     python3-zoneinfo \
     python3-unittest-automake-output \
 "
