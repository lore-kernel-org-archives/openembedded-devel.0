Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76255.1797952036638581653
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ec3dRqLj;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so1137269c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952036; x=1798556836; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRWxYqhRvrf8imbp9w0oyP5Fbm+heihynKIokG6vyNs=;
        b=Ec3dRqLjtUgb2hOUyYIY/oEj3TAHZEtF/UEnaXM7f4yEHM6LTMEM8GpKdY/wy9GX+d
         /q5A33KGrYghx4mIdk3HwnEcebzca7L1w/L2HOXdYW2Mw902Q8AaJranLneV0P9P05uF
         9plT6SV50d2ph0yY0d1WsWB63+RsQeNCD08W9Cy52XNlGnacY7fDnIkIFaIl/8TvVGqP
         Wvxa2UrSduIHKgoWpSIqi+ezy1nnLJ9o5xKqL91bIcOUmOot674/rPBPrPAhxH/qqs//
         ugzZglMOa57AoRwZ8qXMJ8oEGokF3bV66RYDRo67c8EpyTRi/ToWxJEp0BR7/Ua/my86
         pTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952036; x=1798556836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QRWxYqhRvrf8imbp9w0oyP5Fbm+heihynKIokG6vyNs=;
        b=XgfxS3o4toqXrO8I42FGQgMpseXHFYpRnC+lp6V8KlCXQYzl1LOiYOVLOuLL718n2I
         zlZ4aatGfLymUSWSQBROo5oV8gpdtI0dSkCyx2zYeR68hZznlgfGFBGUUbkbDnSdXlcR
         B2sc9cWpS5x7RO5EK08m+R/KKFLZoq1SZkm6zfIjAOwJx876B7Cya9L9+fIuekLpEuTN
         4VJfS6MVdD8RAbKeMRHf/9CiN8hvFULx1f+MqUBxtQFR+SXez+zb/Oj36ropl8yju5IG
         3kc9RMDxjC4M4k7P4lXdBzWfCjFmofGoOBwgJFLO5SEa/JouDlAuS9ia8mNHoJH2mi+Y
         Z/oA==
X-Gm-Message-State: AB4q+uFGg1h06SXDrdOz7o/VQ4pG+xs36y6CdwJFh1TLDHdTZSxnInx7
	6VXg3lQT2WaF97uaHB43msQIZO7CdJtGoixi60wLWeDGTwTh5Hm+CHfpSbkmvP7XJzCyGgEq
X-Gm-Gg: AZFdTZfcASoyD2Pj4wh9joLcbnud9CWkFSpUvZ98CIm02DhioaIdH4wt6NTpyx41zrx
	IYF1YJlOyJyW0KlQvKJDoLiJTyRfs2pBM+n+ORdpHcbJqvfEklMl9r5jCWqiiq6tPYVUGE1oZyN
	BKC7gVRlT51McCiSj6UynBPvhRWYlI6TTj7h7G3d+Uu+S4VN91Q7S3Gr9mvrlobQkv+TL3wouBi
	unaADbigyI+CpkKmpWbIr+Y5ME8KHR6kmuI7TTlORAYfrQbDF7oorchVDuBKXdYHPPUSEKv8wD7
	7HlhSwIROwxbpGmurvZxea6YPAWo5pdkM4TDuAeGyJqNHMSoZQyfmX13lNH3HatI9guZtOQBhrO
	xCbtxVAVPpVIIBrHyGy7iW3mmPt1Su1n5fXg/tyE8vidtzSV/gXITjat0ywhC5HRMtibfP9DuGP
	aR7vstPW4c0VxWYcJWZgf+93E8ZxMFbGZ8Df89wp7p8P/UvY439ppDthHKT9q1ade3gBp8ZVN0r
	LHGBhg3YqAaYqck6hilCr8QsI/jRn67vi31pVEIuVfc/KW+ljkurkS3gA71K3gqmK4bDkwgBl0t
	oNbXxNwfNKY43CiZIhNuN5sZEFNBSOlsmqO2cm6dvWiWbsWTy8Yw4hc2RhNzPJE8xfDmJC/vLHc
	aUd1HKwLAIPnnOPkiShmynHbiuKIMLBZ3dx8tl2WL7N1AaSeOtUxHliuvJplgoZHlKnHaL+2PGN
	a9UmeugP13K7QlXUfk9uyXwXJnFdfJJJ2ggTm+fL1ikzrtxgeqRj7olLq3jNPwIX3San2LQtoBY
	JyZfMtEAIgEcDV5ge+0ENI52RRK6FsSU9YQjpq+JF4GKb/UHicMaLfdDLXP7dvn0E+QfvY4XtjC
	hDm+OuoW7RsZAsbUk3HoMlD0+Q==
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr3919712eec.3.1797952035899;
        Tue, 22 Dec 2026 07:07:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm33604940eec.28.2026.12.22.07.07.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH] libdbd-sqlite-perl: Upgrade 1.78 -> 1.79
Date: Tue, 22 Dec 2026 07:07:14 -0800
Message-ID: <20261222150714.1731223-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134862
Content-Type: text/plain; charset="utf-8"

- Bundled SQLite upgraded to 3.55.0
- Pass a __float128 to the Qf format on quadmath builds
- Fix and document callback lifetime issues
- Documentation for BEGIN IMMEDIATE

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libdbd-sqlite-perl_1.78.bb => libdbd-sqlite-perl_1.79.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libdb/{libdbd-sqlite-perl_1.78.bb => libdbd-sqlite-perl_1.79.bb} (95%)

diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.79.bb
similarity index 95%
rename from meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
rename to meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.79.bb
index 54cc204878..59528ff989 100644
--- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
+++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.79.bb
@@ -14,7 +14,7 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/I/IS/ISHIGAKI/DBD-SQLite-${PV}.tar.gz \
            file://sqlite-perl-test.pl \
 "
 
-SRC_URI[sha256sum] = "efbad7794bafaa4e7476c07445a33bbfe1040e380baa3395a02635eebe3859d5"
+SRC_URI[sha256sum] = "dce3f4b6959992ed8af971042832e736172a0a4e6101e6b98435dca03a36fc2f"
 
 UPSTREAM_CHECK_REGEX = "DBD\-SQLite\-(?P<pver>(\d+\.\d+))(?!_\d+).tar"
 
