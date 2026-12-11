Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7032.1796974410374207893
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=efRWoSf6;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1109233eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974410; x=1797579210; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1U2JZQKxYyqKL7HTdn5j/MJeNlO7/IobG/0Ed3t+saQ=;
        b=efRWoSf6AV2T/Q01rAR/1v4l4qbpoFX8EoqXgH6hDwVVdlItEwD8fiO0/Aj/tHSsNg
         ePxvuRU2K1yoVRXHdM/CW1jg92p7Jp9zwXl50YYblh76xQCECmwv9n5IcQj0ltC9zaEw
         XtDaDZVRuP7uJHcEsNmuVaHgLO6TfQAs8IuT9Ntu+d7usEXQ2jfjwkskDwuYEjec+MSA
         5/XP2XAJNRG7BgW1HK94DW63dcTH08fKFU816l2GGnZesO5PfxgyvHTrL/DeCr1XyXwG
         B9EUCHuPqQPIp0G2/nhQverOxq6icfrNjJarWjN6aEcON78X/9uYfUT3V9dud76n4+TA
         wDww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974410; x=1797579210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1U2JZQKxYyqKL7HTdn5j/MJeNlO7/IobG/0Ed3t+saQ=;
        b=hdfyf8AxIkEEIpE1gULqOGpAlKVjFh7qzFyMIPKm/KguuXh19jzQcFP0GYPvTn2Mch
         Jg01h3h04D1Lq5O8hJz7mwyWYiQmCQUKLHfCepNTV9Nfzwy2WLWC2bgl7XEQ994pCxSr
         f0YelFmXti7I8DP19jGuYE/1phkaosZvWmbw1a7Qnt9Hc5Rti1S5Nm5GnJXox8D0Akw0
         cha7bSD3Ph41v8w3WwIhvG/nM1zwLk3jQ6I0dDv6Ys57eZApDkTIazOEXgdZ0a7VQRTy
         701k79V3uCIctFym4S+h3/DC3jEWoIRaI3GRo4dfTeMu8sfDVrqZLQYvJiDCqpUB8f9H
         KYoA==
X-Gm-Message-State: AB4q+uGs4kgqFFDz1zqK60IjDEkNY/4qZQFm8mIi9A+0ZsxscS9hF90V
	uauZe9bZbtELo31Zq4ZZMxaYNyDj5XJ+Q54Rkssy1twFIJ1bHnDA6hxejEgRJLQHdynKXA==
X-Gm-Gg: AZFdTZdKmnoqglshunP7fpo4JR30ffpiL4Wlq0SSN/E2xzWrymsavVL6OVc0BaYcdQK
	Af1fWLltPmie8WpMeO0Eeahnh5WEE/9GxFu2O7WDezv0HCi2yO60Pn/sQkXYs4LwKK+yxVEPbMw
	tFmiaLzoxtrQzFH4djoe9pdU7Te8g6uNRRUJ2ZP9UHseS5oOk3L3Wl/VHEupyb16/xiwMtncSdS
	u1x5Yk+ma4TL5Yt6Tn2xLKrRmNRNtolebZIsf/tAKKkO9KOTLjFoYlasFiNh27MAhbD9i3QQAeX
	CPNPCqaOTD9hdM8keuoJykndRwAQGfxiCNuXg9hZUUVkhcdnMcK1VHPf5bn3UN4nalg/NquUM4a
	3qY6dofw+T3wVtU4gOmvqWVd9wIgZKs42iD6bpxnnkeLrxsqJIWuvIbznZXHTvuOFE9c2aePpEf
	Ri0NMxdUqxUIgaHt8Vf7Fv9RwInf11Qu2tMGnvhbnr/rL8h21gNFqJJj/zE0ZaqXGdsKgwbPo47
	N2rQXcy5X8cn+f7YtpZNIL1l15aOUN6p6NTdfubcT7BKkGj0UwfHMT2dmkuo5QWvPUD9waiTkT/
	hDTXKxDoc+O2EJn0CztbqkL6UwGfpDca6j/nVIFP3dxC1oh4ZqWEtKVJx0E3YynyuvdRSnkbl5d
	zPuzbHPPnSL2jA1Djhk6+AVpkaXXJi6amQHulcR1tteWCKm8jl+1ymXxhL7hfW8ZMetJWD4VMKg
	ZoTjfDRZiX8RVxGosS8WNR++oPqAUWDEuim0DkISO+Oszr9ItdCXrAAjERv7rcVaoGpPP9e7f3q
	7rWIBdHnjUZn/VbcFqO6o1tv4744kKxhT2AELw9jXk/7DpmfJ/mECUhYXOpw+o+0rOdoEPwhzvV
	urGxYP3m3jDF63saTdoPs+rikSxWq411wW0DfBTcYPiKkIg=
X-Received: by 2002:a05:693c:290e:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389e3652e27mr1488952eec.18.1796974409663;
        Thu, 10 Dec 2026 23:33:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/5] psqlodbc: Upgrade 18.00.0008 -> 18.00.0009
Date: Thu, 10 Dec 2026 23:33:22 -0800
Message-ID: <20261211073327.2956022-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
References: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134323
Content-Type: text/plain; charset="utf-8"

Security release, fixes:

- CVE-2026-149018: SQL injection through values the driver puts into SQL
  text
- CVE-2026-149020: positioned writes and catalog results go to another
  user's objects
- CVE-2026-149019: regressions in the fixes released in 18.00.0007 and
  18.00.0008

Also stores SQL_VARBINARY parameters for lo columns as large objects and
frees each table's statement in SC_set_SS_columnkey().

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../psqlodbc/{psqlodbc_18.00.0008.bb => psqlodbc_18.00.0009.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0008.bb => psqlodbc_18.00.0009.bb} (97%)

diff --git a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb
similarity index 97%
rename from meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb
rename to meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb
index 1905f2d812..075a59e5f7 100644
--- a/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0008.bb
+++ b/meta-oe/recipes-dbs/psqlodbc/psqlodbc_18.00.0009.bb
@@ -26,7 +26,7 @@ SRC_URI = "git://github.com/postgresql-interfaces/psqlodbc.git;protocol=https;br
            file://run-ptest \
            "
 
-SRCREV = "c9f8985d5e339a44caf07da68d353b8ad0e3ee6a"
+SRCREV = "cc1572048341f47224c5892101cf758e180f718a"
 PV_WITH_USCORE = "${@d.getVar('PV').replace('.', '_')}"
 UPSTREAM_CHECK_GITTAGREGEX = "^REL-(?P<pver>\d+(_\d+)+)$"
 
