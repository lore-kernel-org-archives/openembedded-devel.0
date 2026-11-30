Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.40493.1796066814617665477
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 11:26:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nUg7NfIP;
 spf=pass (domain: konsulko.com, ip: 209.85.128.45, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so69349245e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 11:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796066813; x=1796671613; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehmyAvXiSQ+MuWDA3CxzfOdLdH4Qp+cfyI0d7bfLNd8=;
        b=nUg7NfIPqWXcCaoVkkznvv7WIj/AtFarCxTEIB90R4rCpI4qXwsZC1al9N8BoRVZkR
         BHCpxBPo9/yzzPUN+pwjcGQGCkOs5S9R5Bg/wUWeu8JPPTGKE33BMjCLv8eYxax0vm0Z
         Hd3DXdXy+DPAGNm0Gjwk/KD/aUpBjPYS+U0DA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066813; x=1796671613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehmyAvXiSQ+MuWDA3CxzfOdLdH4Qp+cfyI0d7bfLNd8=;
        b=lqFslibajwq3IAGpFkfS/8g9SIBZAczvoKF7ndyj72byoS5Svs4X/GpxOH6tcSbEpp
         MZSNo2Xp1K3Mx+8/NM26svOZ/gc02Ldp14Q38RIUpic6WPYH+3lnWA7+K6HHktHfINRY
         l4hZ3T89JMVSZDZoAbASBMji7S9ApAyL1cvKqdqi23HaxBlqak87AxzAM1USEveK+3vW
         bdR6oDWZJugi387JiyH0L9bjrL4IhvYh/6wtAxJRxDciKB1GG2xaj0u9Ipco2fSrxEzu
         aAurBOE6AP9Sr+eksMi47Y9a3fiLgmtSd9DGKVtQtPT1DJ2uXghpM30BDJjDV+hvnAgN
         aWOA==
X-Gm-Message-State: APuU4Z9fRD5doNe8bKtIc1XXheHS9u0qRwEvwL6VJ9ADK0+P+q3FsI2r
	js+vhsY/iMuBJV32VysqKiE9cbB0QLxH9FqbRIRPOAW5Q8A4z0BefgEARoaxHG38ZkjX4TOaYDM
	yL9Tl
X-Gm-Gg: AZFdTZcC97fWIu96pJyNb9HVn6h88UA2G621oAv6I6CoIA6lWWRvV96Tima4CBvvYve
	4bo66BZp4QE74bJp+lyMd3FBMwKWCMJoq5s12hYWLnGifkLuasiS1xFLT9YMd6MLCwyTOYF8lhx
	A21dD04flb7jJJin+2bIXIqLykIBRcnSZni4PqonWf0QzRqMjNfk8HozqClhiaLU5wVf8otEsld
	JCGBVPCJfM15wR/bpCSRC9YSVKqsono8Ud5iDlVkMlTRwha6xHDlkm8Vz0mvDFfzrittMcsebBv
	M6mhHNscavq/kssF7Pc+D+jQ5MAkbbFYdnqig5r5EzNKY/VUvTRq+PA63+xxW/rRy5MTPiEe8Xd
	X4V4CM1H3oRe77Xa497lyXo4zi2REWGbYdSvRFrHyfL7CMXgVRQbcsJyMOFX2Q5eZ22dcw/SoBk
	kVuDEYYbcyzc+o+6uw6pLSwZg9NjZHwOVPDbRFZFZH3AeZ9XQXIYAypm6w05qdm7BzxP9PFNrF7
	m0ho3MjR/LtGt2t2JYYo8h9gzuzu86AD+a59zKjqcuttoVUhyEjSRdKR3L06JRoqKFhr4DY+qQV
	CZpKzoniSqVJgkB5Y63vDsX1LGswA2KwNy4cVxmCVS/trnB73j9EyHMOI8igeZfPgh97Kew2YZW
	x0fwBNXL4ytIVv1JJ35CzzAU1dUnVXuFtrmMCPQ3f0w3PruwBuyIAZQ==
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr39683665e9.1.1796066812530;
        Mon, 30 Nov 2026 11:26:52 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1017576645e9.12.2026.11.30.11.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:26:52 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 1/3] python3-cachetools: Upgrade 8.0.3 -> 8.0.4
Date: Mon, 30 Nov 2026 21:26:47 +0200
Message-ID: <20261130192649.2042324-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133590
Content-Type: text/plain; charset="utf-8"

Upgrade to release 8.0.4:

- Minor @cachedmethod error handling improvements
- Various documentation improvements
- Various unit test improvements

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...{python3-cachetools_8.0.3.bb => python3-cachetools_8.0.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cachetools_8.0.3.bb => python3-cachetools_8.0.4.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-cachetools_8.0.3.bb b/meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-cachetools_8.0.3.bb
rename to meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb
index bba8764786..480dfc8aa8 100644
--- a/meta-python/recipes-devtools/python/python3-cachetools_8.0.3.bb
+++ b/meta-python/recipes-devtools/python/python3-cachetools_8.0.4.bb
@@ -18,6 +18,6 @@ RDEPENDS:${PN} += " \
 	python3-math \
 "
 
-SRC_URI[sha256sum] = "79245d0d90464e29355f13658cd769e57d98ed06242d3c6fbd71796ca0938ef9"
+SRC_URI[sha256sum] = "ce520d6f857f34d792847328f1a55f567650c34f86be6a99ba720330f14b9abd"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

