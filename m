Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4824.1798097489949389045
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WiS1dWsq;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so2481681eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097489; x=1798702289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qz/Gf0MeCIKnG8XlZHdNegi1IRl4sbl9+DQkaXvLOR8=;
        b=WiS1dWsqcPMTEh9aaO2rdaZgVF2dvu4StPcZUrvT/shJzGKwmFH+wa2vf9ahrSiSxJ
         A72rxpDP0QZcy1SYll6MmzcUZeefAAhQzEf6OWJxavb+AruGPY7OjHAIB7bEU8rCwanK
         Jxd5NmDjhgKlMzxFk7vyee/XkanXa7CfcXKV926+14fUm7DV2pqkdcx/eKh2GqjpSgGc
         kTtU1DzJVh4tf3NyR1t9NfYNQQkWPIVsTgnWKINQgwBHJAHZ/5JyFgFCb/36PTmuJurd
         HdUIb7VBG+sh/RTB4hfp5FFg47QC0XpnvRdpEvPIlWXiqm2nPv8Jwau7rTEcoz13MJu0
         NPdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097489; x=1798702289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qz/Gf0MeCIKnG8XlZHdNegi1IRl4sbl9+DQkaXvLOR8=;
        b=a/YpauTUe9is7wqfd5bxXin4rKKbSAAXNR+ZnKJE8hD+Mh7e2YaVtPpGcjYK4yiExJ
         bDQvJhvWE5NKI8WPFqhToTwEJh8julm79LmZt12EkC2KdB27Z9CqsvFDmPgzW2U53U+O
         fABCARJ+XcOagkA/4+fCJQ5vZX4szI7ZOIqfnXBSiTcDSc+2qIEfkOflZbwP9p4OsF9G
         +Qb71rzlownhdU5Si041TdfVDXc3gdLnHwYYUGNX1iZl4lfe9juq8QCfErgtRSwd0wCD
         rmzLEura8HL2cO/6klCeoZeat5pSnuEMYxVbg7mjaY3I98AN4FKf0DUNVt1esEJReq7q
         weiA==
X-Gm-Message-State: AB4q+uEbJfup9VJO6Lu2Tc8HbTV4bQ9RxGn6py5Yb64YARrNrECzxepc
	FaRB3vZ9pQSZjEiS7/9XrXcNEQhFYMV1YlYra7q3sY46ibNZWEKHzcGq9NOhljt13YO65Bqm
X-Gm-Gg: AZFdTZeBwSAQrnWpcv0jaxZESGO9CgvughBP5keod6tPLjXyqWTFlD7jwhaJABykCPD
	UVQcZbuZ8PhPNer7IcCcjeKgHmiu4aaz9CKJUAQXn3vibX30rcGDiu1uQA7xAmZ3WnskzdYZDsQ
	aq8WGYQnx/sjmwkQw/qtF2/02Dv3gp9Z9/s29dwg7N3DIAp7QnWF6/qAbeR8BCZ4vvgwZvuMeRm
	XO7DSma4lILVRfOirY2pLyOIYCCeGy+R+eKrygcH4ZxTfWcMy8Awh8wkkPj4yzfK4G9U/VuH7Yr
	wnutiuko/V4ciPd0/wYWNRKx9NE27F7eLTC/uI1jdVX73JMHzCTfICF66NK+tqRLxRYYzkQMoqO
	NCU9wO+L3QM7z8GyQuH0qMmA40NKxxCSYaDmPT0xufQ2JIUhxRtGj4KI3VbHn3etf2Fr/zXLXyb
	WSDqdV1YLRy8EEaVjA/jsKwoEMRlxkAp89SOwVQ8XozxocC20jHc8UBikHFSOdLCzIDWt6wPxAV
	qHEPOtLDjAkiOqpjm3HhfqSE7SI29sdbpPgMi7yhCHF7LpIDfleiyVbiaZsolR+v0GdIDeNq5kP
	y7R1VatZQUFe167HqNd7NreeJAI6sseBn9pbepuivyOCf+9yzT+mSeQ3uBz+CoaLRKl9PVMy0Xs
	YpQi8Cs1WkdtaCO8MkMqaVFJTuL/gj//AyOjZQN35CYk2mLoGm4FyJsuVkpnfW3wlA2/69FC3e2
	0xqKiXYws17stKMy1u+38+1N0SB8vahB6jDv8AddlPPYC/e06MebvGZ5dY+shSuz0GEZ5oRWZLI
	zZXn/A2gkwxrQj5Jwh0KeGe3HtuxRANoqRVlrlUJmx542GMTJ+ovyQHu8bsgNiCP5HDE6TKkFWw
	Dz95ePxZsMPgbNjYvow7k7M0cA==
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr11729355eec.31.1798097489181;
        Wed, 23 Dec 2026 23:31:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 02/10] python3-python-sbom-backend: Upgrade 0.1.1 -> 0.1.2
Date: Wed, 23 Dec 2026 23:31:14 -0800
Message-ID: <20261224073122.706846-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134991
Content-Type: text/plain; charset="utf-8"

Packaging-only release: the build backend moved from uv_build to
flit_core, so inherit python_flit_core. The backend code is unchanged;
tests are now shipped in the sdist.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-backend_0.1.1.bb => python3-python-sbom-backend_0.1.2.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-python-sbom-backend_0.1.1.bb => python3-python-sbom-backend_0.1.2.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb b/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.2.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb
rename to meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.2.bb
index 5fffa16425..09165ad1be 100644
--- a/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.1.bb
+++ b/meta-python/recipes-devtools/python/python3-python-sbom-backend_0.1.2.bb
@@ -6,9 +6,9 @@ HOMEPAGE = "https://github.com/tox-dev/python-sbom"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "d25108fe223a90102d039c10712698ce768edda94432db2d1dbf0f4e140bec49"
+SRC_URI[sha256sum] = "2c84213b403651550fe36053b90ef825346d20d69f93f56e835950b824bf13e4"
 
-inherit pypi python_uv_build
+inherit pypi python_flit_core
 
 # The wrapped build_wheel/build_sdist hooks import python_sbom.backend
 RDEPENDS:${PN} += " \
