Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51522.1797864962233708484
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sv+tKZT0;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so6237398c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864962; x=1798469762; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z4dWSe/yMcfT+OsjWg2v+k3USsHkERIJfSYi+htL49Q=;
        b=sv+tKZT0qLUHOpeOEvtEAQvt7D8tDOXCrYwwt87/07iJniztC01uDFyJwhOLgNdcW/
         TsYQB50seiRY4HqXilw5bPIeapf+k4fz1/Pi8EWNDjU7oBMC8U0cYPZ8NzHsJX8tmtpP
         uR9Ts6w0h47xbUQj2PN+rXyrVPAbbiPL70qmXKZPQzNUbfJorkBj+Ue0aVe+k+/CZ2iU
         mrO3oOIFwTdUMdqxOOiZ5S+Pt3LGqkED7lTwWhQusyCKkaSzEcvJkFZ/OV1mS0j69C+V
         HgS1bAjAYuTRJM15toWbR45+1mK1+Y3Ee1tKaMx9fivzwbrG4FjgGoZusrtnPo+qDPzS
         lNtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864962; x=1798469762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z4dWSe/yMcfT+OsjWg2v+k3USsHkERIJfSYi+htL49Q=;
        b=FG2uALjuNgVlNgqRGb0Je14+Z4pOh9K9o/XVVueNdgnlKpArZ8NtrgshaJtY4+PLFt
         6Z3BskQA5AeVHFLPSbnZwiKtYQWFmD/v9jzpF2X3erVExlX4duAsqC66EfFs2r8IK3Z3
         cbAw+m7eUpoQhAS6HDAm1UuMJp+Th1Q8yg7dos8H5xM1yOWMbHvAGXo7sQ0vZ+eCkJL0
         mYftiArkx8JRrFYjZ1RLwBlrbuXJ9r3T6L7OVyvHNvo5RIwq8WvTCCTGHVbVBDplmkXi
         dIw0dlrkZ2aeBqUWQ+iT3rdcB09MM8ZB0hPCT3r48dVMtNIe2yFgYkG4P/9NkxobBn8Y
         jwxw==
X-Gm-Message-State: AB4q+uEi6fXDz+fjSkfw8O5Qyf7qDMH6u1S71UY21axkHDMjSquXDj0g
	fm6ktxs57iDcAgh8rt4LOarJUG4gM1GKla4AiiTmnRnIgecuFnp7+V3aDkaLgmNINwO5eq0x
X-Gm-Gg: AZFdTZdhK5FIR72U0WVswmK4hkJ00LwLix3gdzFw+aQ5j9AnQTyGrnUQf62RkGnJq6O
	kwyW2+aSBzT79qFRqGygu1GW3yVWgaUDLwwCSNM9kIueU42rbnjdkeck4lRzQyR6JrcjZ5BIXDj
	n9pV1O+A204iq9FTXhg13YFbs/mKant/8pxE9ZulV9yheynf0hbADmWjb+qALPdxY/VdCxMYfbv
	ZI4qU6NGiA6SQHKciOGY2jh106V2VvdFckOvE/nlRNzFdo1DbIWjkWO/UrWmKWJPDldOhfzmgfF
	umEIacmoq5eujXuacl+cmIDOn7ivBTy2Dx4zzH2vEhtlUDKV+nYxLjA45LwehnO/EYmzMll1QeR
	RFykVkQDqar27oaWBzc9pxAnbK5cCxJrrggRtP/Wpj3jbrsKiKIvXwKRo9lKw1tgk9QAtzcyIuQ
	LVdI8TFSGB6Wgdji5RostHA4QvmkMlxFoTHYY/FKlPcXlp4e1x0UlpUYki1tZ+PXSqq7/nnlF24
	xmQlyYQjjSBV4KJpVT4IGYdAP6REgckFl5oyyocwoS3ywJiecaVteEMSaGae283qCaWAvhiC2x0
	bKoo7L18pxcLJivIKvRxFgJKpGhSqCXzIMENNqTWISexRW4w0ADLd2ZYeN85q9gEXlPllp76iey
	S0MJwPeWwO/K+uryq0GsE57Uth8SCFSU7hIiJ1pU/zBJ5ufTVSfy4SQ1HV9K6yoSim+TkFV6euM
	Axh1abR6NvPy3tOPggmOjqcbt3pX/uNpYh3AA4R6eZ2RGHewQuR08NyDnKCH8qlJ+g7ZHe2jy5w
	nA+ZsehC6yfD5lscoeiWGt/HhSi8v6aA1az6VikgG+Lt/1GQQoQz2iNHuEGBXhzKJfP4rLq8wVA
	fqoaFdSQt58hRzGOlm/ErY2fdg==
X-Received: by 2002:a05:701a:6989:20b0:1c4:52cd:f658 with SMTP id a92af1059eb24-1c452cdfbcdmr4029602c88.26.1797864961487;
        Mon, 21 Dec 2026 06:56:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.56.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 6/8] tesseract: Upgrade 5.5.5 -> 5.5.6
Date: Mon, 21 Dec 2026 06:55:52 -0800
Message-ID: <20261221145554.4042684-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134769
Content-Type: text/plain; charset="utf-8"

- Fixes many crashes, memory errors, endless loops and long run times
  with crafted images, model files or parameter values, found by a
  security scan and OSS-Fuzz (upstream asks all users to update)
- Faster LSTM code on ARM64 (NEON, SDOT, i8mm) and x86_64 (SSE4.1,
  AVX2, AVX512-VNNI), for recognition and training
- The legacy engine no longer limits the seam search of a page by
  default
- Source now ships an SPDX SBOM (sbom.spdx.json)

Add UPSTREAM_CHECK_GITTAGREGEX for the X.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tesseract/{tesseract_5.5.5.bb => tesseract_5.5.6.bb}       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/tesseract/{tesseract_5.5.5.bb => tesseract_5.5.6.bb} (84%)

diff --git a/meta-oe/recipes-graphics/tesseract/tesseract_5.5.5.bb b/meta-oe/recipes-graphics/tesseract/tesseract_5.5.6.bb
similarity index 84%
rename from meta-oe/recipes-graphics/tesseract/tesseract_5.5.5.bb
rename to meta-oe/recipes-graphics/tesseract/tesseract_5.5.6.bb
index 0f17b35f9d..d243b5c595 100644
--- a/meta-oe/recipes-graphics/tesseract/tesseract_5.5.5.bb
+++ b/meta-oe/recipes-graphics/tesseract/tesseract_5.5.6.bb
@@ -5,9 +5,10 @@ BUGTRACKER = "https://github.com/tesseract-ocr/tesseract/issues"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "4292f6890aa86ef64eba32090358f40f69dd6d28"
+SRCREV = "fd17c671c51d6f752f5497345b8cd789297042a6"
 SRC_URI = "git://github.com/${BPN}-ocr/${BPN}.git;branch=main;protocol=https;tag=${PV} \
 "
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "leptonica"
 
