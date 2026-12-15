Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6881.1797372283612324693
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=J3MkI0OH;
 spf=pass (domain: konsulko.com, ip: 209.85.221.49, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1054709f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372282; x=1797977082; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2T3KSScCBioUX3hY04CHiYUg+Qm6DCozN6csRZ6Sjg=;
        b=J3MkI0OHe2Qv9N8e7od6sqFcoLt/R8082FIZivuqhTSqhJBpciHUjh+zZazkCawyrA
         gsM4f961rqS/pclBz0wEXgTrw+XuYja+bQcTkWMMv1CmPtwDfmnbngQFBh7AeWiWA4kq
         8gZXfR+l8QWuw+CCIE0HCruK9AN9/LfSxiBW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372282; x=1797977082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2T3KSScCBioUX3hY04CHiYUg+Qm6DCozN6csRZ6Sjg=;
        b=CAOz3/sbCyUzDlJeAj8YT9J8z7dBij1K6q4lByKgC+YCeKW2ABsM9J35Z+GFDaxolV
         S7cQfxANhxlVK07TizSeIemf+AFK8ny59gQGAdvBQomLdnj+QRp4YSqYl8VODwqRts72
         iWrzMruSxGw/Df3u9BYfdWwx4u5jxJrYav2QI/PfmCy4FUICxCuJhags/XWRT+T28t6i
         LnRadrzog0zIj3W6Ib2KzRRIC3vYBH9OCfJPx5H44FqBOe8Go+5+BvgOHizT5I0m3oLj
         SgE/mB60Uh5tyHpWYSlC4cNb6mZrhbbE9RgoAnEJbRl6gi0cvP69RVfX6iqjzNBDvnlI
         7D/Q==
X-Gm-Message-State: AB4q+uERGVPjniTFlpwsZeD+O4qJNtlzkDCMB6hbB/1JYoqekSj5jRis
	ZuNmV5ZFdctqVilZ0gLR4TEg9EUzhoKQlfUhwsDeAUw4xlLEGcz/HKavMXt2lAZhKzM5eLJqWPs
	Izzk3
X-Gm-Gg: AZFdTZd/Vgyo0b6P8w0KOVuKda+ZgbuM2q1OU+CVTqBmpH9lmAwxTINYhY7lHSS3JPW
	cW3D1Ls/8b52RM4Xb4VC9l6PWun401ojbHNNlYOGwFPMdMtvxntEe5/ktGstjtfVhugTbY5L0i/
	f51cgi9EDX7uKmXrJ5tB6bs+TrhL2RbPVQatJAtmxCARCbLHpq8NmzZhy4qpedhozf9h2Fuqqfn
	S7OVnK/kNiacGz18YuH7ShqtOJV3rO79mbs0mIMT29rPJ50yYM0trmcBQIWipoOkwupMXC/Kg76
	BVtJlpLZNf9vLVPEC8e442a2VCEqC2G3HLYpLuhvJWH4smMdZGdl2JYKnhcp2A4L/wOIw5snkic
	PIe8Z9SqYD6BsTKv1+SouJyMjKzlsMrP9KF3vV4EBDGJJ+1DZx+Qr+ARgZie8ZCMq/eAagU9b6p
	ouAoQjA7gip4Mb1JfDtPqDdrUh1n97xsfEwhmGC+eaYhvq4qZi5oqNC+ivLcHHY7vmCu9079zMv
	iFBmIWjY2vqpq4j51z6iufHdR7dFcqpydCvvw3JxgVJ61UpPpcImCSSuwM0MUc36SD8W72KGChU
	tO0mUit1/xTLQtKROfhHry8X4l7HWbVAhz6O1nWXjirs4oVxdn2T0r/YuDTZ/QX87chnSklsxb2
	VsSGuh4RK5sxlZ+2hpT3M8sW6b8STYtbyS0dossYXyiOrilHVZddkaVQB6OzbUVhqaALbpQiEJ6
	7J
X-Received: by 2002:a05:6000:220c:b0:4e9:94b2:7bf7 with SMTP id ffacd0b85a97d-4ea5cfa0e0dmr1181646f8f.56.1797372282205;
        Tue, 15 Dec 2026 14:04:42 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:41 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 02/21] python3-cantools: Upgrade 45.2.0 -> 46.0.0
Date: Wed, 16 Dec 2026 00:04:18 +0200
Message-ID: <20261215220437.827542-2-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134488
Content-Type: text/plain; charset="utf-8"

Upgrade to release 46.0.0:

- Increase minimum python to 3.11

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-cantools_45.2.0.bb => python3-cantools_46.0.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cantools_45.2.0.bb => python3-cantools_46.0.0.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb b/meta-python/recipes-devtools/python/python3-cantools_46.0.0.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb
rename to meta-python/recipes-devtools/python/python3-cantools_46.0.0.bb
index d649ca74d6..1123dfc1cd 100644
--- a/meta-python/recipes-devtools/python/python3-cantools_45.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-cantools_46.0.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/eerimoq/cantools"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=d9aa4ec07de78abae21c490c9ffe61bd"
 
-SRC_URI[sha256sum] = "55d380f608c4cce0b45522b05ee2a32205ffff6cbc4c4cc9a3de85ac20ed55e9"
+SRC_URI[sha256sum] = "d29b69f5d91e915d1e280094806f2d6e908817c72d763c4c96779e381598bea1"
 
 
 inherit pypi python_setuptools_build_meta
-- 
2.47.3

