Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11596.1796296470175474684
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LDf5/z0e;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so8057854a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296469; x=1796901269; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0FGQPgFm85+iLeQjw31+RH555UBuGdqENc4UUvKcFac=;
        b=LDf5/z0e8cfkLZeDcm948wwzc6p0bffhvEI4fTxTEBzx1gBBsmIDjf0QCnJiZcrNWQ
         85Znm756HSTM5VvvcSId7VAm413u4uFIDFsYAl6spg4J6CemOxQsuM0J+66XjIU2zz9v
         CHFM73ApRwa9Pwo82e+nyDkwVD/lLGJ0NwW+u7XCOJpzvKkypuhETiGpg85tbjn8x4N9
         CVi60XrJ4Qxm/seegslk5FrOiRhcNax+Xquyv+9KiiByvZno4WhkBttYxYP/ney20bQE
         5V08xwdHLm697hdkSGNyMv5iVX4BvH26K8CDp4k3xqY36JRKD+lhipDSnvjIxpuNxivH
         C6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296469; x=1796901269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0FGQPgFm85+iLeQjw31+RH555UBuGdqENc4UUvKcFac=;
        b=1MKf9ipaVutlRH0Ei5KSo8tSJaHZrqfqRUBRlGKwbzpkc7qoUDZprdLaWopju/2I2u
         3J8osfH6+WuVhXm5DQ/MFPZvnMZr75GMFe8IYmRCwwSM8UjGK3/JJnVX9jBvKSqH1sZO
         fqvRx/LE84Ur7AyFKjR48egBie5oYCLmNyhxNjd10886HDjtStLqw5TdbRmGOvTtqUeL
         Pd+zUdx9OZnh6YRdBd4SC8dzPlYwXdWF3tv4WdP2Dtd6pXethAYjxBkpru/30Fi6KHzi
         4hrEpLrnmhPtvOL8i2FyS88HPyTffAguftBZrbB4W5a0oy3gqvyPcCg8F4JO+Bkjyel6
         am3w==
X-Gm-Message-State: APuU4Z++wL4Bps+xtI5X/9dAl4YrhHjiHokOI8tEqDzQ5LEj4/DBvntJ
	7CneuStP69Ns6wJkDgXAcHiLdC8Y/qIcQKlz4WUtq5UZJSNj87YhK2pnC+xByVzj
X-Gm-Gg: AZFdTZeihH3MDAV9c3Y/2u49t+N4L8/0f4HCglpsU/al0KJ/ceBoo01Ca792V+QqbdZ
	3ZKciRQuu4Qqg9A0oBQ+WxIQFu1zj96m1FzKe7HRq+o7Ok5ggdr4ZlrBVl6Fa31sHKK0e61BvWL
	pOWLQrIJIBHKd1Wi9JcalKKR4vKdmY8jjQbvaykj89JMbevIIWus7QJ/z1sEP0iNuDknzflDqbA
	a6CMwm/wd8++yezWqRgFnAU9s74ft4r/c7c9a/PzPJ+bZ54W5ZN1VyFoshPhGpVRtotllxMjMr6
	DbYVJURNqe+isjeuPpG0lUgzC+rHQJaoNoAVQ8SeJXk8b+5ZyLk26xzxeVAxdPq54R+ZqR5wK7P
	L3VarrpXl3o7M/TXrnHoykCgRJghflO3u7/5LzN7swMwQcle+TK054mAhp3btShZohiKKsINtSd
	XiiMDRmEdtKMWtATpWnXiwm8ttk2Qu31MJ8dmkIwQPmDI9g/9/HM3S2tIJHOc6J7Csen71xPpmC
	Qs6zAkGq1GzdYfK/h9tujJTuAn2u9igBHDQ3M3V+NzNaS6OhQXHWC+jg9yETz7oxQsE/okZ0thL
	H49Lg2T7qTolXDNSIXUHO11myJa4hU1kl1fG0ONG1HT7ogzq9z6Rk/MoAj9H0t4eseWZNvhkEzS
	8zklk9N7tfpKOQy2ec+7X7A==
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b41c9b2ddamr43787149a91.18.1796296469579;
        Thu, 03 Dec 2026 03:14:29 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:29 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 4/95] gexiv2-0.14: upgrade 0.14.6 -> 0.14.7
Date: Fri,  4 Dec 2026 00:12:35 +1300
Message-ID: <20261203111406.4182597-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133894
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Fix crash when opening a file without preview images after one with
preview images.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4781015d0131d10cd39a985c244eb50288c49eac)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gexiv2/{gexiv2-0.14_0.14.6.bb => gexiv2-0.14_0.14.7.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gexiv2/{gexiv2-0.14_0.14.6.bb => gexiv2-0.14_0.14.7.bb} (93%)

diff --git a/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.6.bb b/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
similarity index 93%
rename from meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.6.bb
rename to meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
index a193831a23..354e9fe2a3 100644
--- a/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.6.bb
+++ b/meta-gnome/recipes-gnome/gexiv2/gexiv2-0.14_0.14.7.bb
@@ -15,7 +15,7 @@ GTKDOC_MESON_OPTION = "gtk_doc"
 
 inherit gnomebase gobject-introspection gtk-doc vala
 
-SRC_URI[archive.sha256sum] = "606c28aaae7b1f3ef5c8eabe5e7dffd7c5a1c866d25b7671fb847fe287a72b8b"
+SRC_URI[archive.sha256sum] = "373b67b24f1a7b5c0606aaf0ea00b352f9511751e21deba0bac650bd5159c93d"
 
 # The command line tool and the python override would clash with the files
 # installed by the current gexiv2 recipe.
