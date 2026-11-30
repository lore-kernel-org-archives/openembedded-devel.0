Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42646.1796073579267449231
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MpYhOpU/;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso5144828a91.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073579; x=1796678379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kjn4DeeBbzNilprmZ45Gm/gakQgoG8UbYpFHYEDX9Pw=;
        b=MpYhOpU/boY+1A2KYcM7Mw6bTK9JPnlfLH64xQ6LvQt5pHh1frBv2+CBX5zLdbXWCE
         Uy0H3rcL8NDNxuDr7c5LiaF9HhRBvliVdJ3oeAKZLF5r8BjtgSBbi7XPeH1wre+qp99J
         rLuh7osPYsxKsEXcRmdKc7NhZLl6IBZtvZKNHf2NlC85DRPFjUvTeqBN46pvk4EriSfe
         aqpIcfWpQjyV3o9I/X2+GHc1TvJU6DPHOM9htw1j8O1tx7j/guxg9mxJSiWvsJiQ+YjI
         vM7Ghk35hBSWNVaw7wgc8AJq8LXBdu+4ydu8HQ+VN/iE3hZBNSh3CkSfrHP934V/0wTk
         AuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073579; x=1796678379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kjn4DeeBbzNilprmZ45Gm/gakQgoG8UbYpFHYEDX9Pw=;
        b=Uu3Fnw7v7wsX7ddrA7y2k0TwFEY9sl876CNw/TKk1DtNB2YjuKgYwn/0Zg/+VLCzxQ
         MPumIUu6wUv7kzy08z/exGvV67L42UGw8knI74+lc9LE+ZP2e+OTjU4lDousIZXwggyn
         ZK6jCu9hfT3DRJmuF+ykUsXwFtPlsQrSvynh2HbPO+7/o6HEEioIdbSndwrIG80KBgmy
         /YHrUm+DpqUlzwz8wuni/kPyZHAHv8tCasrQ8Icq4cMagJHowE42qyFAoHWNTiH0U/7i
         oGmgNPY11FHAhbTfPIgcBlEmY+nc7q4iqxDM6p6lqa6HK+86TGfEy2qa2SXIKFJSc+Aa
         lO2A==
X-Gm-Message-State: APuU4Z+ZnLfxTA/munl7mL2ym0N4XN76lL2KVmojoRYc7jTftnS2DNtr
	kcdkc0RsabawMbSQ3UnjPeVGSlISYVDDLiC4mQfzta4cdfstLMBDF8/LKY4ogQ==
X-Gm-Gg: AZFdTZdmcK93vXi1RhnsLt0kpee5BplkDGZMyYExRRfbVmYh8AIQ5midxp8RnHTYTnY
	R7/s5GUdwCnp15TlZiJm7DWuXcns9dR/IcUDqJ0F/xrznKwWePMzyR8zneA0QTu7I7fgcI+Yhas
	2eTGFZReq52esOYCDXhIgW5fbZA1q9pc3lZavYc6IAQxn5f+IPSwP2qvnvcJGIPY4s8S8RGWxkh
	3J/9w0iLzNqTtPPMe/YkxGEdoglBHqlj8d7n4b7ewZe4a8yRc0x24PRjDfjwkqdvBN7n/PWkxBT
	ldEis4g3filNzaiGszyzaknzCx3hPhlp/ah1QjpHUYzyCMcVWbig+ySmo55Sg6hAUzuyczOTzdJ
	y+0N+Z5yxxsRu+Zc/z6AwiIs4VjXgS8Rcnd7exvX6C2l6HlwUoWkBuhrQqBS7axlqz0CJC4R6TS
	Ki3dFoq3mUju3mYbrih2QuvhdXGlVaon9OBrsZLxrmhQy6aYQ+R27XBC4ZHfaBZP3242JilQpM5
	XdzzF1wbfjeMJOXol4k6JKsve1K4uZ+BspwYIdw/gk5Z9BVHuynRXiUEnN8ysAEHe+U6Bfx+5kh
	frieJahXa0fByBJKDL2Bs0MmGXKkMbQFVEc5jfrFnbNvBntZYW4P3HSRdrXWZShF1YK0iB2xFiL
	1oT6jJZFGKuMZkNyqjyATLkpsPUYkLMd7lXKMDx+WrwStAOEwS5qGVrUpPaBJMnTx1qaLsOp/KQ
	i97eVE1c7pETw/7arGJy2WuHNVLAAlP3Ph6FEZ9mfs4gFi6kxtTbA1QzhiVsdHEoPmO7GeiNFXd
	Cy++yAxgEmHm8P2MRN/+4i7YlCL62HSeZkxoSZxNFGSsdEUVVKl+dRFe+lamZ7gjeLsCAg73fgr
	vaqj
X-Received: by 2002:a17:90b:1a92:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b532db040emr8954069a91.18.1796073578537;
        Mon, 30 Nov 2026 13:19:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm33997205ad.28.2026.11.30.13.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/4] python3-sentry-sdk: upgrade 3.0.1 -> 3.0.2
Date: Mon, 30 Nov 2026 13:19:30 -0800
Message-ID: <20261130211931.1887381-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
References: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133610
Content-Type: text/plain; charset="utf-8"

The google-genai integration awaits coroutines in its early return path.
The development tooling moves from pre-commit to prek.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-sentry-sdk_3.0.1.bb => python3-sentry-sdk_3.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-sentry-sdk_3.0.1.bb => python3-sentry-sdk_3.0.2.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.1.bb b/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.1.bb
rename to meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb
index 019dba499d..4355154bff 100644
--- a/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.1.bb
+++ b/meta-python/recipes-devtools/python/python3-sentry-sdk_3.0.2.bb
@@ -16,6 +16,6 @@ RDEPENDS:${PN} += " \
     python3-certifi \
 "
 
-SRC_URI[sha256sum] = "f70e3b7e789e2bfbb8d5614615037ab73303647aa7f782cc442452c6289696d7"
+SRC_URI[sha256sum] = "373f0a15aec8faccfac73bc5e2936224b3ed0802d4316065d418ff3898b9a2da"
 
 inherit pypi setuptools3
