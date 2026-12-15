Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6885.1797372293755447512
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jLaTxBe0;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so802958f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372292; x=1797977092; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgqXqmcAZ17YQPHKCRqr2n0XP1A2QbYJsw/T1s8Fg0w=;
        b=jLaTxBe0mK6hLwM664EnHsq7dpJ5D7NezH3hJENI3gUQPFwlHLIRtb1Yd2rCMC5GEL
         mhwsjeD2QmUBphwIelW7XilzanXwx0TK/u8H2Qb516EEzDIzjXTmBl5q+d4kCxDCBIAk
         o/okJ1F+hBMyVJRFzS2Kzhw2f+lS9EvXOQr94=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372292; x=1797977092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgqXqmcAZ17YQPHKCRqr2n0XP1A2QbYJsw/T1s8Fg0w=;
        b=mUelUAfuzzmiWuLRcd3FvQNNQaAKNfcn3kmcfuOlQuBl0erdUxG5azAcq+OjECI307
         1fyOs0/7Q1upO2LBDlFmbaXzMVcnEv30Mvlq8Dscw6tN+knTZmPoZjc5veM3AOtwu6VB
         VvbTtWSCjaT4yVd+t7ZYBh8wanZmg78h5LJswcylFEvv/g4sXZr7+NCjCfbhm4bz3aKj
         ULzHLYq6sNkZgoqAXln+OlgreKH3SZr/yYMxnJUCvxdrYpL2WTCq44NIKHg00sp2vrli
         cXU2yllA+Qpscdetvu75kwmILP1q7WQF5RV6lxmxgZRKfl4X4wnNoGkcS59OP/nYl0F7
         VyWQ==
X-Gm-Message-State: AB4q+uGyNobQhlmVeoa1p0/RBysJzkwt1KDAoEUJlVZHQu3Co0c8h4l+
	E3SGQeoWzIoPhj5ZwrL7JlkRZ3r1kwjTVXejzY9UnF0Lmec4SxBCxdLSCY9AUorI3u+dlIav7SA
	eEc4F
X-Gm-Gg: AZFdTZdhlr9Rf+LHjSHk/D0+VICz+BC6gUVfHo8uu26AciyyJbJMEkrR/jUCnOAuL60
	UnWPSX8TGP80Q4K2XjyU+P06l9WNK1guHwXFrB+6qqe7bt/Wv2ndwBFxAhLsV/ntQDOPWwbQFBZ
	5FOK6+1E9nkxsu6F1cR6aEGAgqquLxaKxUl96uxHKin1pjQPJRuoT/6DvFiUen/NK+jCjX8bvpu
	M/MeiASbipAsol6NDBi7lDoOx97FTEQauOTNF7547qb5im+P15nKH34hdqic8oztXdGmqiahpCn
	/X1pxvwmIaMkJy0pXWZjvr0GxDvzV5xPxqWC6/gJCFJl5v/MrAJ8o9NwtXjn4h1kxIdnRHnGIRw
	ey0+oDf2pTgxWWAOUi6+vstz/LhWHAW5ooT8FmZUSxr59pLw5EzjIZxz0lRMeex1NIAZjEoHCh0
	NPTLWw4WuA77VatIpdx7xQpyW9u5qdr+5/mvl9fP23tj5v1l+C3fGVD9C25SBXA3jW9n1SO1SP8
	T7XKR2mjuoO1PI98YUjWf5I2hKodDGjPzAYOviB9wglRljTDlZwIVkqpXkn6Z4Uk4zq5eRr8oce
	85iwRArO9FQT6pGpttfAj23lGfOO0CEFTZHT5SlhHI1lVlfYtDtTOapuEyU47EBoJKfDA4dd585
	ueZxpNuvjrfoB/FkCUNup9Uj9u7mFnoiiEyBDXVFuSTTmIa+B+1GzLSheCKYC6DEoLZGorP6irv
	Y=
X-Received: by 2002:a05:6000:2013:b0:4e9:94b2:7bee with SMTP id ffacd0b85a97d-4ea5cbc9a3fmr960221f8f.48.1797372292392;
        Tue, 15 Dec 2026 14:04:52 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:52 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 11/21] python3-opentelemetry-sdk: Upgrade 1.45.2 -> 1.46.1
Date: Wed, 16 Dec 2026 00:04:27 +0200
Message-ID: <20261215220437.827542-11-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134497
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.46.1:

Fixed:

- opentelemetry-api, opentelemetry-sdk: allow the optional
  arguments of get_loggerto be passed positionally again

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...emetry-sdk_1.45.2.bb => python3-opentelemetry-sdk_1.46.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-sdk_1.45.2.bb => python3-opentelemetry-sdk_1.46.1.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb
index 2cb352052d..670940556a 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.46.1.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "7eec4de13dd21ff3a1670dcb0e02079e692736f94d733dfdce5af461d884248d"
+SRC_URI[sha256sum] = "11de3f580ca275c8b7e57429c74edb5cea129f5d23222055380be67a683940ce"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

