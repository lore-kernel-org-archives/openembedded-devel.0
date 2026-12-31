Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34392.1798721623862704469
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r7HY3Bjq;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so13422508eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721623; x=1799326423; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/swumT2NxviCDOIfHZtSaSjHoIrgtf8SXXN9MKXw0DI=;
        b=r7HY3BjqaBCINoSVD4BXUBeOUNbZOb5Nz4ya1gqj/mgSpIVAmY6ahkUFCUxUGjtu7j
         pNg8ZgD08YZDWDT80F0WS1qETkgrk3ogia8DCdr+hB2EjUl2P5CZqoxiCOrFQ9quq8v+
         gZSK6tUuJerdAIjn5g5Ij0pCsCXXQsyj1j37hmKfjzjfzCmv14eXzIAAo6Sqnw1O2PuN
         C+GYeucYCFvJH5Yn7MwQAzwKAHqRGARcBAs/axmClbc+1EjWmue97d9hVenvO6x6lvyx
         bJlf+xlhJwnsZVTJDvN+RjmfSoCqzZlJbU6PGkS/FuGahHB/HoIVpOagWJqs7xJyigX3
         biEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721623; x=1799326423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/swumT2NxviCDOIfHZtSaSjHoIrgtf8SXXN9MKXw0DI=;
        b=o7kWoGOdO3JngwOeHZsL2IZVrSxAzqcq3wzKVvdZUnfLQYGMETzaMfk/k9V6bijH7z
         9/GBmkiUo5xwBtBKh2DjHnQA3MufIqis62WgVt6PjfZ4wGjjVvlbSDjibPtkyvLRwbyz
         Gwavk1e4yLdNcrpGSqtab2SqDOM3FStgelK0VcWIR/gcR8E04BWzs7FmlWL9gofdgj2F
         iNRJHg6uihuGGcdRFKUdu2YN4ItoyDiPStFiJ2qPVRt6qFgRkjD6CA8V8zLwVXxTJF5C
         qqCvygjWkyIGs9HBZN0b2JgEv4Q9fMrTuc1DvpYu/Vy1Faaepa3kZwD3M5v6/ZbESl77
         s+Ww==
X-Gm-Message-State: AB4q+uHgdvLtT6dd1L5wvdYYUsGXNw5fQdQF7rBLGn7Mrs2RlG2R04fJ
	FGMQBLJxg5UHwZAjf67cosaW56MsLZZ20kzdFveKoSWP7EH/m9yFdl2+ZQ6cuzT9UV0=
X-Gm-Gg: AZFdTZedWCoSh+6uhVT8JaktcOK8k05WWs8bXvZb2uh5hBWvBKzqLJ23AmPkKax7oyK
	+llNLD8tVqU+8WxuDr0y79GzWfNufnMx3a93FLSxafIhVjHsnpW54+oUySvck/3EyGa9vHotWN7
	cXn85LZQQMGVeODnm4h8yOm7Xk2zc+hw41hLRC6TUMhND7Prw+JYlWLwAoxfNK5ZqWDRCnepZS9
	43wxXauOC/8TJ6AGGbzNe9+R0iQ8j+SVlpEAHk07LLBrHP64KuS1XITH10jQd2B2Cvl+Wxse1tc
	GcJqX03bg4oQllzlqtIw1ApIFWtVO1qQuqT2809gjH2vtkVsOp481e0BSY8z5wjV7qKEJ1S1wGg
	MfqtgQBfHtQtBq3ZkoerhMuVXFK9DYBJoU/ZexTFGHNs6Vjbt7qSevEkGSRNgRGzd5kCjiWBCsN
	+Cy8dZth2PRRLhGbwyeAUmY9y2T/ZyN9YRZoBuwJ+FJU2nt6RyBZiDWk2NT//ZJWaq2xvKEPBUT
	yyCWvvpHF2Gnjw62H4nlpZWIxbZod6ClqSODqlOTKked0QW5y1LyVsIYWaOcJZdAjFuy9s8rRja
	jOt8t7RXMcXK3zIdDsZaBgd9yRvoinrRSGpwq7tZ8ycMp7mL60lUWi+uYVh7mik6cL0l1U/Iy3V
	UEBWj/77viiNKJibXXb0OVMKVAlPMVt/RQZZX/WH/WtL4CDuoo/ASjnc3eECZwad7NbsotzE3sk
	I1op3dPi7Gb6tn2dsuTak5XqqHx5J6dEG8gkhULvp+Mz/k7aFMqzi+EhR8SX2iIyQIMXEdC6viO
	mvdf/vex1clg8DBp0712kd4KEU7TLlysnLNgFBmXRsPCYyyzSfZ0NTKVKcoY1wGJW0YtTErXJ/T
	SlTsPF6HQlpwqeSoAPGgAGC684FxIW1yM1eYjZQV/vtwPyA=
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr43810871eec.18.1798721623227;
        Thu, 31 Dec 2026 04:53:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 06/13] python3-passlib: Upgrade 1.9.6 -> 1.10.0
Date: Thu, 31 Dec 2026 04:53:29 -0800
Message-ID: <20261231125336.167904-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135227
Content-Type: text/plain; charset="utf-8"

Adds a yescrypt handler, which uses libxcrypt. getrandbytes() now uses
all 8 bits of entropy of each byte.

The new handler loads libcrypt with ctypes, so add python3-ctypes to
RDEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-passlib_1.9.6.bb => python3-passlib_1.10.0.bb}    | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-passlib_1.9.6.bb => python3-passlib_1.10.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb b/meta-python/recipes-devtools/python/python3-passlib_1.10.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb
rename to meta-python/recipes-devtools/python/python3-passlib_1.10.0.bb
index 9617c4fc9e..a242f980e1 100644
--- a/meta-python/recipes-devtools/python/python3-passlib_1.9.6.bb
+++ b/meta-python/recipes-devtools/python/python3-passlib_1.10.0.bb
@@ -9,13 +9,14 @@ HOMEPAGE = "https://foss.heptapod.net/python-libs/passlib/wikis/home"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c8449c5e10474d113ab787ed2753bafe"
 
-SRC_URI[sha256sum] = "f9d440ac69d82781df69bc231b1f48b09f8578766c3baed45d2eb734ae320b46"
+SRC_URI[sha256sum] = "d54418207fc47ff3f32e74cc06935709514bf059e4a03f1827d894f0c1e16af4"
 
 inherit pypi python_setuptools_build_meta python_hatchling
 
 RDEPENDS:${PN} += "\
     python3-misc \
     python3-crypt \
+    python3-ctypes \
     python3-logging \
     python3-netclient \
 "
