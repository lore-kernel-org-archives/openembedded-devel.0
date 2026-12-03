Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11857.1796296662022626407
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Xdoa8w3v;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b402824d07so9027663a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296661; x=1796901461; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQSLR3ZXMhK74HLZhYFsaz9AvYhUE9nJp5S1+7ZZ93U=;
        b=Xdoa8w3vZ4DHxix7zwrqTO6zZ1+gCOw1eoBV4zfE6FNdu1FUNjFN2udrWSDpXR4zzl
         Z7k5YHlPHSGpVM26y/s2nQJB7XXR3wne5XlHDgJAZR2/xdIAYCEd5SXVveZZmIk1z1aU
         5irthEbEGZJqobNmNk9l+/g5shjOvPFEM6P87wozs4TVIyNUSureXygxQyjhsIcrPlA+
         GDygNRi7d3YT7uKEcsILcIBqDd1hGHu4v55sb8B73NxNCSTPOd7WJImixDHWJmCywDYM
         59+vgldZ/HsbvNPPNkMhmYMEQHME5UmtTOQJRrKELKM4wLacyUlsgjbsUVrCB3Ve9ZA8
         uZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296661; x=1796901461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQSLR3ZXMhK74HLZhYFsaz9AvYhUE9nJp5S1+7ZZ93U=;
        b=mcG3keuXWwJ4t2lquzI8EyeTh7JUmnj9/Pu15m/Hdlop9jvh/PaDGu8P1/ojBoNMM6
         4HeFw91qMK/m5R0nVB6fPhPQUFGgKAyU70ppM0hPruMmXUrZZpebZomMBit4I+00sXMv
         7bT3d1QbFT4Hve4WMSwOcYTTZJMqk5hhp/rz9RDXjmiDuFxQdDdcrbFjHBkM1ORH9liJ
         yuPLU0vXthUFXrxBl8gWBdPtMEnw9pvHtLy2D4Oz3onajC05fvP+u/Bq5Qf2KQc2suFl
         II2qRPYqi9IFijq2awEMHm7UB2jh+YPNWBwPBz1bR5HUy4EOPQHsd1uqcp4iaeXPz/0w
         B15g==
X-Gm-Message-State: APuU4Z/xM73e2zCf4N2zgQJTnQwN8M8p2OifwvDh/ohyS9osBm/Ylcwj
	tQsYx2TyoPQ8U96EQnqof7o1irJfBUaUbd1NG/NiFXP2raar4BUIUJ/jehSKRj51
X-Gm-Gg: AZFdTZe58weD/+KyrgBxC3yyXG1weNtT5vNUmv3j5SsxI9Hlby7Scp3F/RakD1B2wHU
	2ebzVfuH+FzIQucSaJcH5OWjZAktqnH4HM7wToXDD9sA+xoLPcvhNxY9W8XNMxrAtsuVaY8GhUd
	tMKZBQRKLZYU8QCYpkB2xIm+abGT/+smhnieIk1GqdXrF8QjZb5PnsMGaOyqtGElDew8IYviXqR
	ycGihTKrVBMFkygh3YWEzfnBz/d9pOppAoJjZCyHqCo9AmKVfQcUAni2Ryf75CX/cVhmfs9MeRl
	843Agb3hpgsAXgykzr/TcRc5wD5fv/I1NHbK8MzsuqlMJjQD8TUCn9lNAQ5HNyrDsxF/Jj5oh7O
	aJZZx9hxeJ1BVrUFqHpwNKCSK+LqQHMPjNIdzLmzrHB5LehQ3cnk3Z2JFRppO4qeDi9bgigb5Lo
	ny8s93I9840+QTbx90DKr9yszjvkV/9JuwSVhagptXpI6Z3Eazb7ViapZ/Uw8ClzkelHhGVHGiZ
	x1Yd70rvAYWmAZZP+MCb9LpU8JLzq8hl7GiBY/hPHpxNmK0j2mVRILaPKs2E7Xxz0i5FNIkqSz2
	mLFDjE3M9vb6pQ2gm3uSn8lDiNgNJl+jSePg9ewiYejJsBIFKY6KCzavItwMckcDcv3A7eqX4sa
	NAJtDMOAHYr0PjFntioe9sw==
X-Received: by 2002:a17:90b:4ccb:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b41c8d95e5mr43484360a91.18.1796296661428;
        Thu, 03 Dec 2026 03:17:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 63/95] python3-texttable: Upgrade 1.7.2 -> 1.7.3
Date: Fri,  4 Dec 2026 00:13:34 +1300
Message-ID: <20261203111406.4182597-63-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133953
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.7.3:

- Preserve precision of integer strings in integer columns

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0651ea9261a905919db08b2d8f7b7b9272561a38)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-texttable_1.7.2.bb => python3-texttable_1.7.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.2.bb => python3-texttable_1.7.3.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
index 6815554d00..b892ca6876 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.3.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "dc16ea6b35fbf5291ba6ef79d79e37d9b3ca6acd7bae3ca3450488d7c2e19c99"
+SRC_URI[sha256sum] = "ff99aa7562c6cbcd0982cb6fae9145126b19878182496cdc46b8d6816721c5da"
 
 BBCLASSEXTEND = "native nativesdk"
