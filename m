Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10949.1796863806687344810
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 16:50:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gydts5HQ;
 spf=pass (domain: gmail.com, ip: 209.85.128.176, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so11786167b3.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 16:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863806; x=1797468606; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FTDsAeBVYPG6NzA6AVnh+2ExT5KuzSARw4FpfQ4KXAg=;
        b=gydts5HQCtEjRksNAwcT7DlD4zdlPXAgyzJK+LnFbYaTBgyu0O/Kco6OxGxY6BQCD1
         ImLxU2LtgGTmGr0zdgnT0B1XMuCoVSvBjCD3JKmT6qgsAOBbucbwmiOVOX88dhGtoLay
         /5aha69jmJGKA6Xb9aXzNbXVf48psTBPSrA86IfpnoJsPuTn/9xgw/HlI/Bvh4CDAG0M
         P2E+MEMe7z081Znp3olOyj5KnpvJTSzGtCyAl2i4lhGGJDv8OTHMwNPgBsNfNU+O9kDn
         oBrMHr4YXkNn3F18fVZ1W7uK1mdyWj5v58g5vucPk0eKdQhaXBLo0ssnQZv+TTgCSEDc
         aMGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863806; x=1797468606;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FTDsAeBVYPG6NzA6AVnh+2ExT5KuzSARw4FpfQ4KXAg=;
        b=W87evcZhA3XJJv0HM3Sja/0FoOJmrDzbpPmphgd8XyLxbyzjlZjszJii6wO34tqWvT
         c7EcgG6wVUKQU6JVaa/QygN0gYur7M/HYyo1NNBHphA6/7fh+rahL1/3fci0RZJNM0ll
         jPk6aXtxV7nhLgh3idRZeyhdNdPT8xBKMHliVTHtRU0PDIVA8M35Xq6Dz7G8B7LtuFxw
         WV7vByNXJUwmYiJ3DxmAJbRkMbS6ZbSQaS6NkVb48EVPWxqpUPtNGwDJKdLIN777LoMn
         vyZRgrcCLO8pjtNKq1H4WgddgRjpjz0UCQk6Zlvd+D9Bui9TJxLj+iAzV3OeSwy7YAUU
         W1dQ==
X-Gm-Message-State: APuU4Z/+7pH5RAweZIUEsmzfBIO3Kgg1QwOD49NilcLCPCaCXXxbRFgv
	2rMZWYI06nHhxLKs2i8HuMpoOGwoy4CsW708M4YfWeCWTKZ9hzAbjUN3mlrBjADq
X-Gm-Gg: AZFdTZeAEChvjBkieXzbDpeoG13P7xCuae1/Gmz/Fylney3+xE+m+Bk6ui1bh5gAY5g
	t1IEzfNC/UrMvasiDFC4r9iAyJDY2R3iE1I6KruFMVqfRSIoPK8hak4K9DZXUxic4ZWu0d10Hym
	P4pglniflHCnj5UZJ02aymqVbnzwTcZD/VKJMXsF+TODuSdmQgXtvrwrz1liM4npdsiWQnesKJX
	1aOhpYEXAkV0AihbTDsAxNSWic3d4Wd7qmwF9gz0CHgt0/FM/lB+LWwuZwSoqV0VhbG+USzGRKQ
	+eNLopNl1s2ZIreiWtnAF8aUQ2M9kIf4U8niObcTGWGCJYkhqnAcL7rQusBnAOZObo94KxYNd2K
	PQCN/ZT7k8NXvUenwefJnr61ecbhr73Xoz5+i3EIzrd+sf0IsuA+WEC8aeFfb/4K0ryGPaNYJ8t
	+7jNIeqMPQmYqIxGDnH4eZdWlyhTmZj8kFZoXpSII8tIePM2wk0i9Qj95Bqr96lJwZXTDp52AaP
	DYTvuDFe5On7S6/Z1INXWhEiwNSazt6gPtpYU51Fj/02S6T58cmWODPRE1PVVsIPqcIPQheCksE
	0jwdc6GXkcPOHit80UmycWS+NGXanyqy2BtKhEinK2A+jtoSVGKSMaHaN5yVzZH6ykxCi2cMGP3
	xjSSNnQ+zTbBQkzs0G//U8k66L7ME11un2LD0OZRYm3KquAI7Ag==
X-Received: by 2002:a05:690c:4002:b0:8b0:cc24:f7b8 with SMTP id 00721157ae682-8b735bd0fa7mr17351717b3.69.1796863805641;
        Wed, 09 Dec 2026 16:50:05 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17231207b3.17.2026.12.09.16.50.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:50:05 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][wrynose][PATCH] nodejs: upgrade 22.23.5 -> 22.24.0
Date: Wed,  9 Dec 2026 19:49:55 -0500
Message-ID: <20261210004955.7304-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 00:50:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134264
Content-Type: text/plain; charset="utf-8"

This is the December 2026 security release.

   4 high severity issues.
  12 medium severity issues.
   1 low severity issues.

High severity issues.
  CVE-2026-143941
  CVE-2026-143942
  CVE-2026-143943
  CVE-2026-143948

Medium severity issues.
  CVE-2026-143884
  CVE-2026-143936
  CVE-2026-144275
  CVE-2026-143937
  CVE-2026-143938
  CVE-2026-143940
  CVE-2026-143946 (only nodejs 26.x)
  CVE-2026-144276
  CVE-2026-144277
  CVE-2026-143947
  CVE-2026-143949 (only nodejs 26.x & 24.x)
  CVE-2026-144283

Low severity issues.
  CVE-2026-123873

https://nodejs.org/en/blog/vulnerability/december-2026-security-releases

Changelog: https://github.com/nodejs/node/releases/tag/v22.24.0

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../oe-npm-cache                                                | 0
 ...oe-cache-native_22.23.bb => nodejs-oe-cache-native_22.24.bb} | 0
 .../nodejs/{nodejs_22.23.5.bb => nodejs_22.24.0.bb}             | 2 +-
 3 files changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-22.23 => nodejs-oe-cache-22.24}/oe-npm-cache (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-native_22.23.bb => nodejs-oe-cache-native_22.24.bb} (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs_22.23.5.bb => nodejs_22.24.0.bb} (99%)

diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-22.23/oe-npm-cache b/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-22.24/oe-npm-cache
similarity index 100%
rename from meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-22.23/oe-npm-cache
rename to meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-22.24/oe-npm-cache
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_22.23.bb b/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_22.24.bb
similarity index 100%
rename from meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_22.23.bb
rename to meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_22.24.bb
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs_22.23.5.bb b/meta-oe/recipes-devtools/nodejs/nodejs_22.24.0.bb
similarity index 99%
rename from meta-oe/recipes-devtools/nodejs/nodejs_22.23.5.bb
rename to meta-oe/recipes-devtools/nodejs/nodejs_22.24.0.bb
index 79a2d91020..9d40bf5f4d 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs_22.23.5.bb
+++ b/meta-oe/recipes-devtools/nodejs/nodejs_22.24.0.bb
@@ -39,7 +39,7 @@ SRC_URI:append:class-target = " \
 SRC_URI:append:toolchain-clang:powerpc64le = " \
            file://0001-ppc64-Do-not-use-mminimal-toc-with-clang.patch \
            "
-SRC_URI[sha256sum] = "6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a"
+SRC_URI[sha256sum] = "96126a642227a60dc2c2b30d8ded771141da9e126903618e6ce2a6ac6d452102"
 
 S = "${UNPACKDIR}/node-v${PV}"
 
-- 
2.43.0

