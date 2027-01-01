Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4179.1798774274988962213
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 19:31:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p7n52mAT;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso14280189eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 19:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798774274; x=1799379074; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ug77104NXGOkEC2Ssbvoy/Lx6YZHx4XIfIInyGc06k0=;
        b=p7n52mATMq/bpnWe8i9zHHva0JV+8BFx+pC4LVD5SKAkxyqxwEb/4bm5FEC2KmXdwr
         fE3+fR8Y1XvCDPmOWThaLtydn4nurGp5teAT6vrg+jF5uyOBj4YMdMG+mzWKcqFWZnIU
         zIOFOtHxVs+EXtBPqkF1gPhqMcHduFs1nv26Yt9wGImVZfV2Q3I6qXRhFv5RBylSyTmQ
         /wohA3a7yfK0nn16tnSkHDvTqEa372Wp6Ixroe7q+Htw2f+82AE3v6JjPSJ6KhEQwSVs
         52f8rqtFvbrBFMm7+Bh6yJtJux2h/rUhFmdlaSUREGDUZWPpxzpVDYwR3KNyzkzxOm3N
         sorg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774274; x=1799379074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ug77104NXGOkEC2Ssbvoy/Lx6YZHx4XIfIInyGc06k0=;
        b=OnXKze3MkdL45lH18tsrvWxtma5TD6b165H7tMYRSqTjZ4R0z+jl5JMCXaJG3PHkO6
         lJzFj0Xl7UVb8cV6oo+96TIqG26Q++J0BV/aS6YjwnwGJl2YvhgMAsW2Oiduyn3xAAka
         M7XSRrYltnfaKnC2qg/31irwcKUj1cCKjM4FvR+AbiCAbTfGDBRThJ7ZPNhkK8I7IeBn
         5PQRC7gYW8mfF/ZdKODgRsqzP3PmvH+i8aF7XHJHWPuZyEfb1Tu/h01hwiJ9Ryafcl2S
         60wgeHSYtW7XMxNAGUqGP0JDYEwjTPlA1aoHRt6evFH6wyERSNTEn6UmoES5l5X3Ak8N
         vMug==
X-Gm-Message-State: AB4q+uHEYQtbp3V0o/YveB3AJnkAf0NlVpWu83Skhi24xsJoC6bW7RsX
	I7T2/Kp87t/BxiBkA/rCt20UlTzQHWcTYQXdET0lYN+kMqo05LOwnVVffAAEcnBkiHg=
X-Gm-Gg: AZFdTZeUfKxrF9csRAbmKJcOc1rCGIIh1Uu8HbeElE+88cLCxx+NBreEQ39iLcgXfGp
	q3/7lp/T7zepeGRCiXUerlfRZQRQozqYAcUidiuo4YBl9b6rBJedqmQx9NtoGl3G4Z8EB9i9TxD
	z4K91Spbmp4EpUuMDYQwBM15vobKNjeWJh+u8AaezyPNVkbAh343LJBkh8kdo4bO6r6f36r1o6J
	/bSpCBgER2eLuUXeuVZ9Inut7HBpSl8nI3fxau5R4aE2JaC4OvttYHAv13vlxlpE9vX5UE3LrHK
	8b5JipjBL9CHJ6lF/ZO+2UhjnmCEMy4fTW6J6QlLzEUj9HnQh3j7uOQdjd3JpZyQNl9SPjW0j1u
	EWheZIa8UweaEyQoRD8jYT62nemktCo+G5VwP6rww9lyR2YELS67kxBAgU4nZKtZdRFV+Fp8cKf
	vuNbelJPcbxpa5V/QY+11T3P+K8ARSnKjy8uv94T+Re0jdvCH5PdfYisIrWIUr75DKhC1lyfsIe
	CPwih3kFrAVxVosrEpaXhszkbabY0TsUn7sh7lW+88kQCQcXQLjpiep1WqOUcmFYln3Bl7qHUzb
	TmwicRXpT8X3xxkfMP0O0xlbhvA/eQ4eGpi9CJWBIEcid9sOzkRpfPdZ/l/8kwWKvZN5c8WS/Fk
	PUF+I0IB+FvKJVrZi0tH7W6gHMwrXbCUaMqgX8W2xT6lZoKAqteIJqemv+x67EXnjEacY3PUeLz
	BgNHUJE52r+qJIhndx59BO23Ns6LAEC9EZDI4ffmcA1SL0NJp589XXGj2ioACW6lP9e5syJmGi2
	uEVgnAfJ/KXw/a4j6zn1KIgm1zSLPgJHHFCyN6mtbBV1wEe/g73dB3R3Idoo8wI1kqwH5Z02vp5
	8agy4jP6UDhleUCLeuVG4MAqXw==
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr43700130eec.21.1798774274297;
        Thu, 31 Dec 2026 19:31:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm62886432eec.21.2026.12.31.19.31.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:31:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH] libmodule-build-tiny-perl: Upgrade 0.053 -> 0.054
Date: Thu, 31 Dec 2026 19:31:12 -0800
Message-ID: <20270101033112.501299-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 03:31:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135242
Content-Type: text/plain; charset="utf-8"

Only scripts ending in .pod are treated as documentation now.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ld-tiny-perl_0.053.bb => libmodule-build-tiny-perl_0.054.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmodule/{libmodule-build-tiny-perl_0.053.bb => libmodule-build-tiny-perl_0.054.bb} (96%)

diff --git a/meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.053.bb b/meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.054.bb
similarity index 96%
rename from meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.053.bb
rename to meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.054.bb
index 3bdf9e5393..8ed75b4ea0 100644
--- a/meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.053.bb
+++ b/meta-perl/recipes-perl/libmodule/libmodule-build-tiny-perl_0.054.bb
@@ -15,7 +15,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3eab9a3cd580096821fd1e657e2f31d5"
 DEPENDS = "libextutils-config-perl-native libextutils-helpers-perl-native libextutils-installpaths-perl-native"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LE/LEONT/Module-Build-Tiny-${PV}.tar.gz"
-SRC_URI[sha256sum] = "3726d622da6f655e88fdf89e4fd597709c44970b47de65082003e8d86b5e193a"
+SRC_URI[sha256sum] = "17d5a1f1284a1bc5cb29ee168ce194249f682eae37aaad1a820821822d227775"
 
 S = "${UNPACKDIR}/Module-Build-Tiny-${PV}"
 
