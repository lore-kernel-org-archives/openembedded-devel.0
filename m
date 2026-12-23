Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3902.1797998913450528358
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MdLovvfG;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso965069b3a.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998913; x=1798603713; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOSmdckfFoN8hok2ZbgKKgafXVD8l+5Ff2T7BcZFWew=;
        b=MdLovvfG9nspUmq186CiuX9otvewO01sGoRpPWoJhsuCIzdxfWrHZyw33IeVmagP3n
         /aQh4cL0g1YQuThve+KAUtC61rfuv1ppmDbLfrDp5dqpQ628dwoCW4MoPjCdMAJXtybV
         mrxlogVhttYFpiNdAza2ufxFjhec82H6xgM+D0f3SvlZSWSnmPD7IsyolLqm04sUBqzY
         l2/QYWTJZdYy5lJEi46eJ4KrddCxZwOhH2rY6a9Ji51plQwAZaO25Lpz3ualr99b5WDb
         UpJogXjehJLdfXSokjqyHaGbmyFJv43VbIFospKYk/Nkn3lCI8k2U4YHaMcr3dk2GtPd
         ogYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998913; x=1798603713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOSmdckfFoN8hok2ZbgKKgafXVD8l+5Ff2T7BcZFWew=;
        b=oNpf4NYqrhxlBxxsCqOK7Y5SzQAjp0+yLKrcqFijm8V4vBfMK5rI5Rb+mgr0lYKEuk
         M5O4MQ9xAbV2FbIV5e+3HVaa2nn0O/WxWO7QBvnDEpfyztUyL0M0Qz8XlwUSY9vbUvH+
         dXUl5w3OaQlt6UejMTtgNnoNxsfv69BSVaJkR/EVumo8hmb+GxgDfB5LCNbaW0FPNbDM
         CkV45yuWkxZEmTg5q9ujh3UgJTsvBqlQW+gZ+EVaspHZztWcWdu0Ktn2phGjaVgC5Cks
         uydwrUQlI9i7JuzwRBKRlmcw5xiOFYEIWVdqDVoxUOknkUXC9ni5x41MC2rxW+HlBUpz
         xvpQ==
X-Gm-Message-State: AB4q+uFePXaKfcu66rUzzDPmDuVi0IFb7ZcSbm6UbJIOsb9/YTHka5f7
	dGm7hmV3nMu8S0qfog0fL1dgthlWss8Cxq5N9sZzQOcJngnop9PQ7Soir8Kt1w==
X-Gm-Gg: AZFdTZd5tKAzP9FHapwjH/5fDdNq+5xuZ851RL/Ndy7NGHmY+G8D+WzJF762zVvn804
	BG/uKK3yoj9venaNxmL64SW9QaL5xOWYTRKbC2z57wELqJf9tTxxY8AoT9+bXYisYyoNvidN0oI
	qyEtdLpHszrNFpHrv8pndaXY8GKKYWWYbFxLn5d6FUy2cNZTF7oN6qw5/QnCf5kJt7yjTSURZVh
	qB6rdXXwTxJJpt0czbfHeiWJDnz1m2Ao3h39c9UwydhdCGxOD2t36n/7EG2ksZ6yPwqbUFD9bFt
	pbfqf4D1Tr8cuadlhITrOxwRX54zeroLqquMQ1Oa76m4aS23C+FnQgGsNgcxDoKM+pbqyK70Qut
	6a6gc7BuQXrjcVCyLCaxGkpVvHLSKNi8Fv/WU9i7j5rq40nXO4S4rEZak1o8MBlXaIqc40OzLUq
	jPzfYScOdwZRSFQoJFaQ//zC8IoF7OZE0PDtlZ4qD+8UAM7R7P8JT8/OJ+hqdCNnjYBYwvvxW2x
	XqsWeGVDUHlLbQUG5HbcLMSyHFIexUh3c/SqJXqj/g6uMC6av4fEU1W9DwJ/PHmzacp2wsxwh9l
	uSSQc+lljsjsmxXE2+sq9Sr8QdBsK2zsqBQA9peaq9aBJIxum5BX77pmhUDP4Io5Z+ipSypOoZc
	Qb7ldzdp11AAv3qk1gPbgXQIvQYKypxDsctUVG9IgJCDqsw==
X-Received: by 2002:a17:903:2c5:b0:2f7:2d9d:e3d2 with SMTP id d9443c01a7336-2f772382153mr35234595ad.50.1797998912858;
        Tue, 22 Dec 2026 20:08:32 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:32 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 18/39] python3-gmpy2: Upgrade 2.3.1 -> 2.3.2
Date: Wed, 23 Dec 2026 17:07:12 +1300
Message-ID: <20261223040733.814184-18-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134911
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 2.3.2:

- Fix processing defaults for e/E format types precision

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 824d5997cb1aadb269a100f029ec1605218867d3)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../0001-Avoid-do_configure-requires-check-error.patch    | 8 ++++----
 .../{python3-gmpy2_2.3.1.bb => python3-gmpy2_2.3.2.bb}    | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-gmpy2_2.3.1.bb => python3-gmpy2_2.3.2.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-gmpy2/0001-Avoid-do_configure-requires-check-error.patch b/meta-python/recipes-devtools/python/python3-gmpy2/0001-Avoid-do_configure-requires-check-error.patch
index 3c602cebe5..0fbbee8b43 100644
--- a/meta-python/recipes-devtools/python/python3-gmpy2/0001-Avoid-do_configure-requires-check-error.patch
+++ b/meta-python/recipes-devtools/python/python3-gmpy2/0001-Avoid-do_configure-requires-check-error.patch
@@ -1,3 +1,6 @@
+From b2ee22409705ee043d79550867e9002ab6e86672 Mon Sep 17 00:00:00 2001
+From: Liu Yiding <liuyd.fnst@fujitsu.com>
+Date: Sat, 28 Feb 2026 17:01:58 +0800
 Subject: [PATCH] Avoid do_configure requires check error.
 
 The gmpy2-2.3.0 need setuptools < 80, but version in oe-core is 80.9.0,
@@ -14,7 +17,7 @@ Signed-off-by: Liu Yiding <liuyd.fnst@fujitsu.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/pyproject.toml b/pyproject.toml
-index 1f00809..3a4f3e2 100644
+index 214d656..30d3f33 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
 @@ -1,5 +1,5 @@
@@ -24,6 +27,3 @@ index 1f00809..3a4f3e2 100644
  build-backend = 'setuptools.build_meta'
  
  [project]
--- 
-2.43.0
-
diff --git a/meta-python/recipes-devtools/python/python3-gmpy2_2.3.1.bb b/meta-python/recipes-devtools/python/python3-gmpy2_2.3.2.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-gmpy2_2.3.1.bb
rename to meta-python/recipes-devtools/python/python3-gmpy2_2.3.2.bb
index 9bb3c96fbe..d1097801e8 100644
--- a/meta-python/recipes-devtools/python/python3-gmpy2_2.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-gmpy2_2.3.2.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504 \
 
 DEPENDS += "gmp mpfr libmpc python3-setuptools-scm-native"
 
-SRC_URI[sha256sum] = "313f35e9fe6b9ddf72759b14dac25166fe5757c970403e4bbf87a70ab2be07df"
+SRC_URI[sha256sum] = "f20b7e2f8fd16f8d6846bb5b73359c3cc5aa41ec5cf266321d362f547c8fd097"
 
 SRC_URI += "file://0001-Avoid-do_configure-requires-check-error.patch"
 
