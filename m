Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76831.1797952041302361529
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kHthWBoI;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so1441797eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952041; x=1798556841; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L+IBtB1ysVCGHZSKTI/3qSjLlvJVBmrrf/92AsmynQE=;
        b=kHthWBoIsOt3rsTWu11gzhdnQEwkTCHl6Wok+P4PxjAjvnuKLHHQt2wPtQfqsi23qX
         tBTHK0dgcs1ZlDPAuClpiYDNe0OgIX2bxxgi9i77y9MXM8zo5AhdMdyV+Nflt3Q/TuZJ
         yN8si3ZdzLP++w0Vxy2ccYH0LwYyxFMCdBSEIRX1qfw1KdOoW1CSjYKT4gYwBFJ+nUcs
         5SF8LFYb/0CK8j0qE/FyQJOJf7LkhP5kJU2cbEoS81PLRK3eP5fuJr1lQeQn3gwX9ZVW
         otAYJ8He8IU1x9bQDAvVagltqzOZnJ7jnavGTPG2bwlGvoIemGG+rUz+MOKv6gBgjEa8
         Tszw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952041; x=1798556841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L+IBtB1ysVCGHZSKTI/3qSjLlvJVBmrrf/92AsmynQE=;
        b=r3qLz2BDE02HKINwCiBVET7+e6o5S/NqbDoj5qs6mT0h2kaejDoORLytU3FMb/FtPR
         3/koYBuLQYG4d+kgmFP7Yf7Xqjq14oEdbkwvaA2gaE5HVWJLwt7iB9XRzBmuCAklcGcD
         ZQ+TYNsrVs67YRotuftPc1YjejUqfzaAwrnFj/YhXVyrXsLo7nr5Rx+idrP10ECWEx0Q
         g6Vi3CBBDak9dF15/V0xJJh0qBgH5QQryidWZ8Cc9F6RyIVL7MEpUbUrUqFl5KFYsUl6
         0Cfz2/yLe4SW/uqS4LpTcpuOhnpWwkeqdMc/CFJObmBxr74M7bq9XP+yOtCZXd9quHUe
         k/rA==
X-Gm-Message-State: AB4q+uHPUOhGvEXEUGQN9vfQhKC4y4ZS5KFA2mc4DWYIWdabmnuGHkcL
	aY2sWYf8OhDZMr2RrjaOfwqGmANJmzkC6F6Pyy62AO6drVxjuBh5psVK/WWP3pz77bT7zXrU
X-Gm-Gg: AZFdTZfPGBGvlOcTmgTonSiz7TzDDNK8YNcd977ncN+uHOjhvUicUXPkkVGF8OFzQOS
	Bfi7GfruGHQK/AJTE4cz5SP0BZSnJZyXbYFp0wwVGFNsPZwCi51v8+4W48c5NoOx47SeC8s06hC
	StPJcuHNPvHQkzlhxeg32CvZGCcIIS6uyhdsG3898E4V4pWlfhhun3m6uF/2mUxAb6/N2KWXxOu
	nS+qUBFLPAda+Dde99RKyISaSEZOsuCMoMq087kZThIm+JsnvTkmHAxD1aiFzFnKEli3aofp4XD
	d9xXzI0oPNPn67rR3zcvS0AcnOHLETdSFVDg+n6A9nUk0QGe352VI8IJzyni5tknnOHnJe+x/Xq
	7r+uS1nzbOxshCDTig+FLneq020Q79UW/cjm98bI5JqA7nknKIa5LI2juTwLTeSYQ6RarTxITdt
	7JbpOXjiE1S4eCfKTZbc/JTVgER29TkI1Owa0d43BAbuHtgGzXae/Pdx6HU1Qxc+YgpGcQBAamG
	Tu1rBFDA9emt1hTZcocTwoNJ2WqvsNI2LCje7i5pYvBy1CXPTm6sYv0c8yzLhz8N4tAM/dn/JUj
	UXERyTD6ZXC6skdkTogJD2DlAJwdj0IlX+nP9tOJtTMbDdikGbf3t++FABOgjngW8xZC1ZuHVnz
	ho7DhiANOThk34fhQnYltGwa7YJbxNPtWMtlFHCR64ZrUFcYPkvWxT5prwVCEIMWSLRTXfp0JNE
	Gvx4aHKKQ0somKpJMoaXGI5cBYirkAwQ/BsFMBFnaVLltBp/SAYBY2Ea+ka+vUZyXSVIRLPWbDb
	WKvrILWrjSzAkiB8n/iWdIsN2OyM5CGqLWrlU3qGlppQHNkQGpXBI3jw43fYJtd2J4fgRANjgyd
	uXeuu60rVvlA6iy4NM9xiyZuQXKahPSxltzJ/KLvTc3LUnk=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr2903730eec.2.1797952040625;
        Tue, 22 Dec 2026 07:07:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm33884176c88.1.2026.12.22.07.07.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/4] python3-imageio: Upgrade 2.38.2 -> 2.39.0
Date: Tue, 22 Dec 2026 07:07:15 -0800
Message-ID: <20261222150716.1731272-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
References: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134866
Content-Type: text/plain; charset="utf-8"

- Support JPEG-XL files through the optional pillow-jxl-plugin
- Parse the pillow version with packaging.version, which makes packaging
  a runtime dependency; add it to RDEPENDS
- Type annotation improvements

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-imageio_2.38.2.bb => python3-imageio_2.39.0.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-imageio_2.38.2.bb => python3-imageio_2.39.0.bb} (71%)

diff --git a/meta-python/recipes-devtools/python/python3-imageio_2.38.2.bb b/meta-python/recipes-devtools/python/python3-imageio_2.39.0.bb
similarity index 71%
rename from meta-python/recipes-devtools/python/python3-imageio_2.38.2.bb
rename to meta-python/recipes-devtools/python/python3-imageio_2.39.0.bb
index 5d2f8fbdc3..625e74c266 100644
--- a/meta-python/recipes-devtools/python/python3-imageio_2.38.2.bb
+++ b/meta-python/recipes-devtools/python/python3-imageio_2.39.0.bb
@@ -5,10 +5,10 @@ SECTION = "devel/python"
 LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=6c492278d46e42af592aa26d7cab1e54"
 
-SRC_URI[sha256sum] = "62e338ea5c19a5547521b3b590a8a9ed1177e5d6c3fd1df076029053eacc73ca"
+SRC_URI[sha256sum] = "964de3ec7f562f43f5bce8f8240da1bfca0b0d20f37883f2fe0fe10317ccf8c1"
 
 inherit pypi python_setuptools_build_meta
 
 DEPENDS += "python3-wheel-native"
 
-RDEPENDS:${PN} = "python3-numpy python3-pillow"
+RDEPENDS:${PN} = "python3-numpy python3-packaging python3-pillow"
