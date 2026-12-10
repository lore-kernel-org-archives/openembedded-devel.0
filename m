Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13706.1796875489191680302
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yaYwtuvu;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so2642191eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875489; x=1797480289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FFPUT+R9iDTUzFyzu0NrqMut9nlnCr/vrpJ6brPT5U=;
        b=yaYwtuvuxLwiLKIfWswC9hsr5S+f+8LD9//RKlMlQn22vIx4I4Onh3UV1cxEKWJo+1
         Py2FqZYUuPYpU1jLvSu1JYFbwr5wJ7EtNo6P7oKG5wX8upsqs4TngLv7c/uWVjXil9q0
         f5i9u2Ic8UzE2uaoUtPwGmrxAF+WJynkh6/UEyCkU3l5AlYwyuizJajDZ2vwudTsrV7E
         sQ6HHBGEkztRtUWRpqbxztxZQRkrX5zx0lFucGeqS9UFHyjCykVMLAlD0f+V1Es7IBqB
         N0UkSY2Ahfke4yX7kRU0LUWqYImLGU0g7D0GgTSl6f8bbx0+umnEyYsODcK7VAvJetxl
         u84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875489; x=1797480289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FFPUT+R9iDTUzFyzu0NrqMut9nlnCr/vrpJ6brPT5U=;
        b=DEf8lOoCUSS52nhSrNVrgYrx6BWqSeJJ2k9I+U9xmcWBYGlpYbhj1uyjYhw5dhIje3
         yp41CqXhp1Gz93MAWOIs9UWVj41Mm15I8/i5RTUGUdKVEv1GDKXYz3X3VLrS98VfyqDm
         P7Yfsb5B87V6kNJShva37B4jVmhbXrHQgNEONW5U1DYK6kWTYcuhdsjHR7RuaUehABQA
         y/+s0an/Nf50Udx/HTL50wpDCl92MDqImRjzc/mH8eQNLbvKFcy7QXoEed+uOYpmFAR7
         s2u4cC1TkTgk/wTTAuBSDFP8kwgX3DIAVd2c1C/X16UtPMfDf0HPDEvLoJVrJpTYvA37
         YIIQ==
X-Gm-Message-State: AB4q+uHy2KMpyeeDOTqr0bLkeg64d/HvFVT34EXC59ex2W3Cu1xtiEjO
	PAaayiJhHtdDWLWKkKT1xiXJ3o2ez3uE5WqBzkUY9+2M+o5lVuwSFnlXbw5Tb+jsR2Zt8w==
X-Gm-Gg: AZFdTZebxMx5AtyQJcHEur8lznEnxg7Dz8Q0MBrNb/ViROnjGuZLO8HUd2ICxGrzII+
	I6b1iwqMhVQRKLwPnN0MXf0+r7F+czT94bYlOcixgtxpJb6JYjbAfPvDuPfZaykRZ1ifayaAzYl
	OFj8QS/a/f/29kE6LMWlKm/xVM1dDNzBBm/yngTo4eJGxmPjsDiI62S2phVsuG7VzGfX8lq5urk
	Y6E/Cq8jSKGNSc4SqOLX/iBJR+JZidcqCZnBDyBZo8bkaLYRKCVHzUx6jXnaWGZJeur9Azx1jv4
	Jzk1Z3ZQALuASB9cUK9Ul+gpSLlOTk9L/VyQWqWuQIvA0vbIqVb61BhM/BD7R9Aqoe5zLi+1S4S
	i2roXnypdpguD59NemjtL+mTNy96EiOo9kAoEvEkuv3GlUz+lP70F71hzhA29XuANJHMpKZZMF2
	4QLLfNRFsSGVKIdA98vlgAuv6OmweHs3Jo4DMksEaUXO1LlLI20tpz2V9VNql/cdDbral9tbUby
	/zM/WaFJDxuWHYEYhvhOOHzyMZ6CYw412akzKPtRNprhSL93/3DoWVyn5ZZXVp3PuumJFiUREh3
	BXro/idlbnK8swoyrMxnis3X3oozubyraBxwuOMiUHAC0ARPCMmctczcQ1Hv6kYOhxHYVe+0pUA
	iNpV5F7xugzSTsP0OTeUXIO0apbb0jt7J0OOZE/bB0Ogy4Ey/WXnLkwdLu9AdAoh9a1srWL5ZsT
	Y7sUIMu0HIPPvP9Pn9idmawPB/PlAgv+95SxjtJQDrO3gdUAOVjHlHGl9M6yONzt7QpyO4dzS9P
	8HoVqI68+LXUqB32wXR1E/PAuRklSp3eBSzxebXQB5uyrZ/6uX2KeGiduZTcSNNkxT94CdcJn1s
	palP7V3k6/aSM2x5lNc3z4yyag==
X-Received: by 2002:a05:7301:fd8c:b0:386:b494:864e with SMTP id 5a478bee46e88-389bc58f7demr4188456eec.15.1796875488564;
        Wed, 09 Dec 2026 20:04:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/12] python3-fastapi: Upgrade 0.165.2 -> 0.166.0
Date: Wed,  9 Dec 2026 20:04:35 -0800
Message-ID: <20261210040446.1701695-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134282
Content-Type: text/plain; charset="utf-8"

- add lifespan dependencies

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.165.2.bb => python3-fastapi_0.166.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.2.bb => python3-fastapi_0.166.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb
index 468256394d..f029bab27f 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "ffafd88c235d7b710f37f4192ad1cb66ec893ca58dc4af7df7d40914ea703f16"
+SRC_URI[sha256sum] = "187beb3fa5a749e0644fe90fd4b4cd9f0569e67dc04901b04da9a941a19c2db7"
 
 SRC_URI += "file://run-ptest"
 
