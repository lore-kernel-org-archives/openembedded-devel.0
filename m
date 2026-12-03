Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11838.1796296604439965478
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gZdkiixA;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5930892a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296604; x=1796901404; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2gA4aakI0m0pOKqZ13BUkgWZyHel+sAC5ZfeIb+TyE=;
        b=gZdkiixASfKWKAfnBmRClLOUKPYgk6SLNV+tRIiIIFnerrFvaz70GIWV3KL/oENO01
         AnZbAHpxhcTFHY+VlR38MP7+Tbcf3QAGN/GKWUmbNXU17hiSiLTrZg/cyk620BUw1A0D
         IBHdljydOzZVPatij+yHLUzUOeifIo73qBwF0p9lDfbI6u+Lru0MwvCByDmjyOa14c27
         BGC6U2N5bwfVuw7+m1ygOkgWYkwMF9V/EHsMuDaEMmD5ESgG1A4sJwZImvV6BWgw2lHx
         kvEjBTO3jgW4T2TmNRZ4OnB4gom3BjdHSm6ZBXoIU756c8xIVXu0MTCekAx9CiNwbAfD
         b4jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296604; x=1796901404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2gA4aakI0m0pOKqZ13BUkgWZyHel+sAC5ZfeIb+TyE=;
        b=rOU1UMq0ueujnNaY2oUrFgHlw8rJey/czve0wv8NMyOojO97pFokhX0K9xUYii8K3m
         RGYj1Nxrvgqx3+ocJLjVYPclYARjwtmDNQHmEa9LMab/bxmm2ZXYWX1izvjelq4lMhXO
         vDvadR8TEfDk63eKpt+ulZ1bed2OeTsSMRbWPlddmBGmf2kE6H57CZHNVVIXRqihhJCl
         vYRBM/0TSefj+VE1s63SwyGTxIC3/9HARjrUuwaMgvV8YwfBCfGIFefOW7ty5dLxXGJz
         hvE+FT0yx1L6roQMotZ8FoJc1wfMX8ZJBWyzTezAMbJkJvA/e0AOVZIOGjTUwontTxLv
         kSvA==
X-Gm-Message-State: APuU4Z+/zBXShHLESygmUWo4cPB1dj4i8xMYXb1Btco5Nyq+Y1R5DMtP
	vNQcfIsMvSpLEHemw4qppi4QJLbUSIgO6lr9xqq5gelVIWnfnBTlc+lVYt8sgVkR
X-Gm-Gg: AZFdTZefG0vaNnt0+20vtIAV87LCnQWSKhSfbYoxtCSO2NEUDb1m5kjBVG3kYWKF0DA
	C65pmvPkc8kINFmzBA6tDauOZYvmz/0XV1KVigFHLMwzWkoZMS6XL34eIu397mRjsCf8znH9ePM
	7Sa+IrevuJ4Y7EaNm1bhDqVZ4v36/Km1OlG5MWDV6bNOf5AeYfYscZfTfBnqEbmGOrkxOI54AGD
	xwttPgDCRp4RGwGirqoPUt1Mh3hXWD8vmo22sXnbvDJ+rkVjKdIwJ8mHoLvyUdWn5sL04ze1gXm
	AFkJtAPBawwybLHdLest3A42BCCOct3tRGX3FTVCcD2jmjm2yl3YqwsaO0Ft3nA2fPL9bcJ8azc
	GjCJ5DZBJ2omxCiRWVUIWY+5XTGJs2CdSizz5KPZWk/Gw43nLiNpyNjVYcLQA8jBI0kFMXTTiJq
	hsHZELLnLHEVXcsbUPy8+BeVpXEVOO+XR4ZDQ7brAQrEnNQWgy3Vb2jcm9CzUtiAuIx7nTmUKD3
	AhA49dg4nwKUAy9epN2o/ZuLxCZUh9T2WIGfOJcuzM01LZ32Svq1dlcEkfbJfg5k+vTgy79Rsda
	7BpViTq5Kc0ZhXEWN152euPtVpyuSuupaBD2adLg+TK5i2/YGYbbtULQCVq6sbL8mZFOga6trrU
	e2kkCKbP+DgqSNGHxrXjmyA==
X-Received: by 2002:a17:90a:d2c7:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b41c97aaa0mr39492565a91.65.1796296603578;
        Thu, 03 Dec 2026 03:16:43 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-perl][blacksail][PATCH 46/95] libmozilla-ca-perl: upgrade 20260813 -> 20261020
Date: Fri,  4 Dec 2026 00:13:17 +1300
Message-ID: <20261203111406.4182597-46-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133936
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

Changelog
---------
Changes for version 20261020

    Update from Mozilla repository to 2026-10-20
    Denylisted certificates:
        emSign ECC Root CA - G3

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3b951a756053c9e236df53191720d719051a9d56)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...zilla-ca-perl_20260813.bb => libmozilla-ca-perl_20261020.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20260813.bb => libmozilla-ca-perl_20261020.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
index 45eea1db89..7a37f9567d 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "81f0bd9665eacbb6feef13b0fa16fbb30162c09292542b1206434e569196dd9b"
+SRC_URI[sha256sum] = "1aeed97a463389e582e085e82de03ae0bffae74d46cf8ee4c511341e5508c21d"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
