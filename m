Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32579.1797073480825338650
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rl+URXSn;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so2323454eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073480; x=1797678280; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpUVVqm/apT4ZQQhi/rHVSGmIEpE1fcTAbHIewAKKOo=;
        b=rl+URXSn1UFnuhZBy4R6F/MArRVQ0LYl84n57KJjjlFZcbOuETSkwjR0iQtEmuVL9n
         fTVBFhK9Otwe4Gihd4YFpKcZ4GgO6Lol2AhLJzthSMonIOp5JnN+vJ+F9RrO9Zw2FoDP
         1QEjVVToc6aZuyTFgQqf44b9haKb0zYPjfoH38B3fQWfxeQJ4MX5nTTjFjwilcjOYJ5F
         FqLK2XkoN1vL7A8jA5jq/ScVkY8YuXnojH7TN64IbXB5qWIVCtmu6NTfB7wg7DE6RzR5
         5RW7YktjS+nb2md0P9/Yy2/5IfBDJcZfkYvMct8BKMq5mAk9ybdwVIePlCbjLNbYk3og
         s36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073480; x=1797678280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpUVVqm/apT4ZQQhi/rHVSGmIEpE1fcTAbHIewAKKOo=;
        b=k2a9BfTnu4vU66X8TEV2Q1i9DXA4wtFvAFBKOnDConhisAtCwHkn89RLipMStNjBLZ
         soU0zIo9QSS1TmV5mJdDBH29WQqMTG/T6xG3Ir29Xf6FBp4czoktUblNwJPXkGmfrxRg
         GQ3g2k5WxOpMdBaDmmA6BJ5uy5fTAuv3w13awIr7/ibCnu0webaXe04GZBHzZivOJD2Q
         +6SsH/QlaiXJNrFqumjYs8o05Zl7oatyMFBQ4JK7efQzNmc3/SX1VmdiIAMZBJdAp5K6
         eTxrRIPmpC+i+2pRTjFa1/QFlI3uudtqLsTaBxQ5a76G5qvoELnu5r/iqAJMFjNrZS0J
         q2WQ==
X-Gm-Message-State: AB4q+uEtqL8xKW44P8QSA2tZV1+PgbyGYBGDDeLdytIo6nhJaDkYlEgq
	tFz1rCQnmhJ/7mHyHRsFNWKx3/3D80tz4ixmROcEKhxv3f3NacvDQjoYsilxEdI8Ea8=
X-Gm-Gg: AZFdTZery9Yp67gRV7tfKg3K/xWjAm6h2tswH0RXSVFo0qzzu6Vp+LUVoFLXkVZg5T6
	cfTfYfanvkrwCiNsX/1TAnkKFPH7KeX69CKADvXJcD8UsgbLWWwmA+bx5qSZKztB7mKMbVUvMt/
	QlZn/6YxRJ1vQWQ8Jw2M9JoTv8dn3eqYz4rArky0jo6f0jlS5aV18es5U9iPCXG9nVUKUVOmg59
	4RrKYm0I6/CI7c8Bt5aOLKE89OMrmxB4+kMVOm3shxj7Ri40wX+bVBRP7zm8C6GD/L2/6gYF2xO
	NEp/oGqF4tTp8EOP5rMEkhwp2ruFff5qEJuOfhmL3gppsGR1NOPe6mcRNOn0ff7Ut53KmWJ00r7
	VUl3BRM0F1xHe4MjAdCHOVP++Hx5UNnmJ81bGmL0On1PqS01ick63uOV7gKh12MQwwru99DbNJt
	7UJcWBVlNRwmiaW+aJ2E08ZOR5iEJp6snKWTol03htrUohXZ6YsUHWzr+lr+ioRD8I6jQ5zmngN
	WdKLP8PPBOt5R6dMd1WvV31DTghIIkh1wLaN3GBQ5mUpl9P9bfyYEHnpxvV4N8tJGWGHDdARfBy
	z2i5ZB2y/usbRFPrMUNoK2gvb0XvF3mPce7WlrPvWxDqzMprPQmrXBVSMlIUG3R8Q24Vnij8weh
	HT3zyNkPNcURLUnGVMnEOLSJxzJhfCLz2H7tOvWkia+fSmL3VvC6JL6hmm+/Rda+JdkfjtfL8qN
	cKwK9AgznbfEOcSSZLpTNdeZlAc/NmP7PVrV5pu5DWkGUkkpdjuFGzgxvcmWMvdt8WClmeMF+Us
	zaU+sIc9Ab2qUmPW5OviMTGobwKH2qcBRvxEAvGcaEIncl9lTKeReVDHbT1e6D0364UQ91mPSsC
	t9lELxCJc4W7G6HRE8a5aMZLbg==
X-Received: by 2002:a05:7300:188b:b0:386:959c:11ac with SMTP id 5a478bee46e88-389f63158d3mr1574335eec.6.1797073480141;
        Sat, 12 Dec 2026 03:04:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/16] python3-huey: Upgrade 3.5.4 -> 3.5.5
Date: Sat, 12 Dec 2026 03:04:23 -0800
Message-ID: <20261212110431.3650968-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134373
Content-Type: text/plain; charset="utf-8"

- add support for hueystore as a storage engine

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-huey_3.5.4.bb => python3-huey_3.5.5.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-huey_3.5.4.bb => python3-huey_3.5.5.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-huey_3.5.4.bb b/meta-python/recipes-devtools/python/python3-huey_3.5.5.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-huey_3.5.4.bb
rename to meta-python/recipes-devtools/python/python3-huey_3.5.5.bb
index 9a5bd19d0b..566f8223c7 100644
--- a/meta-python/recipes-devtools/python/python3-huey_3.5.4.bb
+++ b/meta-python/recipes-devtools/python/python3-huey_3.5.5.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5cac039fcc82f01141cc170b48f315d4"
 
 
-SRC_URI[sha256sum] = "328f5a2dd1406621e5edb17d45655ae232ad9f32c0795ca8dc0bfc121dd7b30c"
+SRC_URI[sha256sum] = "27ad6ea17379603f3f6e97e71771f94ffbf74484dd5b73b9472c9f2bab8d884e"
 
 RDEPENDS:${PN} += " \
 	python3-datetime \
