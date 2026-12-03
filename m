Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11642.1796296617059433927
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WMC0kaNx;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5249094a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296616; x=1796901416; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnKOlY+SMy/wuWFPpigUXnD7Po4Em93n0g32kt9ySrk=;
        b=WMC0kaNx0f7p/4zXpJLSu4z8NoT1uCklkRIfMjbxVarfrJI0IjRr8Gdf394l5V/paL
         qvMr1k9934IZHOcAFPeY2k+cW9fcu0lVSManMbA5Uo0qz3tdfK4JS3W3KWwYCxoT1mxh
         Kkw1qpyiWGONOCB/GgERLJWTHKnTwiXWaP9PVQKTqXAV9oS+4zDy0rYZtcjDOXlgE8cc
         PMFoPsuXX01A/NFtbuurVhm5axYLL/vhD4rExKE/BTEPP1xNEAza79CV+4EoCJrQJGYa
         MSgnPPNNDuBGg+L95KyGxE2nIYTAAYojc9n7vnbX/ZWZt8sd4QrseOhP4XtZH0CDq7g7
         8o/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296616; x=1796901416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnKOlY+SMy/wuWFPpigUXnD7Po4Em93n0g32kt9ySrk=;
        b=yLk9d/xPCCF5QEEXreGc7a3ot3Yhaq0X5AEiBQS8vzH4YxvtV89QP3BoFSz1jzLreV
         40bqaQAQvK48oZxavUujeCUS9hM+kYHIbcREZeIHPFu0OaaHQWJAZJF4IUlFMdi5YikT
         RZPi/eFwzYpeILojHWRTtKNK3+iWqAJ3p6qzh7IrcXDG23jAxLx6jVQqmvG4sb3wv9R1
         SQ6IfQXUR3lKlA/2VCe+t+vci/212lEJsKrumBVKMTSzKDlDIn44JJ/v79OFqLlO8l7B
         lW6B+9wFD2CaCg0Yi9dvZ6T1r5pNxVS4EYkM+NhB1KI4FyrUjGT39Iqt1Yrk/Sa2wcCg
         0sNw==
X-Gm-Message-State: APuU4Z/tjkPVF9XBMZwEKqmNlRWRG9wKlr24pfTw3NEUVj7UthNAEnPi
	X8HEGLnDEuS5VxWL0zljjmM8yif0gJH5QqcalVUhvJuyPwzeMZxi7REbvCxFWxTA
X-Gm-Gg: AZFdTZd7pVJjPrrqYuSxNhqzaEAJkAkU3G9daTunTEUjIES4BZ9GStDlNEK7Ner6MGn
	GiSQTZeK2oL5ZzfNIEC2CqydX+h31z7bM3th4e7ahnO0VqNLjRke25C6j6WkqVTThFvghATAwgt
	rrhFqEsnmGyri+WxNLY/1cGkaOWvSZoRwdyjj9Xmp89JwGWYg4HkZd6ekrul0c7c8S65tsM1z9m
	RHqDeYsojtWfx1RMyvauiHERqEMUoAbUxIvEGRa3o5ln1Rmjku6wk1zUsZM2k5DvoLVQHcfYmgk
	ELuar7IwmdT6WA68BtCR/8L3Rh55XkRStbt0qLb5t9JXstTAJC5yivrhKsYuAR8yIB+PmVkcARm
	bjjUFj2b5LUuo9aY4AzV8e3SYM47C/7AlLg86t6HJBuc/7ywY2b2Fk83IsBBnP/21msgxkfPkSc
	N2sRMZ+IKI/1o2nChGPZOtU2d9iBs3WmRKZ32EK8elheRY0zMtumyO4j6xTW6HPJm5Ogtz1jy/w
	gLz+jKCF3qLMCgDk1PX7sc58R7/IG4u3HA/MGpx+w2RZXpgZxPV6rnc8lwbfpJpEfA+XE2fQSf/
	Egt0k7fYF2jMDcjdZm0b/u+DiqltzwyWy5wM04B9SHX6iQdT9DsGmu2+thsaX/blPScCDi63Lix
	/QE8QYVZys507lXqqi5RxyA==
X-Received: by 2002:a17:90b:35c2:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b41c8e0c7emr37971965a91.18.1796296616224;
        Thu, 03 Dec 2026 03:16:56 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:55 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 50/95] python3-parse: Upgrade 1.22.2 -> 1.22.3
Date: Fri,  4 Dec 2026 00:13:21 +1300
Message-ID: <20261203111406.4182597-50-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133940
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.22.3:

- Preserve timezone offsets in strftime time-only results

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c575fa84a42864a0901c7bab8ab32214891a18bd)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-parse_1.22.2.bb => python3-parse_1.22.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-parse_1.22.2.bb => python3-parse_1.22.3.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-parse_1.22.2.bb b/meta-python/recipes-devtools/python/python3-parse_1.22.3.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-parse_1.22.2.bb
rename to meta-python/recipes-devtools/python/python3-parse_1.22.3.bb
index 75a9a7b9d5..430a4538a9 100644
--- a/meta-python/recipes-devtools/python/python3-parse_1.22.2.bb
+++ b/meta-python/recipes-devtools/python/python3-parse_1.22.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/r1chardj0n3s/parse"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=8ab458ad281b60e6f1b39b3feafbfc05"
 
-SRC_URI[sha256sum] = "8ff0b98202798b8cefa4f8fac06b670d6d00e5ec6ecbbacaf97ac0d0e93a54e6"
+SRC_URI[sha256sum] = "7e79bb39c72c3bf1613510fd5cdffe5baa9a7873892bef1d4566f1672c8a42f4"
 
 SRC_URI += " \
     file://run-ptest \
