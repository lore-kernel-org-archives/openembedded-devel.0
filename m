Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17965.1797503790957666170
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qpzd71fu;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so1578500eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503790; x=1798108590; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jjNJO3uW3upHugkkpOF6zPIlyFgmcuxGoX0xL8J556s=;
        b=qpzd71fusjKNZ5VJPyT+y5KdurJKVp4I4ksrQkWpza7aCJyr979mqImIPmfgY4aCSz
         96HauBb70pgND088cl/CfkzSwVsDh7lTwt+p+N7nQM2+NAeKPoxXmQceT0NA71Nr/nN6
         5DXBh6IEAeNR9FQgYhNJGJRtGl8awl0Z2hNZfe3ib+mFZZBls3EMRmH8CN5/1GubrNRA
         o1RDewrIcdFJ3YCSvLT9GtgzTRCsePTPOZichTE8IKlKlUeIejFrzk/UN4uWbaHTpVtP
         t7S5EkpJPK5ZCBm+yXWnNJ2Me2/Tcr+5FEDz8197Xop7Yjk+BsNSL2k7qk8QORr2XrEV
         +XoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503790; x=1798108590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jjNJO3uW3upHugkkpOF6zPIlyFgmcuxGoX0xL8J556s=;
        b=qsVldljpcorMoTU1+0bKLviFJ9RnIRZqJe5Xl+lEB+DZpRsP+hS55h27P040mLU6tB
         i6Gon5BD/GGnbDvdm9FIzRsVeVwIF0cbdP/uhcP2i1ufGN3P4qvKABtfdA2lIOxCZ/vu
         sbuN5tSXGKnqHpbsBKamNR3bUuTZ57/0uebjxA0az276EO95GUXOpWJjKPlvhJzj/xc2
         fl6f6Nq7bJ8Q0KHMOOsQtm+RzqeptmPFKwwVkp1omWw7Gwus6wCSXXeObuMmEirL7xPc
         h/kKeLX7RnW/Cgq6/alYI8Hj/A3/xcGhzRoXRauIwnCdTMJn1FPnodMtyRdBI00Isqq0
         e4bA==
X-Gm-Message-State: AB4q+uHIh+5KJAjv/la2d761bL+TErlwO20b3FxwjrZkG486hvhg2NNY
	uZEnYrfaIxAsmQUd2AEE7nFrp0oQ8vHxmaOWVA4JBIETGSDmqgxTn7nlJCZC6CfUCpk=
X-Gm-Gg: AZFdTZd2SyCrLuxJhUfIrGqpZmlP3kq2+9MkuZsbhLU0lcmA3FFsdcYpUWWGK/h/wNn
	xMNUiFW2QyyGXljIROfPYvw6LthCqv4TpUjW8hsLPNE9Vyj3eX4tjAhbZQWFgSCWoFM5fVeFhOW
	RtNM3eIuuj3zYiv5iHv5lK5+ToYEpwJI8SPAV587bZ7QaHhWv1IPzgpARH867mLHc3Nv0VcOJoK
	OhG7tKKJzCg+RnQNpWFAKg9aHjFn8gdHUxARLM8PmU4qhkgLus9Y664NyjqyAgZLR8RRrmqMQyV
	AQ04Qv8FP/5PJMeo+5uK+vfj4bGgpBzvCCOn0w+h1eOjO7ImmqBFMYCs60lc6JYY46ooHIdFKBY
	5ICjHAcLez7okpUiFOIHLZvwxfddB97UaeQWzicALUvsGtt7PT46xYP1gbTUAlZc7d3ZRNRZj8V
	aYWqtxkG91RP8ScTctSAX8FKI56wTnrHahW3ejzX98AonQv2GbWDRqS0nxVkQtWC4tzhSgHc2K6
	JojPvKSdC7T/ysPjniGv8Tr6h1dL1ckCe4DI/ZGYatbJktFmd1mdIipr5vA7jKuhOUTWB1HEJ8F
	ZFyWqyQ5fozG6dQoJsBv+08xqsG6xQqCVjzEQPSM5lFBrmzkgD6PNo+Od8wjIhQK5nyWMxnxNz2
	NXvcgZvXoPMWl462SkSJGQ8F7ciysT50HTKabOhQ9pT/AHO0X3XCunaEL5mZQveNRLBZkWCd9/H
	Y4GUeAeywNMDR3zRhxoWOdL7TqRiMcy8cCUjsPlfpovyiXAZCXhm9sal9a35Tl1r/q2MPPubkWs
	yYuCL2rer+3T2M2TROaIT9bz1sTsD6GaizWrN3K+o/ll+EatrAyCRHYJcBmcljtgQJJaz4+ERje
	k5golSEbMTCMSGtWoGXOb/u1Sg==
X-Received: by 2002:a05:7300:50a:b0:389:f2a8:c1c7 with SMTP id 5a478bee46e88-38a726129d2mr1744109eec.22.1797503790225;
        Thu, 17 Dec 2026 02:36:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 16/30] python3-pika: Upgrade 1.5.1 -> 1.5.2
Date: Thu, 17 Dec 2026 02:35:56 -0800
Message-ID: <20261217103610.603544-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134582
Content-Type: text/plain; charset="utf-8"

basic_get raises on a channel that is not open (also for Twisted),
closed channels keep their number until their close callbacks ran, and
encode errors are bounded and no longer print frame contents.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pika_1.5.1.bb => python3-pika_1.5.2.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pika_1.5.1.bb => python3-pika_1.5.2.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-pika_1.5.1.bb b/meta-python/recipes-devtools/python/python3-pika_1.5.2.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-pika_1.5.1.bb
rename to meta-python/recipes-devtools/python/python3-pika_1.5.2.bb
index 2a7be04150..3d0193da17 100644
--- a/meta-python/recipes-devtools/python/python3-pika_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pika_1.5.2.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=678ec81495ba50edf81e84e4f1aa69f3"
 
 # The PyPI package omits some files for testing like tests/__init__.py
 # so use the GitHub source instead.
-SRCREV = "ade5ce8928ebd4972835530a1a432947fbc5015f"
+SRCREV = "d4ba196f5bc733bc072eada3f5a5b69ec07c1c43"
 SRC_URI = "\
     git://github.com/pika/pika;branch=main;protocol=https;tag=${PV} \
     file://run-ptest \
