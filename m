Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10286.1797657108933762014
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lgXMVVFj;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so3382216eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657108; x=1798261908; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPWQjo5cuJuG23fg38g5Bt8ZRsa1tGEnLrX53ATANhk=;
        b=lgXMVVFj0dxk1WCrw19JVvgcoAIrTfcYIr33Q9IluJKol2b9n61xWycCfkBFAcQZ+c
         WwMd8D/N3EIMBliUvaGniMAF12kYXcMBtLV8G0f+Athw/T/VniXFqmaAhGOCD3AVVUzD
         cCiFly8LLQ2Rg6s9U9JpMjVDivahJhuYRWUDwfbXblS1L5fMbDrLwFo3Y32pOi4OSWth
         Z3BwR0uXXljbylNG6GV4oUXk3DHW++Ya7Sj1rXqJYPTxhEW66Q736qEJgKTtEWxaoVZQ
         gwiB2KPxmGRYi2S9CBIfgdfzXzGbEX/NpPTw9LYohWMY4YDNPdfA82WJ+Zeh3ln/bt7z
         aijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657108; x=1798261908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPWQjo5cuJuG23fg38g5Bt8ZRsa1tGEnLrX53ATANhk=;
        b=pTidd+pVEEn9zcUgrPlXxw5wOxf9yAE48c5NkBBxEDOACZyCu7S75C2j7wym6d82xF
         RWbN7jZxLOwxYId8UFGwbMsrt/SKyIR0/GVtzPyDxMb5lwSF5Az0XmX6pElUqpXYx53J
         WHykrMAU1uV/3zAXctFEB2OIHWk6y533U70js3B5hU9lH9E0JjX1wuIlzLAPdcE/n3xA
         x7wfBwH5Ofh0E7J9Ao+uCrqKbQtL+MhHQW/dOx7SqJzh3JNfq6EFs546TkzXuxyq73gD
         kb77w/LNHF5XAmr6xpzcas99RDffPQB0aUB3V9ZL8EkMPlMRl1JXKr3JpVl8r+Y736OP
         l5AQ==
X-Gm-Message-State: AB4q+uGm0E+FMTh/gGb+bEfFPjEn9iFFdwChm6fJNlyT4OAewXuXSRn+
	7RRghTFIai/naieUi6N6wnD7zyRaKOXqciUhZIgI0gnu71SdgciXglnPAIopO95u9+o=
X-Gm-Gg: AZFdTZeT2AtkKKfHcZHd+62ajNrr/VemVlx4MAS0dhTTiZPb6c+AIMU/pFrxHLuuZWK
	JVAI4oXGmt03qai5VwZVzYP4i56bXzAaFTTYDU4nLCUZ7WBAj15xyAD/h6KYww0ogxqqs9bm3PG
	m6ZXAaJhRvm73kduomallvDNSKI5ehUQPkMW7xSxHr0fJwRkwqCcW+Wx/OQ1alnbdJa0P2cKLOD
	ezDv9G0wDne1Y0x6knEjPVRxwatXh9Y5TvVQVW+IT/CTZxK66Ip/Uu4YT1zbjg5wYfChB3OWKfe
	saE2lStMXy9QxpGekkVtKht7ipTqPehSU3WnP+KJ/gahMdNTa3A0+Q9ASn1zpWFoSjExKwfrv+k
	2Uhsi7qxP/4X3CRyEyFEWUZnWz75CZ6XpkHiaPx0iYWWW0cktnav6fQkJXvoYZwOeH87dXLiSuY
	OcjBirY5gVnMjzMiefTySjqgGAHn8pKO47cKAcGUpyZPuAjGs3DUFo/NWO7YDs6kHqVg++3R/Y8
	9VlANCtLaGJ+7qpy3xtGLKuzA50h7uO8UKLu47YNdiYCkaWrKD8w57ma2uHbkq+wlKyWLDB156U
	e4dy631v5qKTPTbNDY6NT2q/kSj7M3DvJ+MN2lcDak9dhGi8DxKVLjv4eBTWODMpcxcg9gTsqH2
	GqhQCmOZaxybXX+YWum/BCeKPIB84yQQPTuFAwD0IjqicaogRtK6pKXk+xeY1kGm0DvLFq+ImXv
	puw7E9jRg7oDqA12+KTpcWDkU+7ueQyAE5zriFXg/84LFx2WkvZOIz+hUaLqoGTcbk9h4MARmuD
	m4SE1zA5rxTL9eNDcldFF+E5jLQxXBJIYxMuVQd5ZS5KejCT/svv9futmIn1nafm0dcvUadKN7b
	YDEmXu7nQv0FZCawQMQWZ3my2Q==
X-Received: by 2002:a05:7300:114c:20b0:389:d38e:935 with SMTP id 5a478bee46e88-38a9a3c373amr745231eec.29.1797657108334;
        Fri, 18 Dec 2026 21:11:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/32] python3-fastapi: Upgrade 0.168.1 -> 0.168.2
Date: Fri, 18 Dec 2026 21:11:14 -0800
Message-ID: <20261219051144.75146-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134669
Content-Type: text/plain; charset="utf-8"

Include FastAPI Cloud and Pydantic skills when available; docs and
translation updates.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.168.1.bb => python3-fastapi_0.168.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.1.bb => python3-fastapi_0.168.2.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb
index 4ec9e6c05d..f85d7f13f0 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.168.1.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "d1fb01eb0cd91bb28f9363dd7b5f836e51d38df9d03361fe936d968354cb3d28"
+SRC_URI[sha256sum] = "dd88e50ac4a628d3a999bcd7ae8f466a222afb1934ec9fea9387dbe846abfe75"
 
 SRC_URI += "file://run-ptest \
             file://0001-tests-Accept-timeout_millis-in-LogRecordProcessor.shutdown.patch \
