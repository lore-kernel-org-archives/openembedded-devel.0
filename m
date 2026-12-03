Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11840.1796296611017723098
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Vph+zLc3;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso3185657a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296610; x=1796901410; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5S05BGFPOECcQ3aoDq6ci+NduZiBcC4JstsDd+VBIDc=;
        b=Vph+zLc3XoypVi9M9QwBT+hw2Afq97e99edtjKobJaVfsM/xpTj9lbEPydJGOf2UPH
         oaUfKS+Yp5fVygu0Em2cleORQBoQBnN0i7U+EFcOPQg/mLw622hOinU7FcCmKUNYWWXP
         ffCUFlLjcjh+0qv+PuJUGDJ+6BBC8NOVC+eSzcXKOGYq9ziDQRKdd4AaX993ICXc4nND
         LuS4ATiYMxM8XtDj1+97OUAv9qeyFd8nBXw9z3Q7XzmHxmt2JWxoSWFBMZ0reNls+rSb
         Hwp8xjdNHI2Gih3NJimNCXu4wfNdzSN5NmO/X7r9MSRRz7pcOv7h5pS7UXkPmMBSH01e
         x5gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296610; x=1796901410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5S05BGFPOECcQ3aoDq6ci+NduZiBcC4JstsDd+VBIDc=;
        b=2rhtwQ7+No7RMhyXw8jDEFmbvfrXXjCBKMjMM1n63V88pMN1IVmPHHu0Y0ZYMQl0mb
         NillzvY4rNPXXlqmshKr3/a/y8/NWcq4V0dWKfkqW1v6ZGSiGT950lerBw0KGhhL+11g
         JEebJhNPb8Z4MAlgJImqqr7+5eqb/jLv30MpYhdyemuaSRis99Z3vkml3gktyF8qG2OI
         NRdU+w6hJ2o6HH1RsdbcuCaGSt/JEBEf0ENEiT4qjWr4qrWuymOR9pnEHy4Ox+4Qkr73
         newLqWwWZO/QM9eRHpWMv2722NwaEzWI13Um8Yzmxdoe2JY3U3Lw89NwuoVZOodDIK/K
         JhKQ==
X-Gm-Message-State: APuU4Z9OQT9FH9oYux7kftW7K8IgbQSFsl7JIBCEkDMdLKbbRmzjwisJ
	XfY1ArUr9kNYVkPCphT1i4vGkCMsbOCXSXpTkY1FYH3QCAzvBeL6u686M9FPj3Y3
X-Gm-Gg: AZFdTZeED/FLW5UXPv6eYVcVdG9junIJhG4XdHn5R6WEqa+KmLyIdt3FR1Zm2QJRg2o
	Km5IiAWB3wafLfaR7uJv925DzRRNj6B0eiXCRohB9Ydc4kUZjoPYzbAoulv+A7xXDlF844sWoRp
	SyE7DjzWwJfFOpWhnuEOEE/zcDUdonH5Mgyjevikjnyq6+L8eYtRJJkr4ccfnvthqJhafRuEtAy
	XPIKVX6Fu91GGipqQEuRUxo2Dy+N0BjBF7YFQUkfsY2hr5s+6MUgkHSuam9dPT3OIBUzNS8YLft
	Wtk8jK8G8W+y6lwZWfIEFvJzgh398x6VqRb1Z2EOUHhusIsZIotRuVJIwgF/jXUf/vVn0C6o+ho
	g/IYiSluKLzagE/On45njseI4KCeUqqIB5WPv3zT1p3Q20CL7YySNO20TCykUdCR735S9FcObT7
	PI3owzXlRlTOinw33JPfP4Z/jKt/9vumf4AaGMYBd6FRA4T2+qtRJYgxoesNS9PyRBUnW8vKU1L
	U2GWC9FaNoZVfT/RljJFkEvF7wuvu52NucIYcS8oqsteIhneUdFsW/CxIcxRwxdLa9u6tga6cA2
	h0Xo5toQ8M3aqiOYSpM74rngKfSpvJWT29fd+oppjNi+jNzg1hYzVkQfppTJMgpM2BznvcPYIvI
	9w3buXDVRDLqS9o5QEJ6vwA==
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b41c8fe1edmr42153378a91.18.1796296610411;
        Thu, 03 Dec 2026 03:16:50 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:49 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-python][blacksail][PATCH 48/95] python3-astroid: upgrade 4.3.3 -> 4.3.4
Date: Fri,  4 Dec 2026 00:13:19 +1300
Message-ID: <20261203111406.4182597-48-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133938
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/pylint-dev/astroid/releases/tag/v4.3.4

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 7548d46b094c67d493415a3106f4f01ced00316b)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-astroid_4.3.3.bb => python3-astroid_4.3.4.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-astroid_4.3.3.bb => python3-astroid_4.3.4.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-astroid_4.3.3.bb b/meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-astroid_4.3.3.bb
rename to meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb
index c9a209aba0..fd4c3e40e4 100644
--- a/meta-python/recipes-devtools/python/python3-astroid_4.3.3.bb
+++ b/meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a70cf540abf41acb644ac3b621b2fad1"
 
-SRC_URI[sha256sum] = "d03854b09d92c08e18d8e7d9185d393961186ed0747136d8fcb2d1c008a504ec"
+SRC_URI[sha256sum] = "d515a105722b72098bbe82d430d65e635f742b6cbac3bdfaf8b7c188b87c5e39"
 
 inherit pypi python_setuptools_build_meta
 
