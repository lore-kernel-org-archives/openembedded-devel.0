Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9389.1796284331061897160
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wr/7RLa7;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2907341a91.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284330; x=1796889130; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J14T1UEbniXp58BAe53geFXUq8aTO80Fu9n8StXtr1A=;
        b=wr/7RLa7ZmCklBQSbTYw5pTRmtPO+CW/bKpYzUEPglh8Z+OA4+6VE+D6xHpjXwj5wU
         MgVXZxp5hnGx0AMbFctLpUl0DjLzK3LYwt2AZPyyKOkSWMhrYJsESu1TJgbrYlpcjM4Q
         WQNcVszM89woD0h8lAKwOThXLldIWjeGgYZZJ0gLwVxEsXtLYG1mcJmu9hwgOoVZorJW
         lBycs4DnG+kMLi8OLQCxwh2I1eRh3vUMAucEDABSXs9Qfc3032PAWUJA7kcNPGP1x+0W
         uTNBiGzB4laj5KpXUbHUSgVOAzIgTprBBJIkzJEKlbbrt+NlS3GhgqsDoKUGLVz3KzmY
         /AJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284330; x=1796889130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J14T1UEbniXp58BAe53geFXUq8aTO80Fu9n8StXtr1A=;
        b=sf3dqNSIv+gOrZUlQlfMF5aB8KehboonrQgCyRlB+WHyixGG5AIks85mrhzC2E30YA
         RIeGqb+eFaVhYw9f0RWSQVZaF0romaEXA6oNK466xJZGQRiVj9t1sV8hzv3Lz6XRFGOG
         IaKPE/T10RU+ykVWaQAfoXd1zRRp0RcDQYTmXrJtMnnfi1HFxav+KDPbGsBXklEOmyka
         GM5knAH7FcIyMXxzYjBJj0FnwdPegw+71mpo317K/Ak6EaqSDArY3T71474QTzOLYcSW
         IA8eEycCq18qmW0NZggekVIrVfoz9mfxKew+rb5WvjCh2mVVLNL0hsxDiQIWeBIlarRD
         XJxQ==
X-Gm-Message-State: APuU4Z+RP/9nOhXhZeXDBxTabwi9ovuKxg88uwwib5XcBmzJ+1tLejJm
	elM1H+YVrKx+6qeUFaFM1hrXMwTHWTFPV/teqvj0DUxnlhgqQYXRlOyMOvEPpGmV
X-Gm-Gg: AZFdTZft2ENBd3h+o5Jsh4sKDxVqHNtg5l5ZCxAhPEXSaSQ3bu7bTRorXbPcKlM04LL
	rSp3OAp4ypKDeRgKN2is+CT0BdiliKNxcWqxrziaRGsM/rP1tVYmItzM/uH8CBgFMJSrKrDSYEJ
	cB6hKAmseudp3Esb4GQyGQCdtaJSJdtzFYwY6AcB8LT0+CkE55Bl7G2CdtzoEDxcWWyIZOjP9K2
	WabIlwYXD8ETjh8Pn0ADaiBt404U/Xq+QU5dZByJXgFiMXTVgUqRvQx/XSuwET5zrh0EXA0Ley3
	5vSPWPVZwVvM4s9WC/x0g823NKccP+o11CP2ZeWBRckTBzgGeg16suoWVZ+zYPvgcueg3lFlSgW
	7izG89wIAh2fH7klIUyZbZPsuNBqQWehSAQrk8cZB6d8U+AlmH3nzhrUiIKhK//r1JY4gQj6k3x
	14MuT+dizvYrFJL6z+NWVhQdkjd2XYoWRBfmLhHk8M9uM9teRa7bl58ut6FEf2zoBZTo2RRkIQy
	0leGwD173eAnvPeWi/qrpwmkS18MPmOvd1OOfpX8fKZLT8zPiSZ0vCAZruKjMSa9PNBhGQt+MXz
	t9ETmhTmmyNvYZ76Cu7RCUeKEZFaeo+i3ntE5Sm37MTUx7Yfzv7Wvhqu7E3GanD9158F/I/I2Sa
	LuYxXnU1++487QgfxFUzKMKUcwbT16HRrXPqIyuZ5NaROQX68f+mtKLQUDpZSk6CaS5PKo1JAMR
	TrdZ4aRfxq8s0jKYNax2km+1KOJRZmuw2/fZsTDf5rJ3iC45EYJbTFh0+VhVXuO0R1CK+JavECp
	ivHSETZTKTfcNSMYkKzzxkZDpVgmFepZG9S+KmyK3M2X3XmIVSmtXzrnSk7wfOxRKY+1AuStOYw
	F0FC
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b41c97c45emr44932928a91.66.1796284330370;
        Wed, 02 Dec 2026 23:52:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 06/13] libsdl3-image: Upgrade 3.4.8 -> 3.4.10
Date: Wed,  2 Dec 2026 23:51:54 -0800
Message-ID: <20261203075202.3404502-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133870
Content-Type: text/plain; charset="utf-8"

Stable bugfix release:

- Improved bounds checking when loading XCF files, fix a memory leak on
  XCF load failure; fix a potential out of bounds read in the LBM loader
  and improve LBM HAM image validation
- Fixed loading 16-bit grayscale PNG files and grayscale PNG files with
  less than 8 bits per pixel; handle tRNS and grayscale in animated PNG
  frames
- Upstream now notes that the library is only intended for use with
  trusted content

Add UPSTREAM_CHECK_GITTAGREGEX so that only release-X.Y.Z tags are
considered (prerelease-* tags also contain "release-").

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libsdl3-image_3.4.8.bb => libsdl3-image_3.4.10.bb}       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.8.bb => libsdl3-image_3.4.10.bb} (81%)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
similarity index 81%
rename from meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
rename to meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
index 4dd1cf5447..aca72a73c2 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
@@ -7,7 +7,9 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=df8f4d887d3997f6e9cf81bb7f43dbf7"
 DEPENDS = "tiff zlib libpng jpeg libsdl3 libwebp libjxl"
 
 SRC_URI = "git://github.com/libsdl-org/SDL_image.git;protocol=https;branch=release-3.4.x;tag=release-${PV}"
-SRCREV = "0891fc30428b518e7d018677bd6fa95c1a50f4c6"
+SRCREV = "9c8724d8d375b5576571ab1da7dd4ae384406308"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^release-(?P<pver>\d+(\.\d+)+)$"
 
 EXTRA_OECMAKE += "-DSDLIMAGE_JXL=ON"
 
