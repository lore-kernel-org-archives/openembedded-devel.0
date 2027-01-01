Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2378.1798801787000609572
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 03:09:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0Brz1D1s;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so14696295eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801786; x=1799406586; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTV12sJ2FFF0hmp3KWXnUKFhqiCGSAiG6taaD2VJZik=;
        b=0Brz1D1s2iry3EbmAGXbbV+T3bXDALih7xyLqH1jucCQ2cpzcRNfKYoJ3m6sebizYU
         EtRyE6RkbwgY1FIqhuusu6fjbTO+LQEVar7X3xkSm8OTd0n/e85O5/Rrn43oSNHae3GB
         0kEZxrEnKWOF2W8fq+1OSDlmeJOKb0KxR3q+2WTusdsnxrHx4xobVdBMyDw7P0t6BAG2
         LhvCo6jSodyo806tVN8ZGtNS6C1Lk6ire2RGaIqFWx1MwpffLRTnUPbhZKQLzZ5t0ItR
         RAjHYxNcoR/N1L97tt++VoazezU6AoWFPsVGfqZ7+1NI4Nx+DFoS7tPOLJusTcmkPfQI
         q6ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801786; x=1799406586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LTV12sJ2FFF0hmp3KWXnUKFhqiCGSAiG6taaD2VJZik=;
        b=frnfjeO9a8OQ1hJs2je3MSNszG8hvWbr8yJaL5pG8mMLJN0FVJ3olLEFFfJd24WEf+
         2w9n4XRN6ugcxKbIIK8Pyh8ZK77EEmqL2R2IAjljZEtGXo7Uc3Ygfrn6iGV/0l1HHjjq
         KiPRrOLT7NK30Fn7LdbFzzxZKCNAtToU7Ayl1rrldOMaen+YJwybQVqSgzoYk/GMDqa4
         9fOcCnyNzDlznBHlgAzQcxavxDmJ1IXdUZ5SWi4Y90FhmW9ozT43LV/+dC0qnWx0FOAT
         0Y1KhsVZur4MBRAhQXzS6jxlr88o/O9mRJmkODYGts68D6zvtVkv664cvgKqXATSICdu
         mKCg==
X-Gm-Message-State: AB4q+uFkFx1U4LQitwddjrnIjnReyfdRPBSfdflR76BrBLufFQHH74Yz
	N72nj9HttdPP1UUjIwVoov5DjY8OuFsO3G0mq5BJ4lztBsAniO8L3/xuD/NwgrI+DoA=
X-Gm-Gg: AZFdTZdJ0FtvkCRJVBGWxou51ObGyjm76gf3baq9g/VvZSviCm++cY/TMcSdh8Cv1Lf
	giOER5AAQF+FYYrQyu/cqvH1FxLK7mLR86qqtOX3nz8n5bq/rwjnmOTX/NreHiUd1fitJDASjqW
	Z8khxQYQ6cI2ZWB35nhQL2l3BCih0Z+GpphZMtLJZufdqhDRdB4TB5T0RVjZLq3GBvHOwe6tsD9
	3jIIgQrtu6GO1AD+yyshCNB0HZD5kHc/JecZl3FW3ez2BWUz4TeMzfjs6GLH9i5bSSuICeac5UA
	qLyYvHJ39D7ki5yeWm83X0wDw5BMkojvgQr80q2fVXzq3kYiVFioze5rbzPvBIGpPTEQVaRINa7
	zv71nWkQmKwh9QvShcd1YXHlCEp1syznAdBcKMYeIocGb+/kVoIGarnARahEwaBo66PntRetD2V
	vRXs32xkbofSttfRaTud3l0UZmZJaIqxksTlS+KS4qIJ2EfEj1yiNdP9ck2bBPe+oVd4GBxLuLv
	Q92SmVB8A+HZWjbmR/BmJ3XTb3TPcAwwnby5y1n8dZGT8ly8uMWUKuZOdqqi+NMy7SWmODOx4pT
	j/fNb8g5zQBp9vmivmkrnAXB8D6vh0gSrYL3csuilReYRFrwJub2N2yraZoYYiA8c4MwVd38yUe
	YwsMkzdMRWuoIuspAiBJFqzyqFMXL7qJFUccZ43AATy0VMroGnh9rIBcvBdtw0DUwt9lPy6hpP+
	6su5OorTT6G40YioUHoT8JrIjoNZ1y7No2TiFKuJb98BaPGW0ccXH5tpwbwuADJP82Or6jekTlb
	HNwlAbtnCphWhF15VoQ0llEdoIJd2NuizxBukPQ7ALUhr11nHsT/derg5BWMXdWPfZtE9PC5+Ou
	qL0PU5PMhH0KuWULJ6pWShJ6sOwBrSz/uh2YMl1ngFTb4hw=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr47515428eec.22.1798801786199;
        Fri, 01 Jan 2027 03:09:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm85336949eec.25.2027.01.01.03.09.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:09:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH] python3-scrypt: Update the Upstream-Status of the ptest patches
Date: Fri,  1 Jan 2027 03:09:44 -0800
Message-ID: <20270101110944.2152022-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 11:09:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135257
Content-Type: text/plain; charset="utf-8"

Both are part of https://github.com/holgern/py-scrypt/pull/26.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...3-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch | 2 +-
 .../0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
index bb48ca7eba..f5759e366e 100644
--- a/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
+++ b/meta-python/recipes-devtools/python/python3-scrypt/0003-tests-Do-not-compare-CPU-speed-estimates-in-the-low-.patch
@@ -14,7 +14,7 @@ Compare with maxtime=inf instead. The parameters are then limited by
 memory only, so they are an upper limit for any maxtime whatever the
 CPU speed estimate is.
 
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://github.com/holgern/py-scrypt/pull/26]
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  scrypt/tests/test_params_functions.py | 4 +++-
diff --git a/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch b/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
index e64914d7d1..64ec3d5746 100644
--- a/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
+++ b/meta-python/recipes-devtools/python/python3-scrypt/0004-tests-Do-not-depend-on-the-CPU-speed-estimate.patch
@@ -16,7 +16,7 @@ encrypt() is more than 10x lower than the one of decrypt().
 Remove or raise the time limit where the test is not about it, and use a
 ciphertext of known cost with an impossible limit for the error.
 
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://github.com/holgern/py-scrypt/pull/26]
 AI-Generated: Claude Code, Opus 5.6
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
