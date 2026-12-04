Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3891.1796409170129267279
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mjfHA9l9;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2217593c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409169; x=1797013969; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QyPm7ZBT1hzoO75ogLihtVaOcuQPCiI0GKZIb8qcNc=;
        b=mjfHA9l9exkI0T+maAaz7ehsq/3pfDSQM7tvBPdhS3mO7gLCbAmaPTT4htsCFIciR/
         kArfqwYYj+P4kzlHgUSqlSKjoBzy7cCu4x13k72GdzU2qn3uIJuNNo6b1YSwEi4acq0v
         Nl9RQF9omViScauJVnFG8MMy3DVorEdOKy9SdAUBlCUfOM5H0ERyP5xDGtGKV++LWoN1
         1l4yQLdNQxhpAByM8mJE234Ed2JQimBDNVdl4YwBS+z1l3zKC6e2z7hJum62W+PUcud6
         iEzFVm+jZFmpGruooglMF3PPyXZc4hrB6hblwB04xYbWuYktxOBWpb84c26HtzVbGVsf
         5SYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409169; x=1797013969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QyPm7ZBT1hzoO75ogLihtVaOcuQPCiI0GKZIb8qcNc=;
        b=gxftS834Xx/88LI7YIwFR1yjp+828Xa4lclJ5ZhGz6bbsHOg48YBEH0tAEVojjwHbK
         SO7EVNCXeBoBAJWC+CY9cpw6kVUUlVPBjOtAol2hz3/2tkeVKG502wE6cVepWX5HqH6n
         NPAphSsPY41N9MAy2fVvZGiAbe8Cb7PmkGQ4VobAgWio4bhQ3m8bnO2y98+DXmNxCbMG
         UEjSEcrVuX917r78s1PK47VhvSl5A9EqrRFLmCREol6lcxdcCkYeHv9h/my2dOxIXzEW
         eCfYV4yd+nW5FiOlf/41iZPRW766CGed4GT/4z0i5jXC9m5w1vq1ioRoSNDXw2bdnI8Q
         OtYw==
X-Gm-Message-State: APuU4Z/zWqVIThkrIdQ/md3sNhY1Spo3VVCnCV533N442+XFG9QpFKHe
	DHhzpTgybGP/1p+/Yywazgd/d2IYV1p29EHSvViSUI3gUDsYkBXKfzDcbrMKecZZ
X-Gm-Gg: AZFdTZd7WWpy9lFPTbXQFYQQYL3nnemj1hP35iDEZkqswCWU421NELa3ubZbJhlnBa7
	fhcIKTUXppMXRQEADzMpvLi30ybLfGJuF3DQAVtg0I0CAeK6j2uQSMJ0m1SCiY0ay01e8P8Wvyi
	dOelzzNTSkTW85lrKb/nFlVwVPReKutJEmmXKOkuH3diAJ3b6CflngycsDahb0v6Oarf5gYhLKH
	8jKCSBSCfWpuv7Fao+Ra05bWWtKimHgdPk8Q6YbYjlppFDI5w0FqxqBLfyRzRMK6uXJEE2cHd/R
	VK5YABhC3NTYALp/qGLmFVN00djl31eHvzWUhIEJiL+EylXI8YrbE4Vw6uXB0FeX7fiQS4bVTbq
	mSBFMYwA46CH/G1cSuQSMxDDnKR11KoPkcqY/BDIdHRxgHMkUzaQr0MUKQiCeNf8OWuG6aXpfQl
	klKL6g+Pkc6Wysqw4lrRw0Zfk4tWZ+bvRazrXtOdGZ5mZ8KALtxfWROv1n5FntCIg7sGEZ1Te9N
	tI9khaCfqVwoJfzHG3yk2AVyMKVEa9n/xFhWYMnP9fKpZ/rNuxP+aLMAtFCy7yy+8zt/0p76fAG
	p69w8JXlstl+cVo72F34vL7trTS2KLnmEBpLXORvncaUqggkIIS7y53dfXRpyvx0QcqmkwmSFN3
	WfzJTiLSGeMepdKpTf7z7dOrl7uG5gxOfpxXHakWIcHNu7epvxZdAVaLyRKgXyfKOM7TflSF+CI
	s7MwjtKFQf42WuWR1pKxRxHXRnUPtwKRNrv7McZ5FS27/XOioGjWfNSdjqEjbX5AH6wsQNni6fO
	nRJMk+8lji7qnnfnor1hySE3rfVymBi1d6FjjFknCKcBSMpdKJ4WBwP9NVGd4zXs4QryDyqM8wU
	gqIN+3q585uyEna2Wj3VUxXtX98=
X-Received: by 2002:a05:701b:2610:b0:1b5:b9a4:803a with SMTP id a92af1059eb24-1b5d70fe988mr2284910c88.26.1796409169478;
        Fri, 04 Dec 2026 10:32:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/18] python3-bitarray: Upgrade 3.12.4 -> 3.12.5
Date: Fri,  4 Dec 2026 10:32:30 -0800
Message-ID: <20261204183246.546189-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134068
Content-Type: text/plain; charset="utf-8"

Prevent size and integer overflows in bitarray operations, string
conversions and the utility codecs on 32-bit systems.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-bitarray_3.12.4.bb => python3-bitarray_3.12.5.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-bitarray_3.12.4.bb => python3-bitarray_3.12.5.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-bitarray_3.12.4.bb b/meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-bitarray_3.12.4.bb
rename to meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb
index e25bfb82fb..f2a1d98975 100644
--- a/meta-python/recipes-devtools/python/python3-bitarray_3.12.4.bb
+++ b/meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/ilanschnell/bitarray"
 LICENSE = "PSF-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=8;endline=8;md5=6abe80c028e4ee53045a33ae807c64fd"
 
-SRC_URI[sha256sum] = "1f8bdf27eea32ab5783e32d3df105bab429e8097adc95d6307635238cfb5d366"
+SRC_URI[sha256sum] = "b0383158d7cbbf5268b5a1eec299c86333e8b0bb0e71cc9be808a75702942f61"
 
 inherit python_setuptools_build_meta pypi
 
