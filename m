Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24508.1798190956831840299
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O/FTv2In;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2468a852dso1599003b3a.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190956; x=1798795756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sL5unZiY2dvqlQWKizXV2+ilh6OonD6YUwwGBCAiO1w=;
        b=O/FTv2InqEHX69g97s+S9Gt/RhRSqrGIxjugxmAKI78bUElX7PUPIDZVQxywupiM5W
         zpBc2KaTNllDd9DjjOPBx1n26EcaAirsTGR0nk31wJdo4ZYwcIL28Mm6IcBAfs9+P1W3
         FipgNh2jl//o+2HSMeYIHNYS4AVJPMGZ6n1YbAcrcofsqJOd5jbwi+1jwcapo4vw9kj4
         YkI9hz3Mz1PH8tsQspItJNYDcVkthp2Y+dcDTI1WZ+CnoObbzHvf7qmtoPEiZ81h1s3X
         5TNKSgOe9qi2QsFIxeo/mG1cWVcrNEK3V9R+uqT/YH67ripuCxWVCvugNUYZ0Hk5j3FO
         9cIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190956; x=1798795756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sL5unZiY2dvqlQWKizXV2+ilh6OonD6YUwwGBCAiO1w=;
        b=Ub2CodfxuR9TnRhoB1rYh9g+PXfBm9ZS/FMF8/QzbpltqWH7u/OH7OUONKK24zjLIe
         iRt2VfkI4Hu/yxOLWAXFF6tV6kqvq7V1CaiJ7Ta6Q4kdsKgQAnR9mRKLBsFJIwryxrz5
         mlDjAgtSRb5bw0RPBw7ZVltdkxawEr14toI552KUEXvQKWHXBRBI4k3ktK1tDcNZ5VyV
         JgtqRY2g4+7ijCBzsN9uQBE36jZV888nRWZ/T0B0e0LGEujRIt441mQp6I6Lhb5GBWLj
         Naz4WxJzuT3JUosbO9EXmtRc6UGdUnzVJS2vgnD+aUk84lOLNGCQSOe3XUZTicU286NC
         gqCw==
X-Gm-Message-State: AB4q+uFMK4ri5PaezjI+u4HY+GuWgPVIIuwELryWkuue7BdSoT8ikSKu
	LOVo5FMn+U/dnr0DUDv8ybeDSiD6ZJKLa7KaLzLXLs9xJzKL94kuN3zhh9WWPg==
X-Gm-Gg: AZFdTZcqTtCGzl8slfgwBMmFBf3qNg48Z5mc2kljUJzk42D2VBknP36lAWSOfSu+Bh8
	rKsoQTp52TQ1qXjkHf7DEeJxUU0EU1J2uTcpP6ZDHN/TCh9Z9zMyWnWI/zW+VyN89WaKByIRW14
	s8XDTCX4/+L2dnzrem2fULRj3FW2+ftLBmPD5eXR8fs/ef98TOHsUy5Mr0Ty0rlpKYSpkxE4h9F
	xjUBvA6QnmRZytyqOfn3UtUiZgk/9i5IDnTWJ6kjFyjQXzgIQwyZj7N+3BM3ecM244dyjoSbVhx
	tV2lbGdZRW4XpHf2DSiIHZpP3oCa06q+nIO7fX3KLtpQs3o7QQQIyToiw0aTfvLdh0+P01LGyXR
	4Q7Ob6mAnhtz8zm/rI2CXnEP9es1EtLXWvV8+GeUyX4ADMCQlNFRFkfCvWBNTshuP8eYkpSFldr
	NFiIipK4MF4+h/BOqRy/vvyrFTcSe4Hiw2gzqcCs4pnvlb/nuwjj/cGJwwPmiya5yblX7Wc9xwE
	EoQECw/2ANgAHEpYAPvi9ol83nQwAg82QhLuIwKGP3CKsRfwRYXc/21QC4RwHx1qxIYcpAnykkg
	/9WCXsQBHMfJe4bZ+H2xULTKFThQfoXDpfyygRII9QdZ+3DtvjhonKhxDFl/BssrjHv2l/9U7x0
	/9u7U1eNoUVXuOlSAXAKdkA+9GoVGsVuLPxWf2DmPLtGl
X-Received: by 2002:a05:6a00:2e95:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8f274e06bc5mr9081812b3a.35.1798190956201;
        Fri, 25 Dec 2026 01:29:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 10/12] geos: Fetch from GitHub releases
Date: Fri, 25 Dec 2026 22:28:40 +1300
Message-ID: <20261225092842.1485070-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135032
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

download.osgeo.org is slow and intermittently returns errors, which
breaks both fetching and the upstream check. Fetch the release tarball
from GitHub releases instead; it is the same file, so the checksum does
not change. Inherit github-releases and check its release tags, skipping
the beta and rc releases.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 50124625d7e353ce30dce7183e931acfde3b5cb4)

Updated SRC_URI sha to match blacksail branch recipe version.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-navigation/geos/geos_3.14.1.bb | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-navigation/geos/geos_3.14.1.bb b/meta-oe/recipes-navigation/geos/geos_3.14.1.bb
index 28a620c5bf..8b9efcbb10 100644
--- a/meta-oe/recipes-navigation/geos/geos_3.14.1.bb
+++ b/meta-oe/recipes-navigation/geos/geos_3.14.1.bb
@@ -5,10 +5,13 @@ SECTION = "libs"
 LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4fbd65380cdd255951079008b364516c"
 
-SRC_URI = "http://download.osgeo.org/${BPN}/${BP}.tar.bz2"
+GITHUB_BASE_URI = "https://github.com/libgeos/geos/releases"
+SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
 SRC_URI[sha256sum] = "3c20919cda9a505db07b5216baa980bacdaa0702da715b43f176fb07eff7e716"
 
-inherit cmake pkgconfig binconfig
+UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
+
+inherit cmake pkgconfig binconfig github-releases
 
 PACKAGES =+ "geoslib ${PN}-c1"
 
