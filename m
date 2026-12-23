Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3870.1797998907894101393
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DgilE5JD;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso10519365ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998907; x=1798603707; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYk5b6PksPXq8w4q+/8JaudfON+MNv+sIiPgq95emhE=;
        b=DgilE5JDsbu5Ad5qr41AeOarMAiEs1bk3vnYA6BOvBTNDKPEcJYeR430davGzOgTOW
         ajI8Zo2RiaDpHJ5+06fZQl2qBtr0SU/g5B1tytB4iwfyPvsS2UV56iQ8cxj10qbrAA3y
         777bxg19JCcqnbuQI0JcN+Vsn8yCoWU5pBS9WopG5l057Z5GUPD4dKIGr6gy3rMSbzq3
         M6ki1fyTQBavdr/WZ6R6tTz/BlIROCSkfgW5U+okvFC5f4Dex0n6taMvkljGFTpsFyZg
         3sTucn5zDeq/cOmQet0lbuU6vsJIGtsG/SBfe/lnIQY10dO5xE4QTqxA4ESn+jkY2ZoW
         5C8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998907; x=1798603707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kYk5b6PksPXq8w4q+/8JaudfON+MNv+sIiPgq95emhE=;
        b=C2JHZX8vUCIxPpIAOQsjQUDc07xPkvyHsAeiodMHwsg04vxohAtt3n3vnEnVTmNu/O
         6XeyFd4YP/om1Axypos0SvsRvplVQFSITexTBa8jEHDaaG0hafK55x3T7kBFa80OT64x
         c3abR4nQi3nwf7gkHzyt7mJQ/ODrFuZfp0qg5wYXPL2TxvmjZuTwlYul60YAADpwwmkV
         cJMZ/5+WSADZBAqR/HkopOuFAfxdEdh7CHi/vQ2By87MZaszuk3Ko+ADdJFTqf9wyqt4
         r8vm3OTtTO8J2x82CDrjtRGAIYVlUu0e+0I1UQe22fKy3OTFAiwPr921FxMpnsCocir5
         mWSQ==
X-Gm-Message-State: AB4q+uEm4XcCxiElNEx5h3g0SP3xN5UzEYUV343r0x/ujLflF+15Tmrq
	KpOn+HNxSfLzWUrSqo2z1kcy7EKVWKczJ7FN6HGFxndjECvlQlY1U2mr9nZZ8g==
X-Gm-Gg: AZFdTZeiWTH6KD9kcdHJZFGBElUJxVc0QATb+7RRhF1tYbfnzUuGrOkIQDXSHdDy4Cd
	aIcVEFoIfyvKdnSP0JViukWsUg/SU3Tspi4avwTclPPzFsoz0z29VXlhfVanqZ82dhNJlnysF2S
	93N4Skwde2vaXbnnaEDb15pSHmT/FwTSrs7RiitogYCLLRiO2/5rJDx/fxK52mT7P3vZ85A2u+f
	+D7fqzV9upj8dkftSHiqRAE7bGgvg/+THPTl9IYQZiq3C6BTXTUXUddq9ZvM4fI4vJHnknbdOAr
	DpKhO7f0ohPivmSNv6cOZFSQ5JI0X0WtZ3TZXAYB4aJxxwU3MVo63R1tdmuA9rLknfGcvRd9fr+
	tgeZ5wuAAdQ9UT9zPNJSS8dkW6EgJwq0TSepjCU9NIDoIEJr6UVLBXlLCi51UwkvLwHfHJbDHYT
	EvnM39U727nPGfD+MGsqAAhj4yXrr8BVY5zfmaOG83/NP879Q+dv3qMKmkigjt0jrbmaVA0NRex
	REfkDx+6GgApTIsXIQZj75pCjLTSGbBXiCRbdihx7LIftYEpsy1gQyNsliX+kee7buTpaj5EEo1
	iBcZMva1rrPY8sKPEZTcO80bQq9wSlDlaDOBfAnG2qrNUW6Iedi3Zv35AfLchLR22r+P7isFdqr
	LGD8v8gFzjnUSKzQHdV28tPHHWE1+Ur9QMl6/LwJfwr3dOQ==
X-Received: by 2002:a17:902:f708:b0:2f0:7e65:bf0b with SMTP id d9443c01a7336-2f7722fe812mr40437025ad.24.1797998907246;
        Tue, 22 Dec 2026 20:08:27 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:26 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 16/39] python3-google-auth: upgrade 2.57.0 -> 2.57.1
Date: Wed, 23 Dec 2026 17:07:10 +1300
Message-ID: <20261223040733.814184-16-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134909
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Bug Fixes:
* auth: parse hostname for mTLS and PSC endpoint certificate rotation

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...hon3-google-auth_2.57.0.bb => python3-google-auth_2.57.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.57.0.bb => python3-google-auth_2.57.1.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.57.0.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.57.1.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.57.0.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.57.1.bb
index a89800c61e..46e0813524 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.57.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.57.1.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "9b4f96d6a1feb5f7201231f47cfb3de08d8f176f8a61f9e461555116e95a8789"
+SRC_URI[sha256sum] = "eb47b230fc6707eed4aee1c9cef55ec05bc1785eecba74ff8b572d531e921b1e"
 
 PYPI_PACKAGE = "google_auth"
 
