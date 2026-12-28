Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25734.1798440328797747645
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VjSULL9S;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so2266315eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440328; x=1799045128; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYu5U/giNOnyfVqThXgYbiRdyKlh0gfnohjKCH2IS/0=;
        b=VjSULL9SEdTWq8uDkekRibHDTBYtvmIE6mpkc9voAHc+9cR5pLIYnBcR5HIWKGnic+
         0dveS9lv9DOytePEuYQLATcFBt9abx1cVDmfkcDoHYjjQcznZKVTf47uWKZA4cL58aAI
         FKHBIkPGbAPe/P2slkxnCEeq3XN0gqNwxAOQzO4Ei/2sXQby//JM3bxrerHv0lH2RSKT
         aPynEWYNC6paXrGFrqZXpWhr90/JwTLX/5HfGMjztcdxtPiUnqjlnM0Ke5+t2ZpjVLjV
         OcumLi0xR/O5DeT1JeRTKnMxnt/syuBzR+46n6v1bOMSVGjKtZylHGoK/omlZF78Az+x
         tODA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440328; x=1799045128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OYu5U/giNOnyfVqThXgYbiRdyKlh0gfnohjKCH2IS/0=;
        b=tUY6aAdq/UC/Xycl2BA21u5AAVd2q4lYFwwW/EQrGpVxOzfUlX5XAri3VcWm047B+Z
         /AkcSvWe+8QaIwhqisjZvF+oJzB2PaHF9z4/dN8O6SVGwPSKmYWQufF1RQ727PXIB+MT
         lnh8lRvdhDdOfNQfwCV7dnZPF0Xp2z3c3pZEtarcvvRbLLsk6yZYHPIQdoPxrOViONDg
         gAef8QyexKe4L0qTmI7Bp/dxGdJS0u0ZE/k0y4u8LV1ogFBjrESyK7xE64vgrF4GoG2E
         4woItASc/E4+IoxG6LLdfu61Pe2wHqhYYH9lGMTPU/pW0L+57G+G30K4du+O51tmrLLZ
         WzIw==
X-Gm-Message-State: AB4q+uFDwxK1qgpXdcOJrDMPkyXwWDzVwFuscOKHqWUcXz0JzzJgYFjA
	6wR4FlKD5hymEZYokTNr4Q3mZOqNQLERI6ewH3wbEXKEsYEl8/2jbUdaega4AFJssOg=
X-Gm-Gg: AZFdTZey71reJUaPeyHuQzb94rxVP5R/jImsmDXaQ7NRNRHFfuZqJ//uRgT9eUySZQV
	YiY/KnX9mH4yA8/nth6952pyTkEZX8kl08PwL1TVLiuvzI8KDiGfYl2kXGHjlMcth6ASEt81TUB
	gA77N5nXansTCZODFRNA2+riXqlvmUqwnzknfEOYSZtyxSyc9dfzjQ0qr7bPPClaG0nu/bwmKHG
	ggzr1CQNr3ZPFrYxTCmkuNj4NcDVYuLJyOnKysa/Chl35Ib7JBuaPS9aRo8e2cVFPujO4Hg73ti
	RmTZg8jIto+3S0BkU+++r0y7TYjqdt2FQwSMkwOoDPomNkG5fdgKFMQij/gk/DuCkrUiB3J274B
	QEpPeat9emDlGaf3qNaXP+oD0vgmiOiAMMdyhqDE6nNWsWGnS49zYE45aItNEKPQv7rjqdYE16t
	1uhDS2DNS15UcCtXmlbdKl1//b8AzOgrwQGj/gXdy4SFMKJR8tCaaf1rH6MJi5P/bd7rcAGXJel
	AiIWCBzKU5lmpthZrlp7W7If2v6wLMP8g0oW3lIotyUNzPpFwC7x/kb9DQpah3i7x58zk40FtxX
	CbLNzdyDpwWGbXOyL417/ZnDxZkLpPo8SzkEFug6eA7dITS+XmMmY8QdtElHm3OZJjWZk6NXlol
	Xw4fhMjaO+7or1LJE9Pw8REJTUPRJC/cTclH0f2Mw9mVKLs/yhlV7qu/FguXz1ghh0lxMCKKggA
	2UK8SGtFVlewbDSVqKYNjUj142t8FbuQSU3SpR//PH89MO4SJs5vmVq+7FJl+uXpoh3rSmDeaDz
	ktyPWyicap1YuLZGSb3fdQg56RZgNxzxfJK2vVmedA941Yue14MwcBvzjfToPTvFQ3A8tK+HluJ
	CYEAIA0zQJDH/XjgUrUgLokkhdYiXPHXypKSiGPer6pW/Y0=
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr13504511eec.1.1798440328178;
        Sun, 27 Dec 2026 22:45:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.27
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/5] python3-pyrate-limiter: Upgrade 4.5.1 -> 4.6.0
Date: Sun, 27 Dec 2026 22:45:21 -0800
Message-ID: <20261228064522.1121585-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
References: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135126
Content-Type: text/plain; charset="utf-8"

Adds Limiter.limited_iter() and limited_async_iter() to rate limit
iterators. Fixes a race between closing a limiter and its leak worker,
stale timestamps after waiting in the sync limiter, and the leak worker
stopping after one bucket raised an error. No public API is removed.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-pyrate-limiter_4.5.1.bb => python3-pyrate-limiter_4.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyrate-limiter_4.5.1.bb => python3-pyrate-limiter_4.6.0.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.6.0.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
rename to meta-python/recipes-devtools/python/python3-pyrate-limiter_4.6.0.bb
index 9395da8324..0f674b9ddf 100644
--- a/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pyrate-limiter_4.6.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/vutran1710/PyrateLimiter"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=70f2270b882e7ad0d2faf8c30a4fab4f"
 
-SRC_URI[sha256sum] = "7f03c6a9235b00a4ba3c7b1e8cb6b23fbacc9d40b09f326220917a12ef22cc09"
+SRC_URI[sha256sum] = "9530258e021193e776ff348a95106c88569e033fa43248e5fc484959ae9d4b40"
 
 PYPI_PACKAGE = "pyrate_limiter"
 
