Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102462.1797348438805140514
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RDDITwDo;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso1283834eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348438; x=1797953238; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wXkHb4dnJvqgJXl1qZ3B+cwMd4vmYr65rL+hi2iD/ds=;
        b=RDDITwDowj33u8KoH09nKTr1kIIufRNe2c1HgxhNzwn4/I1k6xfs8LAVXSBbtow+eR
         V+PK6zS9Gl/NDQTO3oG7xyOOVst3MOnlO3HivopMlKROcnD8pErSJ4K1FLiIeE/Q/czV
         VTs2Th3teuu9NUd8VlozLFq+HOFM1VY52oRalKwXqduUqcnT5T+9LzdRhWDmYRs5dkEP
         GT0hWVVYXsjBFtbbJsxgOf/MmZY2hYAaIRZFwXSGQAM3f4ldYChkGRtpd/yqAMFQbO6o
         bofwE6skJN4obdCPBieI2WVDphpUOcIfm89lLrzXtDaav6CfT8DA4l6ugRtrnKFitGDt
         9xqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348438; x=1797953238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wXkHb4dnJvqgJXl1qZ3B+cwMd4vmYr65rL+hi2iD/ds=;
        b=w4deEtEVc41sGC5QROp+GYILfhZzJnwBq8yLtmWWRX4bPqLGtd3139EQDrZcB+Lc0l
         S3H65+aKdbwoO6lKGw7fToHSkyMVraH4jx1I/8KMhSiSaoT7M7CLPYmqwQe+erdMFLxD
         +iBkiqoTGz7ioWQuuXhsdxeUwk60QWaaIkcJ05VGu0/67t0Ffz6YbdS4fCohFo/2mVdd
         6x1ZsQ3yM3nKmf9qyCFpQwRXV3m2OEr/BlH8mGodeR9LxAD6ZT+VkkwpM8hSdaipmXF3
         axQ9QLK5Sn+OqpRUTeLL2WqEexXXzT7mVk0I9LLsiG6xDb3zoNlXPzG3aR6xZphFj96Q
         ucBw==
X-Gm-Message-State: AB4q+uEZ6d+DODxbNLi2FeThcuZd0JBs4wTvlBJbbM9X4HC2bTupaiEm
	7Cmz+t6V3rAVwL9Hah9PEf952wOmXRTp2Loj6V77082oB3LhLodfvbn1aj0rtnw8Fv8=
X-Gm-Gg: AZFdTZc+llZqOq0D2Ja+L80OmYfRrpAVOLypxxmcBe7FnASCW5Y1yQhWC5egB6z8ubm
	BtvI726z+RxO0d/CMzUM0dS2vLm1GJ8HdT9kmTCtpitXFF46xQlUkOaK/Qp6i4mL3+GNUQnUqyy
	jthlJkgvc4Tr3dTQduSd1r3ovUi0gHeEKrgnIYt9FVK2mHLuEmebVWifYN6m6CrZar2AqRwl3M2
	twsFwqloX06BkifzuwvrujxCHucL6liDf/5eu9ZA1PU/uEGo/KH4Oo1SAqiGL4Mgr9G8JoXKosJ
	fxcwFzX0443W7BSZNkqC3HIfYhqo46VTGsKMHSMRO3jXXpzDiiZaN0wQzAp6c+CwcrEvoo3M6h/
	eATT325cfVU2gzNGHze0jmQyc0EPNtaZsjPTr++bK8uUH6+qcpVGukMOihk7tGrlJ21wUPjqCJo
	txrtfcogvNvYtf5lVO7hAIIcFLaY+LUWdEyb1GihXWPwRKdP0BRHh5XxP6GfMxC+n6+Cvk1iepu
	BItYmHueu7p0V3hyY09gb9J7pVQ71vSWiI/m/IztZD8Eogslk+s3Ohc4YvabLffLMiPIFuQ4h2f
	jzUQ1Q2hyS6bKOyRkY7hHi/tufnyWQU76MskCO7aoSaIAxVBkAFwAil3QtHSOad9m3pwnnFJKtY
	MoL/ouC/OrjRMaeKYBbDVV+hzCGGWZSs2zFGMvIP1ujy2IZ6I+QoF55V0KOMfkG5SV4ppZnHd9T
	zZym+JtNDx8bTjtJ/sFv0GCyXp6YIwLBdP5BR2fo1IXTOrSJdvULm9Hns6//Pm4MM0wFnODoAJb
	hW1hsr2Xj1hB1n5pVqzCeUhqXRZyeNeIncc1mI///mjePqWN3UQDa9DBugD6j75qKxEr8rB0LKd
	2gau7vsqWnzlTROoY1Xu4ctlNQ==
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr10816198eec.3.1797348437901;
        Tue, 15 Dec 2026 07:27:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/6] liboauth2: Upgrade 2.4.1 -> 2.4.2
Date: Tue, 15 Dec 2026 07:27:09 -0800
Message-ID: <20261215152713.3934603-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134475
Content-Type: text/plain; charset="utf-8"

Apache: initialize the module when a graceful restart loads or upgrades
it. The libtool version-info is bumped to 2:2:1; the soname stays
liboauth2.so.1.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../liboauth2/{liboauth2_2.4.1.bb => liboauth2_2.4.2.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.1.bb => liboauth2_2.4.2.bb} (93%)

diff --git a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.2.bb
similarity index 93%
rename from meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
rename to meta-oe/recipes-support/liboauth2/liboauth2_2.4.2.bb
index 1a27f65a32..6beeec09f5 100644
--- a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
+++ b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.2.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2ee41112a44fe7014dce33e26468ba93"
 SRC_URI = " \
     git://github.com/OpenIDC/liboauth2;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "0357b81c69e4b564a27db7b92f86408cb7a50afc"
+SRCREV = "e92abe52ddf1dc835eaf2920449148438a4c7569"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
