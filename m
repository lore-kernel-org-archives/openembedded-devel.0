Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3753.1796409177829442239
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e0DDMgz6;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1375530c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409177; x=1797013977; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16z3J+UAhwlqdeXJvW20513fUMBFPNNinAFG6Qw8V2g=;
        b=e0DDMgz6boeWvXz0ZWUCeF9bzdWN1SiGrlWihl/Kesua68VP2QiMqE1A8HHiGugagq
         YHg31XIoIBDyfACnW23rsP/gcfE6cUOJn2kmrIXpyY6G2HjJRoaE5TSbwdFPPx77j0sF
         U7Ap3+y8CcBz/MkxWlgyHJcMSgj07nvZGcljTnelcBG4PJAbKOR86CB1zGdAHEZX2uCp
         Om7MWja8UzBWv3SPp8Z2nOs0+jeBINDEozOYXtrIx3D4BqWz5GpHzipBQEz6Rk+MS4a2
         yVioYuvoZ7AtVmqnQ1VOPA5O3LHByq1ZM29dIrM0Yr4l9yqpIpuK2bZmv1aeQ1AGWCrw
         phvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409177; x=1797013977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16z3J+UAhwlqdeXJvW20513fUMBFPNNinAFG6Qw8V2g=;
        b=DAen1NuXFEBOdlmvu7rgPeZ67KqoAESwaLZsxtquD8DWdlKsqBP4OlBkm8EIMq2B5s
         /51i0CY61PljTuyGMmpkJVfpYO/GzXohEByM7ppV+HXXXN+7P02FSETyHtbbSC8tBaih
         oDmhHzBPy6lhxm0k1nbJRKwKC5DCgfKCBafmmXHpFV3afkST/OBuWvOa8e4vFHmV5it5
         /0RYCw3Y4Rk/oNJYuHQ+24sMOBY9+xYbMWCAqVWtfJmPrxc/nckEFQTUESppk4jF68+I
         Gmd5sDhEPyX3Y4CVHlnS/MUNYIy23m6uyTMEGKrOQ6iWDfLsYADCiWCvBmTsDkedQUyp
         0IzQ==
X-Gm-Message-State: APuU4Z9eMDmzZEU2qv68S8UVLVo4W9vi71QmUZfNH6R21NaNHMb3VYXA
	yjdXeV+TPykoaofZJsfMzkokzOzyzuNt4dufNmH9JdEWvynW/3grWorFOOz74ojp
X-Gm-Gg: AZFdTZffcH17O2yz5kxE6oh/E/2EIXp6wTEPq3Ti0thjMkK1os3fXhMfDYX4YaTm0Qq
	t3lIR2phLJ/svM10lrQrYpT3NfZHZqwtLqCnKrfvDdWLQipEMCTIPhdxRAyALbJIukt9jvUd8gk
	Co0/eCRw6pyZEhOYeMgLhWT2wAOpD7qMfdU+XlAh73z+J1YoRk7VtmmEemKks5+WOUzotOqJOKn
	rmpHOI/Vzntm6LDrLJu/BJBXFsSFCSkCGxbqZi7UmMJ6KEr1/f7asNAfd0h1sUD1ikdhzzY/yDr
	W15Pr2w6ySTZl8rT9OCCUjkM+tUaUHqepvF13Eg+vexS828kXjnAtx+vbA4wbgZHooM1hGTThSM
	uqGQfSKMc5/D0RTa2lIItNYUR840GNDktDfp13YWcm0DilZqOIMnBE0MLkeIJ86Ob0LuSGbtdHe
	vd3205B4utuQOWmcu6byHx0q7hSgBj4rQ0ZnFeMH5kOFWSKgyatxV34f5gTv6n/gL8xajQb1wPs
	Oyp9zWDSe5OdLg7fMih4Z+unYU85s0aFQfCvjfDQSvOcIQzERwPWBbtaGBjkmcpUz2eAdRRpmgk
	qc4fdcWcpOTxXEUxxoM+g+KjPyDjrRy5cFO3Kph5k0kCGBz5IcQiygpxNErfLNb9zHMR7qcJzWW
	CHM8J0uEy03LsCY8vrAGVuOZvl/OuqDCs1jHQzKNb0v7bU7/4SjwCUUZ7zuoM/FhSFdpv8oo1lF
	2ij9E+kqxVBlS3vyxiRN0cBFheXXPsx+Nhpi3SuzDopT1d/YtDrMD3E3uwM0ikdaL41lLFXnjTA
	ITqjS11sF4EDlziFC8W6EfbhNk4dssN9YGP5EEAJYON6d5DUz4zS5MZ7AUe0BcSbfPwDdEdcAX4
	CqXeFRgacKF0tNAsX2m7QT0PIw==
X-Received: by 2002:a05:701b:220b:b0:1b5:c45e:5e70 with SMTP id a92af1059eb24-1b5d712b89emr2115077c88.22.1796409177172;
        Fri, 04 Dec 2026 10:32:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/18] python3-jalali-core: Upgrade 1.0.0 -> 1.0.1
Date: Fri,  4 Dec 2026 10:32:39 -0800
Message-ID: <20261204183246.546189-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134077
Content-Type: text/plain; charset="utf-8"

Adds a README, and setup.py uses setuptools instead of distutils.

LICENSE now holds the full LGPL-2.1 text instead of only the
copyright header; the license is unchanged.

License-Update: LICENSE contains the full LGPL-2.1 text
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-jalali-core_1.0.0.bb => python3-jalali-core_1.0.1.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-jalali-core_1.0.0.bb => python3-jalali-core_1.0.1.bb} (52%)

diff --git a/meta-python/recipes-devtools/python/python3-jalali-core_1.0.0.bb b/meta-python/recipes-devtools/python/python3-jalali-core_1.0.1.bb
similarity index 52%
rename from meta-python/recipes-devtools/python/python3-jalali-core_1.0.0.bb
rename to meta-python/recipes-devtools/python/python3-jalali-core_1.0.1.bb
index c1a128fd15..d63c62482d 100644
--- a/meta-python/recipes-devtools/python/python3-jalali-core_1.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-jalali-core_1.0.1.bb
@@ -1,8 +1,8 @@
 DESCRIPTION = "A Gregorian to Jalali and inverse date convertor"
 HOMEPAGE = "https://github.com/slashmili/jalali-core"
 LICENSE = "LGPL-2.1-or-later"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=a88966a0e5f4057719d2cc2766c6e091"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=4fbd65380cdd255951079008b364516c"
 
-SRC_URI[sha256sum] = "f4287c70c630323dcf0a3ab26df905ba4d451e230ac1f65b3bb2f77797894a2b"
+SRC_URI[sha256sum] = "980e8d9485e188f5d4396c586e8b6f81e926af6feef2325af42f3e0729c46be3"
 
 inherit pypi setuptools3
