Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49709.1797142144816119651
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CSZGQWrZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so3441705eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142144; x=1797746944; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWX0IosoQvRfpd67zcpvrMZIM49I1lMTuHR+Yj1MfO4=;
        b=CSZGQWrZvJ93+sF2WdAFm082pzaxuoajpSOArBF67hXNM73sfgOUHWGEjw+F++EoN8
         SZkfA50AREtL2EZ25n7LxxGYgBntvgR0+LBOvjm8w1rYImJQIlxYMSVVAawmBWvk+3g5
         2xeKor090nY8VCvk6C07v/zE7QifmskGd+ioWH4cyPi8jX22kdEKv0vM4NyxvONrAEIU
         kT2DmFftL90ycF9UVbpANYJzYZtkGXPXap+OH0gf5j6Rgh1SjQ8KFbVVOCWZqMF1c2BY
         xMc+DFD/s0kRE1DK8QhogCngTSvPHyP2xKwIGpu6qOx8aoAgSK9H8f2YLchiIVjtwf4C
         0ffQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142144; x=1797746944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWX0IosoQvRfpd67zcpvrMZIM49I1lMTuHR+Yj1MfO4=;
        b=srnvin1DX+chFZEmrf8P+2Az9Y/TP4hLvyqCUOJa7NLsVaKZCyZO44aMjLC8Nr08iZ
         EVpkK84/pmwmbYyVb/+78AIl7b8sCxXDTB4ke25whnZjdC1UDiuOPCtdRCP0T6YcwqzS
         X9o7owvkOu7XHPWvI4xJoVljnijShaawKzBkQeBOOfDTIH+RTu07F3Fim8be/f3p2Jy7
         eq5tYCoOjEn4aOri5Aj5nEcGCWtzQGscXGpvGrD5U+G1QgMzgmGoq1zizUuhfO6N4caJ
         lfbC6ouPnGDjbAUGmpol4fdR+sH/sspSNGmMcTb+VanxEm94scsUQhwcpt1HLXs7lghZ
         /kBA==
X-Gm-Message-State: AB4q+uG4l2z/EOyVjrmqCp+0S0Ar5lkUxFmFD1KuaomANlPTSTpkcvUU
	Mg8bVIIQ40SlYYCXPWwN07pznluoUnQ5/yqYzkqf8o67f/e7VcPvazpRkL1eopnchcw=
X-Gm-Gg: AZFdTZcAe+igo885c2ebS1bAXuZKsUXY+kV+63qo6ANJHW+8axvSG0kGhfbgXF/qbfp
	3WFxCbAacpqKvL8ZHWaJNmRgg2S2PHKGlV4W8WQjQ2VTfe/3rhD/Z/1IGjibLfKMIFB6FAkC6a6
	MmkMgaOHabOW1OZiJfpmDgEN+p4+eJF+w9w89nbDwrZjO6balZ2+GO3pM0P3U7jH+wwj09/pm8A
	65p7hGd4ms3PQhjEycvEVzRe30ARLvvQRFydtozguieoShWLrWz/w6fHusp86/j+ithMvlxw6dI
	yZa+dlZWPDwdFZkpFEOgmQKIia5VpmYzI2x3hqfJu3KDrFTsclAnyzgoRQUabe4c3/fvv+1r77G
	6gxCZJ35blSl+9iDUYCw7JFgNcnhzG5MWpASDwTXvRIRQ8E7dqLcnYMrTcOiz5zhpnMm31byB4r
	0hZi8UweIZqSLU2D1NJIiYTTnJxmBNyuAwJFW8vzkQvOBWbdqF/5x04Boym9XbYgpAJrn4kBRQa
	AB2hd3VskM6hrctOS8Nrlx4jmncOCRemPhu3avh4Cm8rEbHeNqwGNmNEQ8bCRifLgVIw2BhI0Cc
	BONYMPFbPl93CPkm1I3H6ocEkvXivJW1EmguXaY44sYePranpnrLBwI4+Bvk10siM6CrYLdtEUH
	woOsCitHvWy01vN74rhxuQCJ4NSONN6li3n/d1pWA9I/hoE4H/SJVUQ0CGs8CTIAsVYOT/dzFs3
	03TJ+fAzsd4ZSXK1oL1ufvsnjPsdL+1tdtf8iiRp2xjvjtUp7p72xEg6/jE+q/GWYMktQCNfSLS
	ZdEjjfY8lN/GNnl6VFVapqp2QkytK8Skm+PyK/YRvxUbENNJIC2iHS+L8pYLAmF1f/DedBHchQJ
	D6LmB6WN/da76nd2ju5D1klQUg==
X-Received: by 2002:a05:7300:7fa8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389fc991d68mr3597718eec.38.1797142144158;
        Sat, 12 Dec 2026 22:09:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/7] python3-filelock: Upgrade 4.5.0 -> 4.5.1
Date: Sat, 12 Dec 2026 22:08:55 -0800
Message-ID: <20261213060859.1403123-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134402
Content-Type: text/plain; charset="utf-8"

SoftReadWriteLock and AsyncSoftReadWriteLock created with a relative path
now release and reacquire the lock in the original directory after a
working directory change.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.5.0.bb => python3-filelock_4.5.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.0.bb => python3-filelock_4.5.1.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb b/meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb
index 3b494b390c..2a39675871 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.5.1.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "1b2ac1aef79147ee7493314a3e2699cf5d84987f18880b3fd6454fbd16c65a7b"
+SRC_URI[sha256sum] = "12898bdcbcf55f9e8aaca891edb9d8005cec14e6526e5f8e76d35046e168d405"
 
 BBCLASSEXTEND = "native nativesdk"
 
