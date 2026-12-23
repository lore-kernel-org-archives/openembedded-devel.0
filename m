Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3912.1797998923109303220
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QSe+62jz;
 spf=pass (domain: gmail.com, ip: 209.85.214.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f743644693so9401535ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998922; x=1798603722; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b717C11YM1W/ZA4XGsulOr7KgL1P5VbRIhpRYjTi7No=;
        b=QSe+62jzfh+m7LE0dy7wLJON2KrJ7Ur3Av0vckanWwO44X1132ti4W+tCe+ffeVXo4
         zvosFmaRNvsk21PgL2hcEqnbfUK/UDFxX/HvIugf47muRunga78Z/1ik/WIAC2dc4Ifq
         OD/tp5GDaY+OHKhN4tFD1YbWYp78YR5k+dppdSxddoQVoXYRkyRUeTKlr4V/Ylr9CQSW
         gq9BEb9yqP9+ww2bSIRNP0Zk1r1qdh15+//dqLtwLtPbo6zYj9/1UMSBhmvWikSXxZGU
         aBOT3WB+jVakEL/d48GvelMJ3HZ7M4EWdjclcu4rCvpuhY5kxDjBB/pgE/UGVlR5RJHR
         CBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998922; x=1798603722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b717C11YM1W/ZA4XGsulOr7KgL1P5VbRIhpRYjTi7No=;
        b=MlJB5RoR6BpU2PWtih8/gw/CtRrxxDMW7LEIjSgBOQpfosq3myF+UjnGhWb3iQGwxm
         ijMe7ohryHXxyur/G1KBmsUhHTR+LTM0WrFDr3dCbuORm+CfjGslptyGy+Rq3oGMkyfx
         +8MtcMyKg0WnY3FZt+IZ1lc5u46SHAFcTgqSil6h6p30IAbfhd340+EcD443NpdY+lsy
         Guq1xNnEDsAR92BDzRIvT9A0joyKpl58ukQgo6ZKilwwbUu5ASEMjNAaYeCBAUT/X37r
         gAWU3ztpLYZCDtrG+2ILkiMiXaLDfb+zkU5GdOcP0wg5LRSYqvU244QkMGDP+2EoAbSK
         93EA==
X-Gm-Message-State: AB4q+uE0AtvQcYxLHJTfdoR+NrCt5ykAg+IjaJ+W1xfYj6Iu51HS8uoR
	Ckxxn375tUa8MQ9C2ZKdr4HIZsSdozf2oROOqExTsaVzeDgI/cZ+NC6OYD9sew==
X-Gm-Gg: AZFdTZckkoETanB1ayqycM4PCQQahG++HWIba4Ob7fxEfdgc3HuPFwHGKKAD7+Jlx8U
	e7/mMHfQQQos69x8HApFCR+AfQ6RvrBFC5sdC5T1iZZo79QRNcGw+j47J3kSu8cAET/QnrhspLp
	p9LiFSIOzxFANe0sPFg0nCT8yEcMosb9ZvjPd/b9tvOKqtE5mif7nO9fwBEnpkalRDxDZvBDWeY
	JmkcbxhGIi02w+iINc5JHTDC3s0CZSzCTpHVljyYKygdcuDzKj1aJ1Ump1oaC7mZaBvP7n8HzZs
	oCsl5A0/q56JCrsst/lrKElZOgLvfWPmH21OePPGn9lifGq9yLtWlpRosDKEKRl2Nj89p7xoChd
	4DvVSj20cYIPEEHDW0XjHYiZBQdNn+CYlkyTKJwqDjU4E5RKgfAED7HPnM+TPtsFZYRBfXI5E90
	Wt9kD41zwwcC1vbuv3Ss0oRcSvtMqVNLYVX6NEHu3x+IfRS3mrcY/MUe4HE72Rnd6Y7qCllxkbz
	2PH/FPqZBCqwMgJKyo+XiU2edSw42gz8Worfd7inAKtaUouQNDAau6VoHdw8bkO9rI1M4MQ3dbs
	t6ZYTU60Z8cUPY8K1C5u5EXBZ32yD6xwnUGY4q5d8VjLGsu+2eOTxRwpjPVClTjqpJ0DswyJKPW
	29XQMZSu+gMa9iO98QvZx1E4KQ4XFEnXn9esKz/vp024lbQ==
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id d9443c01a7336-2f77237335dmr39747265ad.52.1797998922532;
        Tue, 22 Dec 2026 20:08:42 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 21/39] python3-eventlet: Upgrade 0.41.3 -> 0.41.4
Date: Wed, 23 Dec 2026 17:07:15 +1300
Message-ID: <20261223040733.814184-21-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134914
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

greendns resolves hosts-file aliases with AI_CANONNAME and imports the
real trio before greening dnspython.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 135c7fcd1055041e8a0ff798ac59a4c6affc4c87)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-eventlet_0.41.3.bb => python3-eventlet_0.41.4.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb b/meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
rename to meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
index cc003096d0..3bd23ca6e1 100644
--- a/meta-python/recipes-devtools/python/python3-eventlet_0.41.3.bb
+++ b/meta-python/recipes-devtools/python/python3-eventlet_0.41.4.bb
@@ -5,7 +5,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=56472ad6de4caf50e05332a34b66e778"
 
 SRC_URI += "file://d19ad6cc086684ee74db250f5fd35227c98e678a.patch"
-SRC_URI[sha256sum] = "66d1883f276e94d040d007e99d7085e6aa5f2738c5b8783d165a137050dc8fb6"
+SRC_URI[sha256sum] = "8921bea095741145b8a075e0d1ea3395b9518512926256a41ea0cb60bd57f73b"
 
 CVE_PRODUCT = "eventlet"
 
