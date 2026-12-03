Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11886.1796296723976469019
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KCe0P718;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so479009a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296723; x=1796901523; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5do1HF57gCY6P/RvRuKYxp9kHaNIFuk1ucKGz1Waexw=;
        b=KCe0P718qgQbZpJZa7IQeXDTyse+PQs+dh0wQvNwii5oBKkGYcr7wtrv10OhbgouEu
         3VsKLucR1z+6sVKrJFZomSkkWNeTXZBrMuvn74thhGbo5dzNSPEVE/TZOO8fm1YWgOx3
         5tWpB20rXnbF5oU+ibBMxSpXL8leXocLhBR1R8HPat4de8bw9VpPxl5K4Uq8CYxe6rPx
         KiPZRlfTQD61UXO2AbmkzE2QkYeDnYzCKd3JfJvnKzjf8pEwXfhVFqSurpjlb16UztGx
         x+i1gjaj62tmjeWqZrdlyMcPKcMt5zpcMLb3+zXDjJrTgTZOhat/le+S4XDqszdZWSQ2
         fU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296723; x=1796901523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5do1HF57gCY6P/RvRuKYxp9kHaNIFuk1ucKGz1Waexw=;
        b=jbRm+d+I8mKxMlajld4chX+HVkUTg+qnPqTw24S2Nm7U624ESeW1tLRFKQTJP32OrW
         BpL2OLiUFLbcgR95bJs6khHBiiJ8Ur6a7LJxxSOunH0tJZ7TECHapnyKt5lFIUHldwdU
         dC0E6YGcDizvSP/f8QV3Z0HEWecjl/xndRaHlVe95dEOALVEyw/DcYXZmVKYQ8syd+Mf
         U2u65oodXP/gbUVEXJlcnGUyXqHfImfKUD7rSSp3elkVDfWs7SSiG1lgzBjcyGnMocKG
         0+rAKLGh4QhERoJkEWDL9qx0w5kEu93u/YLr4j1GR3sgVnfHdkiC4OweN8ZS0u4bppdB
         MBAQ==
X-Gm-Message-State: APuU4Z8yl6/TsOAu5dKuNahZhHyyqZBo8e9k0xTqd/OycuAGYZVBpppw
	2n3a25Uxyw9P8kFPOMUA82S0iJ/1toJ6g9dJcFrsYSZdkmpfps+jhS0xGHV8EeHT
X-Gm-Gg: AZFdTZdGuj1sHUD5OtGDrFHjlN+nAKC7NS+uBfx0sXQmKhlybTuuME0y4EkY8ow34Jy
	EpZVB0Tz2We9EkESW6q8UFwCVGx5Mgn49c1ec8f8VOIpWv7SYgbQYKbA7aAZFwX7ylX9YgtukR6
	jCnNtS9xrdqGHi94sZtE1Bm5ATvC6pkvnACo38ne3n7jxWQ+f02QKYcREib6nPfBHxHRKItCwV0
	+UrwJo37bioY/HlNZwYsjb3fRh8ckLaRKWDReIjvPP5gfeM0oSk32Etv0btG1F1Dxr1BPRxdIYB
	1CmsRfWdHT0nCcvf+HN3Kj6nqWZ7dMOMeDrZVj2rMW+i/0kpYFr+2YSZ/tnyOQr5jTsWmYl25yf
	TpeF+ZD/A/Xvf7gYXd/UNlWj+AnHf4gOYZ6AIQeQwS7sqREVJdJ2+kdVn73owwjFRNxOhUNj0hy
	c7o5Xy9qMRRL27YXEKMtMxw8ITUb2FPUsAMiRuCebcOD0/MNYYGuULP/3kTwioHNmAhu2TnOJQe
	kcVGs8jcMn0mcZSaNMaYrLK3PX42odmhYm/aYHQNSCsuDV+4doxfDyM8Y/YOG9jfEn+xOdX+DQC
	sZrn7e/3f/yNJhDkk6eQU/PygAxs2i8FeAuZRib4z+MuN3FgA6H4mrQXmB9zsyU0LCWrKxKop6F
	XJeFuXt76eCnbO09ziIsbFQ==
X-Received: by 2002:a17:90b:57eb:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b5cb5f631bmr1065462a91.5.1796296723314;
        Thu, 03 Dec 2026 03:18:43 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 83/95] neatvnc: upgrade 1.0.3 -> 1.0.4
Date: Fri,  4 Dec 2026 00:13:54 +1300
Message-ID: <20261203111406.4182597-83-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133973
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/any1/neatvnc/releases/tag/v1.0.4

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit b3c3708cf6360ded190aad033f5e0dc91bd849ae)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../neatvnc/{neatvnc_1.0.3.bb => neatvnc_1.0.4.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/neatvnc/{neatvnc_1.0.3.bb => neatvnc_1.0.4.bb} (95%)

diff --git a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
similarity index 95%
rename from meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb
rename to meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
index 68272dfb07..44e3b156f9 100644
--- a/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.3.bb
+++ b/meta-oe/recipes-graphics/neatvnc/neatvnc_1.0.4.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=94fc374e7174f41e3afe0f027ee59ff7"
 
 SRC_URI = "git://github.com/any1/neatvnc;branch=v1.0;protocol=https;tag=v${PV}"
 
-SRCREV = "783437adc56c2d7ce2cac1ec584acad798594267"
+SRCREV = "ffce32d6d04e702d5d8055e28e038c7f68a0caf4"
 
 
 DEPENDS = "libdrm pixman aml zlib"
