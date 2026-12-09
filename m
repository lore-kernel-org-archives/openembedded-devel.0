Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11273.1796827255828440321
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 06:40:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mvkUx3WN;
 spf=pass (domain: gmail.com, ip: 209.85.128.174, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4cd576f2aso6319797b3.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 06:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827255; x=1797432055; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8JBGsxQ8d934jsA9sHdbdweVwfdyUmDzzg2tf87voMw=;
        b=mvkUx3WNmjUNyENTdwLtJHIXlOTivl4+X0MC+H0AZkFeXyD+cHY0MhWfyiDEo2XNO7
         zfg8vQUXJZlbUtjNdZowYxHbSFDpzOn1HNtf3qQh/MRkcdVfoGKOHjHij5OHSxutgpr4
         8VejRZRyYpWzQKiKxrvyF/wWBBq8Lo9tYGW94Va/nJrJwlVSJtCR6k5UFZxAx7KnW25w
         OHR2r7e08zWSWMcGE19rLQ7QxvsWm5G/eVP74ycO1uhDqidlJ0lgGXNgWF5ku9R9076V
         47Aov1LM+c9ncm7D+ADy0ZBJNMaVB3BAc7XRdxZjGvl7lpz9xEzN/MvkAmwDC6GrGmEN
         gL9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827255; x=1797432055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JBGsxQ8d934jsA9sHdbdweVwfdyUmDzzg2tf87voMw=;
        b=cnPYMv0j1zPgeROIQWRVSlOnJ6hQJcfSShmr3AcDQUyh7UHKpe2lNw8k0MF8S1mx5r
         Gld2NwRFTMoCVW/QKmf/gWgtE5iMXTEl2djXZwao58PzvJWBh+AYSEamHes5z7S9oont
         vCEtG3qADozUWEJ1eotiql2Vg1MCKPcEBtjmyPxeX8YY3FpJZZvYroX8W3wvCEevsWGg
         GVhpRA6V0qV2W5DbTSrC49WsJlR+BMB03gAkE/H9r57pX0uzrrXLkAracAoOrezKh0am
         HiRLbbVH1MBG1gRFIc17yw/h7QHMXBAnFOwm19aSuz5DWA8W3SgQZKGUI9BjK2ev0VO1
         W9Yg==
X-Gm-Message-State: APuU4Z+PvhlVNmCJD/bMqRXGS3HFvhtyFOTiuwXic6TczhxxBZflgQR4
	n9wcl8LpBbbR+kpM0jIsVYVTcia46nQpqcjXr2eLNvpa3rflyzhBWmqvk2i31Tnz
X-Gm-Gg: AZFdTZeO23rIlLTOjeDwTAY+KIm8I95omw09VfN5om/3R38BYMFlyuoXBDBKQOyZaS+
	1UurZlfocssAQxmzReSD0iDZeuWJvIkSfqFkd0Qmz1rm2BbpUT6/tPQhyo4PDOYBa3CD/2+8SWj
	qOwZxtqtOntZ+6WEcNGFt2r2Au+WjwGQhE42gt4yLSWZo1Q08BCYeGahFjVBbq1xMeKnwGPUDsK
	uM+zxYqD6Hz2j//sHairGIv4iSHi91YvA1VoysC/MDnzplyiwwU3thrfZP50v2V8A05F/70T1Mf
	uQxTsqbVvxPfrEF5aAjLD9WDn5hHMM6v3XpQvmPB8JIfd/yK/Oc8x2jnWZGCaxaRrK+T8i+tBx3
	lvmc5AB+vqrSAnC1EGFtmrZlOFmF/BFG+MArpT7oPf6RMIwah7AVSTneo3pP+cU91gO+wDOqk3b
	8zy8yEIWXmynP3nUPd4NU5JkRAqDzvREC0eNJHcbQwBNo38x6EPvETvnxpzIA10B7mm5gO1No2O
	uyMcxybz2SpCTcqEhwhq2m6jiSvoPyr9iRUb0444bETVx8gLibuQXiKAteI/4QTVfBpzHoO57bu
	ctAfdOkGGYzRilQ/rPWHWapU1IksLnC0ClWJa+6cvvcXfi0sioVMgsOS8/0VnBGIxx9NAfAyj03
	UAeIgSUioGLAPjXm1aFGcviizjcM0dARwR3mjYRoZ03iiJKtYXw==
X-Received: by 2002:a05:690c:c6d3:b0:8b5:6ff3:3413 with SMTP id 00721157ae682-8b735ade5a9mr11615917b3.48.1796827254826;
        Wed, 09 Dec 2026 06:40:54 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e957csm10618577b3.1.2026.12.09.06.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:54 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][PATCH] nodejs: upgrade 26.14.0 -> 26.15.0
Date: Wed,  9 Dec 2026 09:40:11 -0500
Message-ID: <20261209144011.1219330-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 14:41:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134259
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
  CVE-2026-143946
  CVE-2026-144276
  CVE-2026-144277
  CVE-2026-143947
  CVE-2026-143949
  CVE-2026-144283

Low severity issues.
  CVE-2026-123873

https://nodejs.org/en/blog/vulnerability/december-2026-security-releases

Changelog: https://github.com/nodejs/node/releases/tag/v26.15.0

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../oe-npm-cache                                                | 0
 ...oe-cache-native_26.14.bb => nodejs-oe-cache-native_26.15.bb} | 0
 .../nodejs/{nodejs_26.14.0.bb => nodejs_26.15.0.bb}             | 2 +-
 3 files changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-26.14 => nodejs-oe-cache-26.15}/oe-npm-cache (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-native_26.14.bb => nodejs-oe-cache-native_26.15.bb} (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs_26.14.0.bb => nodejs_26.15.0.bb} (99%)

diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-26.14/oe-npm-cache b/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-26.15/oe-npm-cache
similarity index 100%
rename from meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-26.14/oe-npm-cache
rename to meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-26.15/oe-npm-cache
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_26.14.bb b/meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_26.15.bb
similarity index 100%
rename from meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_26.14.bb
rename to meta-oe/recipes-devtools/nodejs/nodejs-oe-cache-native_26.15.bb
diff --git a/meta-oe/recipes-devtools/nodejs/nodejs_26.14.0.bb b/meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb
similarity index 99%
rename from meta-oe/recipes-devtools/nodejs/nodejs_26.14.0.bb
rename to meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb
index 183fa59f35..b070557722 100644
--- a/meta-oe/recipes-devtools/nodejs/nodejs_26.14.0.bb
+++ b/meta-oe/recipes-devtools/nodejs/nodejs_26.15.0.bb
@@ -35,7 +35,7 @@ SRC_URI = "https://nodejs.org/dist/v${PV}/node-v${PV}.tar.xz \
 SRC_URI:append:class-target = " \
            file://0009-Using-native-binaries.patch \
            "
-SRC_URI[sha256sum] = "41986f2c0cca26730f1861865b4f2ef51b15abc16865f564ca20f87010aad622"
+SRC_URI[sha256sum] = "b41e7fba2d7ecb25d3a6155bb6a4308023ac1df783e05ae078d3e24340235f4b"
 
 # Even-numbered majors are the LTS lines
 UPSTREAM_CHECK_URI = "https://nodejs.org/dist/"
-- 
2.43.0

