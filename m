Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26999.1798678714205734207
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YE4BtG9V;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f262056765so3801036b3a.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678713; x=1799283513; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzG2IZw28N1wxeYDLinaKSLGlQE0Gd0xzUV/x4eqhF0=;
        b=YE4BtG9VEC0wNPCQ+EXvaBRGgW1DQsklBkdIYiR1Vmr30HiC4+ACP3+YlK4UVBBYgd
         2LLPfORZYeFa6RjgbV3GBPdLqdkuhOvT8lpXW4xBtwrofQom6Urx+MTcY14n+i3UdLNZ
         N+qgCiJQBzHo8/bxXJLmukGgu1i+8S9MEsAUvFiofd4xv/eSAomFD55QsXVxWrhVsgDU
         Zk65YGNVpIb/9MZR5M23f458Y112ljcoNSZRiC6Pj6wB17LJ5ksfl6lxUz6ERpsNvZi1
         ibPoYZLRvQuKqhWwZh+KGcwB1u0t1duGLaiEUkw6Qre1hYJG8ElNGo9YYi/7D1DCYPx/
         OXVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678713; x=1799283513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzG2IZw28N1wxeYDLinaKSLGlQE0Gd0xzUV/x4eqhF0=;
        b=2VdQz1fhwgxYFY18oqpnYnxQ4TFqLmzwFtLwSar/Qyk6S2k2xxkNeSAQc4Wzsnq/Eb
         YAbXnjgim3Pnnm4dUdTPqN2n6ghaPkewBF2G4BFIOQ41fuXFcPwWdmIgFNcDZ45tZg1N
         i6qfEo5UXIx9k+Vm61boNhFkzjd4KB8Wfg8nDP5cOhqhV03Qk49vc9TeNQAKTShrouKx
         hwUsU1EswdFBO8a/ijuAYSN5iQtnsaZjYuYfP59yrDGR1GXKWJQMKzIy+uk3V3qJ3bWa
         Y8ePE0MXa6qYZqi8ntpItYJ7eLz8HifwlG5nIMJQYGkjTlv8txV0IYBwGVe8NBipvlXy
         3NSQ==
X-Gm-Message-State: AB4q+uGNVqSRW2zW38GHAOxGjWrjwPyXPSiMkAXo5X3NTev+BgEpxwmN
	ERJr4J6xrvRxKcSNclSXbv439PE1vZBsBuTU7FhcWG3VFUOzWSEGMDKzBUu1g955
X-Gm-Gg: AZFdTZeX2sWJIXB8tYcmIIiHYON3VLYiURAJZf34N68vOgcrVGcGR/fDVcGs/6Kat3G
	4XE49FIJlLIKzM8cy0jALuZQuhWIPKENqYgPJ7kpw5i0wfAi1UBGurJaRSCIu8omTA2IMaSE24T
	cyjxwnjAuWmAMxtmF8dJcVnW123gftF+1/ABu/1Isbhx20jBg8dwwtpmNWbDlyJTQ/c9/khowm3
	5Y/8BnXrY0OXhNP7mE/b/M916T9Lg3NyHVWuFwoIkCld4/kf/6qWVWuIHQzQTIAu9PJKMxdOx9c
	Kw1kPHanS6IUooSUQm7rQbumYM2AxhKcXQMjHtcFJ2dPKAAnyoWy6gamrFOcOIhA8XUPfLzHCQU
	VPvJDz94e2R4vdYKNOTwXbQAGp24t0Lw01bQLsW6UIAGi8Y0FnipB5rx4TDIGb7OUhe9gNAa+f9
	PBip2L/y0m8p3L4CSIgWJp5NZuOsJe6jG2fKocbYqAaHhIXxWXkLN8S19dk3QdDy8ShzQ6F9mFc
	kNTimQwYdDhNuPh8/gbylN+59wBlEOneVexyLZCpL/d9rsbdSpB1zmQmRZk7Yga3wWnX41RXWd0
	4hb+hP6+ueo7p8Z55aNbIwui+7o5Xk3RoDc7SF1WSXD4ljAY6AqvWRl8rY4eZvYyrdlGa6T68WM
	YwdXFrqCllCfPQZDUxka0ve8tiTiwa2XNMXhKAZ5MK8v9
X-Received: by 2002:a17:90b:58cc:b0:3bb:fd77:b9ee with SMTP id 98e67ed59e1d1-3bbfd77bd64mr16678387a91.45.1798678713556;
        Wed, 30 Dec 2026 16:58:33 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:33 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 4/11] jasper: upgrade 4.3.0 -> 4.3.1
Date: Thu, 31 Dec 2026 13:58:05 +1300
Message-ID: <20261231005812.2017834-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135177
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/jasper-software/jasper/releases/tag/version-4.3.1

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../jasper/{jasper_4.3.0.bb => jasper_4.3.1.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/jasper/{jasper_4.3.0.bb => jasper_4.3.1.bb} (92%)

diff --git a/meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb b/meta-oe/recipes-graphics/jasper/jasper_4.3.1.bb
similarity index 92%
rename from meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb
rename to meta-oe/recipes-graphics/jasper/jasper_4.3.1.bb
index 296e9e0971..ca17c614f6 100644
--- a/meta-oe/recipes-graphics/jasper/jasper_4.3.0.bb
+++ b/meta-oe/recipes-graphics/jasper/jasper_4.3.1.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=a80440d1d8f17d041c71c7271d6e06eb"
 
 SRC_URI = "https://github.com/jasper-software/${BPN}/releases/download/version-${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] = "c7f3f2678696fd9479c10ccacc3d8239993a11d9d5e909f9e1b93a20298802f1"
+SRC_URI[sha256sum] = "db46f2dd921728a445ecbe278b4e7e4781fd05fded093744474aadb02835f2ec"
 
 UPSTREAM_CHECK_URI = "https://github.com/jasper-software/jasper/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/version-(?P<pver>\d+(\.\d+)+)"
