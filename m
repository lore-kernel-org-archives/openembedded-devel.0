Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32492.1797073467775599093
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mRillDju;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so2691573eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073467; x=1797678267; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqxylBw1SKURaKr4qX5J8OZ/55qtu/WcBwS5jaBvPBQ=;
        b=mRillDjuiGzEFBtXgUM3ZUVtiBLr7/hxP7trstqiKlfNoa5NQXI0WgQNCNqCG5uA5y
         J2UFkz0VuDZVZag8AdFdKrKVn3M/1LYmhRyL5O+0PFjQ0POE3Q4EHgeybZ4OLxTV8gqb
         /Frix/yS8HabhZvc0pBmNPagWv4aU2F6dFBE0xAPhCY3IuQkOxQEtYcAtaaBiDJyJXuL
         r0eB6VHlnhwBRPUQGe8hM7DyF6/MPoC3EfHrtB5+wTOGb0asubr/fZOMwA0E0MW2jFwh
         fiA13+iMa2VFe4s/X3di4YlEC7tBhaGZfbxUA71DqawYtMEC9fD6R8Dke9eOBikmRq8u
         Pe+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073467; x=1797678267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pqxylBw1SKURaKr4qX5J8OZ/55qtu/WcBwS5jaBvPBQ=;
        b=J0Jz9v3GL1z6tZ2/fhBF/8quO3MN/Sjxi1wul/aDyAIX1mnJO8QignuzLo1h5HQdrU
         9NPZIRlt2xNNv9uhjMJ0gquJreWv4GUrre3Ge+swlEShO/ZSkTpCUrO1AVs5Do8pkT+5
         J6Vdl2apffERgesKYdUgl/LbCzv54D3lGtlTF3zddoQGNUg/4ewDSP5ZeWs5jSe+1jfL
         Q0nGaeyMEc5/N5ynX3NGM4Tg+bhxtJnMf/WKPL1W+basl27SvyUKuj/ha8ZDkKRdq53W
         edWytClQF41M+eLcvr3xbeQG31HSMzorpfcuzWadDF5GB2UvNqV80GKCXswMw06Z/hBP
         A95g==
X-Gm-Message-State: AB4q+uFSHk5WDuC2FC38apmbVtZFtDnqvkC4zvG9+dYk87hLHcb9ToSk
	mmPtJuLq7JP90sxWSVhdbsCGsUqg+rFA28NRo3cExjI01J8YeR/QX1uyUJXHXIsmtQs=
X-Gm-Gg: AZFdTZdaPTARNm1iWwbtum6e9N7GOO5aiwehyYPCUAzgBUC02w1S1vCP4Krd59uQmHU
	ef3L2t7Xg1xHpMJT7ctfXK0aqu1c8s+g2nvEexvB4ZOeurjWNFOaZ47BfLkpzJzLm3Y1bNzJjuj
	nv0slK3HAwJanv7fsLGIoOgMyqT6AszFVAj6aMqUzLuQId9fQ2kaDeBJI8DikJRz3NJz068h/XU
	33TckUeesNuYw3Pv3NHgwUGHJIgdgQKbMDST5Kd12Mmqh9t7QrQvG7RxLrUh6SWbC/hTToS9c6e
	nk0Slu2ioPSOBEcGrvc9aRipNJdt+VRraNl4HS4agT1E5ZFObqTDE0mQMxbGD4Zi42xu1xrPmEP
	QN+yzgOe1H7hzPWN6/PJoDlBlAHFxV9gdH+6fWQ0EGj018txH8BjFCcBnJqtvwbqkoHUy8H0w7m
	mlx+P+QRP8Vvp4Hrb3N6m3BOfMvyeeyb+D99acaBmbt1iPuMJNYatymoo+MeaMWcuRxc/SI1wtr
	Cjo9cEI4BnSJIug/MWJSRt3N0q/T06CIwTLE3F9WNxlD9MpPN6fvEv5H8sSwSQclPV73ZCfqFLw
	jCMvcY0Hx1rWhShpOC+igJnNBM+f6e8kBlR5FgfaEN0BC3b0Tmhc7LFXCwoF0dXfk8bSDOdqwCJ
	SSJvHuTG21ag2xj4szS8SOrvZ25XtKvNgojgmc0iPvW7NcYr1d7eNTo/2sOMN4c4xZn+XJ6J21X
	as+tkpER6xMtIwIgGowOmRZQPP0mhLTqhXhioES3abY0oc0SwCGdL2c9oud7n7bWaTNjtf0YWuO
	71mfNLoMhkC9hvefCpM+JReBUo5ncMFUHDiFW1lh2+9xX7Nn8Gelk9U/vJy6rbnKizikIQxfD/l
	u4CMEF1o6zDn1dqpzxAQZBht7HUK8vVQX1L4xCo0AVZjLFE=
X-Received: by 2002:a05:7300:2145:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389fc98da4dmr685798eec.35.1797073467067;
        Sat, 12 Dec 2026 03:04:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/5] cpprest: Upgrade 2.10.21+cpprest-lts -> 2.10.22+cpprest-lts
Date: Sat, 12 Dec 2026 03:04:20 -0800
Message-ID: <20261212110424.3650877-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
References: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134360
Content-Type: text/plain; charset="utf-8"

- stop the test WebSocket server listening on its own thread
- compile the OpenSSL leak suppression check without linking
- use httpbin.org in the chunked transfer encoding network tests

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...st_2.10.21+cpprest-lts.bb => cpprest_2.10.22+cpprest-lts.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/cpprest/{cpprest_2.10.21+cpprest-lts.bb => cpprest_2.10.22+cpprest-lts.bb} (92%)

diff --git a/meta-oe/recipes-support/cpprest/cpprest_2.10.21+cpprest-lts.bb b/meta-oe/recipes-support/cpprest/cpprest_2.10.22+cpprest-lts.bb
similarity index 92%
rename from meta-oe/recipes-support/cpprest/cpprest_2.10.21+cpprest-lts.bb
rename to meta-oe/recipes-support/cpprest/cpprest_2.10.22+cpprest-lts.bb
index c8fd4f32e2..5f4a82ed27 100644
--- a/meta-oe/recipes-support/cpprest/cpprest_2.10.21+cpprest-lts.bb
+++ b/meta-oe/recipes-support/cpprest/cpprest_2.10.22+cpprest-lts.bb
@@ -10,6 +10,6 @@ EXTRA_OECMAKE = "-DCPPREST_EXPORT_DIR=cmake/cpprestsdk -DCPPREST_EXCLUDE_BROTLI=
 SRC_URI = "git://github.com/cpprest-lts/cpprestsdk.git;protocol=https;branch=cpprest-lts"
 
 # tag 2.10.21+cpprest-lts
-SRCREV = "53a4b06ac33b67703ca62305dcb36083f93bbd1c"
+SRCREV = "07aef07978b59f2e74a139b3707dddb6b047c820"
 
 inherit cmake pkgconfig
