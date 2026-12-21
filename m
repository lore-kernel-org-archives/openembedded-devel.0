Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53143.1797869140184145860
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:05:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=JTQaJ0xe;
 spf=pass (domain: konsulko.com, ip: 209.85.128.43, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3334555e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797869139; x=1798473939; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9HcWT3wAwhZukHtK3IY1KUrOHymVezNEUI3R67WxAf4=;
        b=JTQaJ0xehDZ6vF4fkXlmGjGEDehmBKG1z0mM6aqCK1eYnVZLO78QKltXXwOa2sPXac
         f/WqI6KL47U9R49blXrXcUFn/fIyd98+E1oJBYvwqGvLonOUFT29j19RXvI/dQLEdeYL
         PmRqv90oU/Dzwbh2gD3pLgOEuMaQb+3U7R+pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869139; x=1798473939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9HcWT3wAwhZukHtK3IY1KUrOHymVezNEUI3R67WxAf4=;
        b=S1VWTyDQuP+k0VkM/HB4zv2Q4A6z8jEAMav2ix67gojDpBoa9pVygv3tj48jUI1y48
         yziA+237/AoPkBj+n0Aci57ZKoF81jtfXqb0T5lH0KCN9smS3QqnHb2qQ0IyhFUmqD+P
         vv/kEIlgQpoWQt0Kaawi97bLGo6CtJA+gnGESExYwFXekoAvvPsYwUv3ybYeP01IpcI+
         xTgW23nRjfcCX4758RFcWttUEnSq6QEAMQlwS1Pdx7UWlM46Vv17letVBW7hP9jwGOB+
         ARpJ2ZKfFl9jhJKalzvPKfEBtLQ3QYrL36lr0qKYEN7TtffbRRhhm0aClYbR38y5KJ7V
         1isg==
X-Gm-Message-State: AB4q+uFkUA5F1FLlHYOdqWFizxPFQqZt8V0sMQLL5jTHApb1In6VQqw0
	RrAex85cQP8vRfKhHh4r0BG+7do9Bq75GWf0ITlBduM/EmAeQDbnqnBqNSG6FDSFS+6yo6mtzYZ
	vedIXdxI=
X-Gm-Gg: AZFdTZcR5vVz6yCfCg8Xg/4aXPkVI/3GfiT1RR6OUySwbAO+KbAMvOfw7obIeYKblbR
	lqsxy+BT6ttaMvnu7X5HqYYYQaTn2lFl2gpMxS3f2umVC7DJUR3vLED6qDBQw21nKBlVcSrkMVD
	5gaiOYP+0sxHuoPnaIcnRfTTrWkTAbF+VshS2LiKEJBNTFD96K7q2ExbEd8cq2mZEDDuUvl/srZ
	XPhhe3Vc40Ushb5XfIPMN1KJe1RZj1ZjLyRkZbvJS4N+RngQ98uTnaz5eT7e0L/A7b/TKi+2epv
	2N7Z7Mj0lzIdVfihcJDYV3vSLG27649ZGIwU66Xl0E1iApKqNihjlby4/ozVC+671e+Ci+0PpKR
	iAE9XWu4UamFSWoiihl2gqeWPCz580+fKcEXizgRJfOcl/fXUkt4YtAPOQUlGeDBW5DFJH4/Cd2
	OaZT7JKZkTaPQ1ZLJUIhtqZat8beyHVUWOKeFzqCQc48dQO2jrdScEPgu30o7skDf48TQRlQi+g
	QFGprGCRdBQaxtsAIKcySeoeyoYomiqO06MP0iMzEXnThc9+n0LsjjDGTsbpliivX4mNF5wrxNr
	btQettnxSuyHART/OXnyLPeszdQPZ56IIvytnNoi37QtPeVHC/yDRrX0QmLVlL+pcV4PsJ32FJ+
	CYsNHpSLjdlcIBTeJtc8r5xqtc4eFvavV6ebPH0dRMKSTyJKZzRjuH9tTTlMV
X-Received: by 2002:a05:600c:4445:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcce218cdmr10807835e9.3.1797869138423;
        Mon, 21 Dec 2026 08:05:38 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm206619275e9.3.2026.12.21.08.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:37 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 6/6] sip: Upgrade 6.17.4 -> 6.17.5
Date: Mon, 21 Dec 2026 18:05:31 +0200
Message-ID: <20261221160531.164329-6-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221160531.164329-1-leon.anavi@konsulko.com>
References: <20261221160531.164329-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:05:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134789
Content-Type: text/plain; charset="utf-8"

Upgrade to release 6.17.5:

Bug fixes:

Fixed a regression in v6.17.4 that cause bad code to be generated
for classes with non-public dtors.

Testing:

- Added the cfg_no_protected_is_private attribute to build test
  modules with the --no-protected-is-private option.
- The GitHub Windows CI is disabled because of an unexplained
  problem with pytest running the whole suite.

This work was sponsored by GOVCERT.LU.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 meta-oe/recipes-devtools/sip/{sip_6.17.4.bb => sip_6.17.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/sip/{sip_6.17.4.bb => sip_6.17.5.bb} (87%)

diff --git a/meta-oe/recipes-devtools/sip/sip_6.17.4.bb b/meta-oe/recipes-devtools/sip/sip_6.17.5.bb
similarity index 87%
rename from meta-oe/recipes-devtools/sip/sip_6.17.4.bb
rename to meta-oe/recipes-devtools/sip/sip_6.17.5.bb
index f9d459a548..724e5a1977 100644
--- a/meta-oe/recipes-devtools/sip/sip_6.17.4.bb
+++ b/meta-oe/recipes-devtools/sip/sip_6.17.5.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=236276327275fdb261636fb40b18d88d"
 
 inherit pypi python_setuptools_build_meta python3native
 
-SRC_URI[sha256sum] = "a184c7d01adc6de0bccb50278b604e1ad45c22a6c0493f2b516d8e847e6732a9"
+SRC_URI[sha256sum] = "e42d39775fd05784131ddf25d90da4aa327088ee7a202320337926357baa3753"
 
 DEPENDS += "python3-setuptools-scm-native"
 
-- 
2.47.3

