Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3895.1797998892281637954
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Pw1t7vqv;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7656669f6so8941465ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998892; x=1798603692; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yMQ4vt1pFmrckBjZZQDi24rfziz5Cj2CL85Nfmwl8A=;
        b=Pw1t7vqvfJNSCwrpuR1JTWqlH0SZb6WsXqeau4OnMKQXxTvEvp5Amq0mzqXE+lbWLd
         epHx72joSDl1L/tVjVzBvQhGLlTl1nX1ZjIuzejCAnHGxFaj8tsphwCZUiFAmzmmbNOO
         Pwfs5N5GLyrp3wqkZHBwqrkch4ZhIvKKyyolkIZ7eGbsWzTR97h2OycqQbWezBCS/RMA
         l1LB1zP39448m81r1hJt75UoDpY80Fny3SVaCKEn8LUkMW7SQ6yW2MqNqxwx2+NxKc2i
         mrS3N87etW9mJAhhvWU97/EicyPTvsIcKxReZrS6oNWvilew820iRkiGc2tGE5NLjaLo
         7RuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998892; x=1798603692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9yMQ4vt1pFmrckBjZZQDi24rfziz5Cj2CL85Nfmwl8A=;
        b=DSwmbpcGNrw/qmuj8MuD0X3aSV9iKAtVNJf+tFi+1WYeMK2G0KFrDLPnWNFRRJaOyp
         eNT+h4Lcp2owtVto8yxDTgjeH08JtLuk/IvIC4xt4+wyuGAChzWC8GiaIFzJk48MpbBW
         maopUbS47WhLUmG+YNNoUt+gKmH3pHf2gy4ELInvR2gD3z/KWWFU1xpLQUw9hOkXOerm
         8OiNmKIAGYpDFCP/pwL4wGyA0aDTWyDv2wDnrUpRoojoW0NIYrTr6cY9h5VRtgqrUnmt
         8WaGtv+a2QPjm5IL/ZF8UiVxO/UtwDikgaN4qyUhpT7WuBBypjq3Wh7DYDw4LSLIWFio
         ueww==
X-Gm-Message-State: AB4q+uEvJiD6ZFn9lVNKuN8oZgVFlwKq/veEOFv5iF7CbEmJTBG9IQfq
	2oSChnhT3NltnUZkQGUhvQXxBGl8JhzhxRLJhkiPzxVUwS30450ZqZ3G5qRaBA==
X-Gm-Gg: AZFdTZd7GlQP2ePf7xFYQwKAbwiiePSmZuUyoYDW0vCsKNwF+x04UmUdLSxENu5wU8R
	pdokICFRt1ylrPBj1+XQw52ibm5uVrZA+lvfm2fAduBbKgx+d/SRGFh8ac/wNUC0UYxK17X4MM/
	yg5DE9t6YdqfXi8eX99VtWtl+zJ9JmtWrOb42wh+PnnP/sBUL5c1BVIQwEOnjcbXqlSPAZ4TCiy
	lz5pHg8YwSs/2+ktp4E1dNOWZ+VvAg6tkhzAvYMXmPllId6bmBvuILLut4hsq669PiiWhiX3qYM
	o90ThJhggEjJh2nA2/1YZmZK5oPwSZCqubmqd2w6yttsIEBPPK6A4Wdc4Z09tuJkY4AcCqu/iBt
	lZaSAGbpDVxWGxI8lPzDw6TM6uKsCupkCbKxZiKWVp5/NJyLBq+/A93XrM4w/ORgNXJgh4/Zfd9
	NFoMjbBnFzY8kxNoDu7fHiDJBOjdFNaCe8tc5iANGmiKU0bzCQ0ravTMLLfVILKgiUws6Q4Y4mk
	FG3bm2K9yA62penS1o5mXUltu3mTywCqhSF9udcDQ3SaNm8xqSlmrXsclL0OYMVIZqTtdQK1teT
	RP0zN2kPaHwgafHo8rvGhd2bkhFLKEcTGEZvpRDbvNmsehimYq7vfXh/MuN4D0ZPRkwq+fWoPxs
	dOEB6td/24FfizsmoMHhGZDenTNUHkR8HKlrNq9kQe37H2r5y1xoqMtOeQ9vKq3Vvd5c=
X-Received: by 2002:a17:902:f650:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f7723a532bmr33263265ad.50.1797998891619;
        Tue, 22 Dec 2026 20:08:11 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:11 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Prasanth R <ragaprasanth@gmail.com>,
	Prasanth R <prasanth.r@lineo.co.jp>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 11/39] exiv2: upgrade 0.28.8 -> 0.28.9
Date: Wed, 23 Dec 2026 17:07:05 +1300
Message-ID: <20261223040733.814184-11-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134904
Content-Type: text/plain; charset="utf-8"

From: Prasanth R <ragaprasanth@gmail.com>

Bug fix release.

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 81945626d2f315d9901cc93ed98612fb75154ee9)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/exiv2/{exiv2_0.28.8.bb => exiv2_0.28.9.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/exiv2/{exiv2_0.28.8.bb => exiv2_0.28.9.bb} (96%)

diff --git a/meta-oe/recipes-support/exiv2/exiv2_0.28.8.bb b/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
similarity index 96%
rename from meta-oe/recipes-support/exiv2/exiv2_0.28.8.bb
rename to meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
index 9369daa805..e2387eaeca 100644
--- a/meta-oe/recipes-support/exiv2/exiv2_0.28.8.bb
+++ b/meta-oe/recipes-support/exiv2/exiv2_0.28.9.bb
@@ -9,7 +9,7 @@ SRC_URI = "git://github.com/Exiv2/exiv2.git;protocol=https;branch=0.28.x;tag=v${
            file://0001-Use-automake-output-for-tests.patch \
            file://0001-Allow-test-data-path-configuration.patch \
            "
-SRCREV = "2cd987a731236037b6b78cbff897d08685a8ef49"
+SRCREV = "b0859fc61fea5dedfc898aece6b15893ddf4314e"
 
 inherit cmake gettext ptest
 
