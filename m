Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11803.1796296516392745435
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SMp2DwlX;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02ee04378so110695055ad.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296516; x=1796901316; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AVigpZ5zgYhKVlgZnRPy9Lp7NMPCajfsyjSsMQg+AIU=;
        b=SMp2DwlX221t43VPqwcRlqdmwUDojlktjz1co/V70pQinTUxxzEepeaCFru5MduGLK
         1zx6m7/cus+nvKWfoNdlPFozJI2A/pffvfebwrzsOCL4xfcbyem4NkNREVpmF2pfyzQe
         le1SnPOQFt+H0LX9Stx2I8q59d1gSQAdCOuAiEPwYz1JHlsWRNEQIhgyHlugFEBXAKha
         Y31WMY0pg509415f02pfy9v04W3LkcuNZOTCITVL/C6NZ/izbGQ1N+DLwtpuKwsMzTo1
         hjkZrbZuZvc2d1GCCTl7Y4WsYnMFjAszKiusnW2RmV0HbUeYYFKTuq5mHMPphjYATwOW
         emsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296516; x=1796901316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AVigpZ5zgYhKVlgZnRPy9Lp7NMPCajfsyjSsMQg+AIU=;
        b=pOoTDz4lEtXzIlWd64Voc55Lr0ras4x8qEpCQmmLNEeI45ztp0FvtOU5o7eqpQEXU4
         ju0xUQVekguRx8Zn9e0cU1c04abISbiG6ly5xgpurdFUusG8PXfX+8rJ9LiuJI7/Sqxf
         EM5ZQFV+x/PpTtg5eC4oUXSlX9w4F4dhffJ2kUHbZYiUrk9ar0GhdEcl+OBYW5k/SWMq
         b0LxHgZX3WDxxe0HOW+vGjtx3pq1qThTJB51CZNXPS2AvvgRRgRnwKA7/Kka/G1lrlK9
         KyTL664gE8zyPs2dkTMOlvxZymn1qMrmXbT9DJUQhBltfAHMrji0UK8ziH13Co8vDyD+
         fqKg==
X-Gm-Message-State: APuU4Z9o55zlQTJh9XbXtoMZspymRSlbzloqXUYKgUj8Bq1RFE+9500r
	/8W6druwbqw6a8E/bQHVtTnMC9OKNiTXJbJRe41gjX9/XuRnNDjICFpdp4LlgUtL
X-Gm-Gg: AZFdTZc65tRJuNqAy835CRZh8kCNwl/ISkGXs3DPyMBw19l8Ee8Q1823jmoer35aODY
	xYhUHC3gyMssSCRCOtS0usBgWl2d44lpO5eUonu9DhXhIwRKK1Zu0UC3h0xgaxxkIGkuDCZtQj/
	bzxLM0/utWnbaf9EsttTIn8s3rzeE1GAjfz0rqr0ktlkBdbckvGicIetJpIDVJDAfdp03sanCLf
	4fYoNJlS4O2A80H/BXe9RUSINX4kJ5JrUxhOqnjayj9wHoDejJf7i+dvr5H8GB/u8AUJ7XTpWoh
	KAraZWXgmATnQienZfWfeZbXCsjzM0CRxBLLF8wXMObYfkd8geCrqXTO24TS6RF7vQ26mZ+Nb+2
	dceskdCuiGF0yt9+kKxPjk6xb7zYluRJmcr5TOVIqehyBz/vMrZVbo1C8UqgErf+fAwslztxi1Z
	YbdwvAHUJVgZ4WDiYqtf9iJdzL3up2ggWLsNJgrmf6hsTxMz6qmx7V1mkdYNwri+MStaexHPx/C
	D5UcxAd8CGvA8/eAYj83ijVo7l9FWi0u5NaeBV25kwWLbdA9Y3jEId8lTu8YSesyVPnC7Q+SSqE
	V/s5cB9YcKi3YkgUIXLwvx4couqA8gHYmdOirRm6mOO/rudY2vaIqkIHpX1qQNZ2xm1d6OQ41LB
	THr4A+9Wo145G1pSWuhr+Dh13Z1tKvEoHGEN2noxlddk=
X-Received: by 2002:a17:90b:4c4f:b0:3b1:ae88:5c31 with SMTP id 98e67ed59e1d1-3b41c959673mr45479034a91.43.1796296515755;
        Thu, 03 Dec 2026 03:15:15 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 19/95] weechat: upgrade 4.10.2 -> 4.10.4
Date: Fri,  4 Dec 2026 00:12:50 +1300
Message-ID: <20261203111406.4182597-19-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133909
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9fac58a0cb8dd38304f62b7bdcaedca8b9b42d85)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../weechat/{weechat_4.10.2.bb => weechat_4.10.4.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.2.bb => weechat_4.10.4.bb} (95%)

diff --git a/meta-networking/recipes-irc/weechat/weechat_4.10.2.bb b/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
similarity index 95%
rename from meta-networking/recipes-irc/weechat/weechat_4.10.2.bb
rename to meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
index 01565119e4..9d2b314ddd 100644
--- a/meta-networking/recipes-irc/weechat/weechat_4.10.2.bb
+++ b/meta-networking/recipes-irc/weechat/weechat_4.10.4.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib libgcrypt gnutls curl aspell zstd cjson gettext-native"
 
 SRC_URI = "https://weechat.org/files/src/weechat-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "6fcd05f350c808a4206d6951af36a9eec11b145b6a1a2a8a2b29dd3502e07022"
+SRC_URI[sha256sum] = "9b67a869330f34498f08dcab49edc1c54e9a8af136188d30d5ed1fb8257106da"
 
 inherit cmake pkgconfig python3targetconfig
 
