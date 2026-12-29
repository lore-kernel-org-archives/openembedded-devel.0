Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.648.1798569915702349471
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t5IVF9ej;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso9488256c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569915; x=1799174715; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RH7G9aHgozzBTuGJnQqG+R6ofvOzKPZ+BIWGinLz2UQ=;
        b=t5IVF9ej75QoD7NkjyPADTeVegTxpOM5ntdh10EeG8LSPz4Yi4K4Ogko64ONmKkc/2
         wjFg4FnZI1FGkrdFcWVAvEoEPTmt8nAgEGO2HciqRxXyyIZhYa1WWlafkgNw+GFCVBX/
         R8BGUKzfpWgbcUTO285kQXVxh6jRxNQYtQDc5epREjuaxelicanlinTs223vNlldazxa
         PLSvn19hCPrmAobdjlShtuw3bM+xMsrpVDPRGDMCoXDIoDbHOeE42LSV1xfST5hks6Lc
         CdaLmfFmO0x6mj8wZaAwlnFhmZSBATEn1nEnyHfvunxg2kGqrl+9aweo9pVFPU17EZMv
         V9Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569915; x=1799174715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RH7G9aHgozzBTuGJnQqG+R6ofvOzKPZ+BIWGinLz2UQ=;
        b=kwugfSL/ZA8VETJfutqHNZmy1T+/LTA293p513CEt+K7CmUK9KovDD40FEyzNO4B/S
         3VfbVkD+XWQejPkK01c/U3Ivz27eiP7hE0Q/zTQLFFq6FH007IspdfWVVH3CCs9hrWiF
         UVRMfj3uF+tugNoDQc29tCHoZd1rQ2fLGaBL4JRvKxwokJv0HhOUIlsEIBSdNFUobLkB
         ajvG2mIZiSMCdmw2JBx18r+fN6zrkTjlVBnTj7tC+yjDPfWtr+Hq5FRWY9QgdkY4Wsqj
         YOkt4IeE4mM5YZq457a9s+07AfQaUwGhMzLvyic8ynSZ6zfroQDnUM6dfUjL6J9Md+Tk
         i0Ew==
X-Gm-Message-State: AB4q+uE6rrtl1tcYJkDTClkVozuKjAe4g4di8NyxsCwtcfZzQvkYeHT1
	CDW6EL8rTknOY5ZZcE/jv+ahk1/3QaZOE3Jb81BapFwPrcDVp3uRfxTzs+jdqjw63wY=
X-Gm-Gg: AZFdTZfxCOW8+WTKVtxtHl7IE4Ja+8NGdOmWNzdIOgEOF4GdUmguXTVZkhW0KyLGoFR
	2IiinLP3TGKKAcRQl3QSyc6msNaFn7BHAn6LT/5dgDDcerpxdHxBG2KK1UBNVISZoHlW9PwlqCM
	ge4CFr3W+XSWem+aXdxIb0udP9IWK4gAIGgRatQ2z21/6kkwHBKwUZ1tjuV4vKwocQ9JuKqVifn
	3I/vNQp5ftaNUzVuPrfBR6egH6ECfA8N2YRKmYQpRQ0gqzZAKYip+nXqYZs7y2HOfQGkPIdcCka
	1uKWHDh8g7oDR1rssb7O3yB7KJING0qOm8JPPQoFmehztl09NX56kiALtgs8Uubp7ObADkCpKhJ
	8OJmISkV/rTrfueWxQeBhsjaxNpwsw1OnxE+wr41pb0vMT15y4+9da2XYGc4MRzKNXBtxOQ8vAV
	wrUpwv6H3L1q1uX+cAGiatQkOhVmkDlGOMRICkVSmJsn030FREYX5ZNlDDVEqGkYkk84b/wr9Vy
	u7aRXxJsVfaT1Kp/gnnT68+qM15kNEub8kyrcOPrfeOHzMuGISAyvdtGbJLTS/MzoQXHbxOiwp5
	u9YDuFjbqDbWsHgfth2n/MUmzdCKyq6PJnz+wJc5IE6dgfeNRO0jg28F0slU1wxW4D6pjMqmiE4
	j9eynd/nEp67yxM/AJpmjELM/FgV5eVy/2UnsWqymRTerrdHeRGp+6iTl9ZhkYdOHap5GIu/aRc
	BaftaD4LJuFwsl+/OWObmgP+1WI1NBi8P9RvnZziL+iTspal7W0T6DvSPAPtgOo8Y0A5l6cZKEQ
	hkxMya3nemicdCowIiQy9VIOwrUQ0dyL2Pz0gL5k9mZKGFB2EnnEZ0Pg3gcARnQOPrGP7eA2yTc
	yxW7rbyLKczhprZtxA==
X-Received: by 2002:a05:701a:cc01:20b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1c9b8c2a1b2mr24949477c88.22.1798569915103;
        Tue, 29 Dec 2026 10:45:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/9] python3-fastapi: Upgrade 0.169.0 -> 0.170.1
Date: Tue, 29 Dec 2026 10:45:04 -0800
Message-ID: <20261229184510.3644310-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135145
Content-Type: text/plain; charset="utf-8"

GET routes now also answer HEAD requests, so "HEAD" is listed in the Allow
header of 405 responses. Fixes the Content-Length of 205 responses and
uses the string validation of Pydantic for parameters and form fields.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.169.0.bb => python3-fastapi_0.170.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.169.0.bb => python3-fastapi_0.170.1.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb
index e88a5fffc0..e6cc1e9a01 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.169.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.170.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "570fb89e968688a9e7714eb7b193f9c6b069c6339f2bce15f6864c97bd40eb87"
+SRC_URI[sha256sum] = "b193cbcdd04fb9ceaab462039042ac651277c4bd9d03f9ad60b909f9c56607c9"
 
 SRC_URI += "file://run-ptest"
 
