Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11848.1796296629576713530
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZRRYTbUz;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7813114a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296629; x=1796901429; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qg87gWeXzlNJo0QdRFFMNKP8YwkxuRQ4PmRzhvHHnVA=;
        b=ZRRYTbUznkNY5vn15YveaI8MRpaJvGUjVeWdYFHrg5zjfe+zT1irezVYXPm4Dc1+SY
         XqlR5XJrjIJ74nKgGPhXKUJp1tc65HwJDKT8WP7zYsABMOROTy3b/ZJ8Q7eWhrE1qCGb
         6F//YTmdNT7V1xFA1yzIA6jbkrzGiVSdMHbjGnSq1CQwTA/qk5fitlSSeCRUmzTAK6Rh
         7wTAQirOF9Ux4wBMCmOQ/gdNCC/NVb2wvOwG6L8iXDd2xi3nprcyBTSe2z/8CfpfJhqh
         BxtSYPplCbU5xiyk9O1+PCmLxBDIyIjAedoCke+Rg6XSLcj3S9GhntB6APtle9sXswrE
         VmRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296629; x=1796901429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qg87gWeXzlNJo0QdRFFMNKP8YwkxuRQ4PmRzhvHHnVA=;
        b=sN2UUSalTHfFbz5ORj1ILieJKriIvzQ03BJSIM4ZHvY7foxTHfyUSxA16c6A5Cmndu
         5ZCfFggIxDid/aW20SvzQgwpK9vb28GuQZm+1d51FzXqj2kV9nPxz2lDQSIwIyk43soh
         790SeSIT+vmXXtx0uPmQag5ZfNS5OBuBfT8DxqqTFsoszoFcKOzhPRv6aWwtBs0J7qvD
         J6/8uZFVpx0LiwVGOe/BfzgBl57pDVWHMR6+kKQQIEgBSVOowmIYcKc9xbw2uNgu2qws
         3MwiHW2qJpbPYYm3nedrldjrBnSf3BnEVgIVZv1JEuJeq4lZp2rs7zrfXurI2vK9dr99
         04tw==
X-Gm-Message-State: APuU4Z+nXUh45t10bsLX7NstW61RmAmUv+lE+ZddXaU8zXBYO0KpKise
	ZidBsyU+tABylJ6jOTg8Hao0l6bQBcL28EPhZAkmZzhfhepS7aCkzXKl56HeDHkP
X-Gm-Gg: AZFdTZdclpZ0h8WLOHeNgAz+fhcSlDGdLD3P6UQQY+mGKvoE6luwKeXTpDYtkrVvxB0
	ZO6u1xC15qwrfL8Wj16OSQfX1sxfIksXmThi2Je3rfHQ9Fucny6v/7Wge0UMUwgAskVz/1hPSZw
	RTnuO7Lq9MdkbPgvxD/2o8a9MyxV8LSTNwh301PRIKCLb6EkCgkO7u1fyMUZrGTumhcT6Hg+pYd
	R+2isn4rwhyacXpvg78sHJTGWrOV/IT+uQ2FJIymcApZC0Wu8/QbnS9pWTq7h5OkvEpgAaJrH+P
	ZAVBZQPSDy1uRxka1whuGfp9FHwBIk3gFVgYsUFnd7SXGrkMsD0FkPTHOlgxdPippUcRViAGUIR
	mN2EcYb4QD2wD/nMvr7l2xtIuqeYJqktK4GEySIyePiQ5z/4fHkC0aKx2bv1ghTg+0Q6i372jui
	y6XTv8W5dsk1p1cgNrj2XvLU7BzRwePFQ0wyWbYEJ0gDzZltfyNc2/xZ6vweUV0IDkRATCQcPJ3
	Oi9oUjEzeyrtbVZR4wOWVGv3d1r+zA6Qj97GeqHI3vjtJrY4+mGG00WZt8wuKqlfBwB/VRgH/Sk
	AoMoE9yIXK6kHKGxnAb3vsbFw9uc8g1j2iZglNfgIndVYMs+CCWxYO3xveDT4FdXNBkStW87n11
	SCQGEJ5IZVFETCBfFR8fHAw==
X-Received: by 2002:a17:90b:240f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b4a923a59bmr21513108a91.54.1796296629001;
        Thu, 03 Dec 2026 03:17:09 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:08 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 54/95] python3-pybase64: Upgrade 1.5.1 -> 1.5.2
Date: Fri,  4 Dec 2026 00:13:25 +1300
Message-ID: <20261203111406.4182597-54-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133944
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.5.2:

- feat: publish wheels for PyPy 3.12 & GraalPy 3.13
- fix: keep deprecated altchars handling when decoding with
  padded=False
- Bump version to 1.5.2

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f66921b6d35045864cf3f258d10966653de05f2d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-pybase64_1.5.1.bb => python3-pybase64_1.5.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pybase64_1.5.1.bb => python3-pybase64_1.5.2.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb b/meta-python/recipes-devtools/python/python3-pybase64_1.5.2.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb
rename to meta-python/recipes-devtools/python/python3-pybase64_1.5.2.bb
index 19a8e094a3..6621d4711c 100644
--- a/meta-python/recipes-devtools/python/python3-pybase64_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pybase64_1.5.2.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=5042ea9bdb8e0560ebab12bceefcd3f7"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "aa924f7c2e90349d472d7d57c3680de8d222a32c2d3d07f922ab2f60516e478d"
+SRC_URI[sha256sum] = "e7bc140306325a61cb7bd18b78fbf800df6aecaa9928023b7f7425b680a7601e"
 
 BBCLASSEXTEND = "native nativesdk"
