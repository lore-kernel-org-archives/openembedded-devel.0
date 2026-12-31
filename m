Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26839.1798678710975720838
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=svaCPG/7;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1816228a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678710; x=1799283510; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjvdNQeTq+9uPCbn1+pYkeKHJV9qL2dOZFXJwbgVb50=;
        b=svaCPG/7rD8ckJTdpv3hZQnsbycdGC3msHZ7ygsdgO5fYp2Zr+GtiVkmNkn0uOTsKX
         6CIZ1Jz6nhYGib35ggDoF7g73WkCkvGfW5Lhb6JSPgwkI2jzf7aTe/R9x7IH+Y1oAmY3
         cCTK19uQRNPOGBw1WQFNt2fy9XzKGaHJPydsI/jFi5Y5dWc1X+47UolAK/a8VoT4n23C
         c+77oJn2RSIqy6rteyG8hGW8dRVKgKaIp6PRKPoccXBl+xoLuzjBsJiS4P+WKdormPn3
         daa/FgchMHjBgnpX2sH4pes2MheP3yABUiP4ngM3irjjx0Uz38j5uT28Uv9+jP9jvp15
         QXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678710; x=1799283510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjvdNQeTq+9uPCbn1+pYkeKHJV9qL2dOZFXJwbgVb50=;
        b=l81KHCxvbGCKvdVYVjHMGhuItPQ/MCKV85b9qV3lR3Ih5J0AC4NGkJXohOLLWrmQNU
         lrBZx4S6x8h+ULy+/BVRNTmjGmOvKB4tQKlLmZJ+eLyaf1Z0HdPmyiamhjpzONCUATaG
         JjYDXn+7upGy4Jh7o00Hn8YQ2n7gkQCd6AbgMVgt7oaXXBfqkl9vf/pF5whp3CvhqFsz
         q55nTMpWmLSQV4Ou8+gf9Xp88QyfYfCIsJSyg587b2Bu6E7dgqCQ5FXzVGZvX5FZncRM
         gnK8OJ/zvaojo065o7NZ7H+63nIsDk5N84qf0ORB654fNPJvu1ofpyp3ADzZgF8AAJAh
         2pcw==
X-Gm-Message-State: AB4q+uFCv9UocSlEOdQB+d1/EgJDF26XjCKbXu3f9X+NfdhJ4azxnjQr
	vCUJ5ycj1Cdc+LOHEUd6kYkZuCOEzDSdgJbCA2xTNC3TSB1hZR4G3GSY4cTwyYDt
X-Gm-Gg: AZFdTZd1CsSVlnYREIInCIzu6O41HtYoT6+9J54ph5NKWy01ywPNu6y2BBws0wwISu1
	xxQXVw9yWm9p1IY4DYCD9umhI9jubxRDNkdFRlC1fnB2cf7iT2Blw8JAUBrJuH9uoMZ6H1UzYl0
	gD54J9a431c1dH8TM0XvJokSPFMmb1z1THxNJIt3Z/ed167IZnZ8PiVSQwnl1Jb1hLVNGi1n354
	pEUEFA1MJNL+A3K3ZQEqSUxnKosSC/SjUycklAhvdWQiT3cGy7kd7aetS8y0VKrj5xWkurTrWMG
	2gb+P3REw1ylQK0Qcul3Lg4JYamMIcK2wGi0fGMBQJoTv5jVwR7y3Eb5uLlI+3Pa1TQibVbjbpz
	cfgOolDFFVWwd6i1ABcEgsx6pyOmyw+0RfpDiQ3Is+r5czg7POqJWXrRKylWvgIOZwXSQrqGNtN
	beK7QaYmB7wLGDn2E7su/8xxYYfBhwdOp7kmJwJnUB9G+JRn9+Gy7JddAjIdjYwxhWq16Twmw/c
	DPPj22DkwWyznPm6xJ3ztVohN8DVKZ8TMp5ETVst1mxhS2DrM+IXWQx6Pq+wZywGp+U5lKLcbPM
	Kbqq5lyMqfNJPsq8BTLoZnwpILUZ6r8XjGZuruJtAcgf54qrR3M196ffnAWpthyfvcapEYKWUqG
	tyw9Dxxg2BaeqpDEgibzbYUmo9ye52ftw/5nFlCP1ZJE/
X-Received: by 2002:a17:90b:4ad2:b0:3bd:c18:3c57 with SMTP id 98e67ed59e1d1-3bd0c183da1mr909255a91.10.1798678710372;
        Wed, 30 Dec 2026 16:58:30 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 3/11] tomlplusplus: upgrade 3.5.2 -> 3.5.3
Date: Thu, 31 Dec 2026 13:58:04 +1300
Message-ID: <20261231005812.2017834-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135176
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/marzer/tomlplusplus/blob/v3.5.3/CHANGELOG.md

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb b/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
index b9df60b633..404e21ec54 100644
--- a/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
+++ b/meta-oe/recipes-devtools/tomlplusplus/tomlplusplus_git.bb
@@ -7,8 +7,8 @@ SRC_URI = "git://github.com/marzer/tomlplusplus.git;protocol=https;branch=master
            file://run-ptest \
 "
 
-PV = "3.5.2"
-SRCREV = "2a9b0e63044640a395b332620f55a31b0468c055"
+PV = "3.5.3"
+SRCREV = "e2d7b8950b9dc68600c9b4ff6ed0496ffd4d6abc"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "cmake-native"
