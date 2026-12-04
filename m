Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3750.1796409174395155720
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DV9K8ISg;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so1669570c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409174; x=1797013974; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSXq0FCWAcliaTwJneSizUXyNxnTfu9HgcBZRiTYGM8=;
        b=DV9K8ISgGF3g5BLTJ+poEDapwcF4aCay5J1TR66HMvNic4rBYI74W9jY/GWcMRF0Mv
         OjTbTyPMDI91B+14y0UL9LY30rNy89y2gvquEvFSVxujOKUdpA6tudNbCAb8Z6or4YxY
         rwELptl/IEQFLTBF7ymXnRgrtoF+BzzlxmZtnu6xs2aeVJKi/Vucuic/9VEAOTpZ/vfF
         X8EYX0z9Jx9rS3vEniWGsEwDy9ZGGWkIWa7MfSWiyeFbqKhHl0MjIjj3DgPeM5CdQItB
         pr8eupIlxqMcGsr1OKbTipbppjwJpeWsu2gDhW0mxNA+GqpiQU2mBgkRElKRBqJz5zwz
         XMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409174; x=1797013974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lSXq0FCWAcliaTwJneSizUXyNxnTfu9HgcBZRiTYGM8=;
        b=BnB4xi6fZar8P2shP5uxxhmCdb8Y7TxwN9X6pEaNV8zX2JfokhUwOHqsnhlvtM9uc2
         syduWbbuFd6ErOG/Fc2xgtatzS9VVst/VWKN3ZLhAriwaDzsg7RgRQNZVfRxD1tMCd4L
         M7eIHiCCjd0IyO+ZEMaZ0qwaYuddA8uwTAS80pvfPDOkuSHHSVEY2SRRWcZPmCVR5Kv8
         Gmw4qCcHbXNAihequi1MrdrTY/SBGJzhibv/w6L6QkPwcCaFBbKOYDQGII1yBopqrh5R
         QitSE29+rY89WWz3mpU/FmC8VYxPzzM+N3qRxd6tKSKBrNkqFeTp3+ZEl8dBuilVjafY
         IPOg==
X-Gm-Message-State: APuU4Z9MXN92l1nzHRtgAnzoMYFeVjbJuxGou0r0Eg5WmgbDmHPDV9q7
	8+S7LTxccyXZkP6FLcGVuVhm8ABCgzWebjm+xDwq8AiCtp4GFb7yyoYENa5QRrLP
X-Gm-Gg: AZFdTZe24JsrHEsgi2HglUBOBmqd9IOVK/UmVkIPM/xld9Vd3qS4vmStIaVfZj0xEwX
	mWt9OeX4e1r2J4A4llWRmQr/qceLRGZ8ImQaxa09Rl9p28fL4Nnloo7NBG5nI5T1rni4NX8ti70
	ZxQNpmT3SDJjZZ15RUoEXSgOxjAWoH+qCYFb1iROk01bV3BiRyxwj3v2Ae/j5+dBHddPjIWIbi5
	18dX8MwIxS0NsG8f7WD5rtr3zrll/1SkCaIkdygBde4M+1+mlbpw309g0PQ+7uApAaN5Npdsk1i
	XXlFdziNRbxr5RM53s456KvKFXPsn8+PuwJISdpyY/ZM6OhVm21i44x+t7lkiIjcyLj+pi9L6YW
	/nw3FxFAS0rdqMC8I96aBJRYceBYUrBFsGRobDs9bYw6nXH4wPleVF3vyS2g0oMQHHfYDBtCWen
	VUfZ3i57XZbGVPdhFF86aknUKapiWb5gVBw6MQg+5bZgLJtimZPvO+vhMZCwDBee2/ZvTNbqYCt
	NU0XLgRTnpRD1w/dOcQLBKWOlQAGs1ddrwBGLRtiDnn3VoL41nBOV7h8Wnyevt7foI7hXRlWkPc
	sX8s+BcKOrLvRtXc8TvFzvid0XGND75+n/3oGYD2CpYUpOnkhoT3eBNR6wNtr2iOSPFs9mb/01i
	dEOfdwXVZ2XBuxigop0akzPKo0GvXhAOBL3XzCo1FnnjtLBamHX/rFofNBsaIvPPgpE59JisbTb
	zUMZEAh4s8ZHGrPOHSVuJGWKvX8KUL/K2Pnz0AhUKirYLE4DCZGqsyOFJtRlFONDgvwHN3H+pw3
	rbAl8XGi5xqVnvpWRRyZfgVKfuKjZ3sbDM1DF58LsHtx2gYvmHyE60XtxdOrCl8DFFWMzTjb5YL
	CoHK
X-Received: by 2002:a05:7022:b059:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b5d70d4b5bmr2672731c88.15.1796409173705;
        Fri, 04 Dec 2026 10:32:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/18] python3-fastapi: Upgrade 0.165.0 -> 0.165.1
Date: Fri,  4 Dec 2026 10:32:35 -0800
Message-ID: <20261204183246.546189-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134073
Content-Type: text/plain; charset="utf-8"

Fix multiple file upload pickers in Swagger UI; otherwise translation
updates.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.165.0.bb => python3-fastapi_0.165.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.0.bb => python3-fastapi_0.165.1.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.165.0.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.165.0.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb
index 57b0cfc7e7..3094e36b13 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.165.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "dd94d4128319c1e1d50535ab023ab698f850a4d2822f0e181747b46f4ff3c0ab"
+SRC_URI[sha256sum] = "d8c10e536963d61a40379cc9e7e3dc677b4be27061aa4c8b5332dea7ec30c4a8"
 
 SRC_URI += "file://run-ptest"
 
