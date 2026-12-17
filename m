Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17955.1797503776251533183
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ycczT9y9;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a43c0b706so930276eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503776; x=1798108576; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3iQNJIm5bNPlwnuaU80gRZhQuWqnjkii3624KP21rc=;
        b=ycczT9y9x6boWSuhj/74l73995T697NyqbptkIoLPyiHUWCt/2+MSEHcglhdXXPU/f
         N9bkAsQLHi9KFKdVYW26b1XfsI4nzEq73U9HhqJDe6VteFIDlyBojk+nsXEbFa18G6f0
         lH26UFUbgWBuN1Yc/Gtrwn1i+qEHFncOWKO2xKJ3COg4oDiQm6C8v5CZsRnCkUVc3JAb
         WBAydzOp6sIumwUFPh2bl/VtLWZw0IBnRk7GywGTjJlSiQd1oM0eIismHSjdidEUoT8I
         epYaKyxHOJFCaF/jWLVm0R9Au42WCA0sY2oSvIjG+PyfWqAUR6gFPOoEflwbyCpCy4ge
         lqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503776; x=1798108576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3iQNJIm5bNPlwnuaU80gRZhQuWqnjkii3624KP21rc=;
        b=nhlx32/UBTPSObNcq+IYD6Ui7dRDEtj9/zLsayrt5ldxZ3VgHpKSJLttETiD/YV1eU
         5OabyyYHbS/GEMrj2pCeJ5ipVLwV1HipH5iwrtS0kv8jnOSkgkb3m7Yq4HKzukV+7nzH
         cl+us6JksbZoe4/mtxLEqw/HL11lmtMDBeMDCpY2WervXN+0ZsFhxDQSt4sfylV6l0JM
         QSPSGPUHvtjuefCSo0p8Z43ORLPNMMHYk2NWHaFxpSZyR0FYtzhnyZ/9cBsoYOtAUhJD
         RMYTO3qlqASJ5VphmP0hfO68SjFaNyCe27Kgq4dqEos2Q1hNfp3E0mO7NX0mzRtCuzvg
         +4qw==
X-Gm-Message-State: AB4q+uFu00m/9+t5Kz54HcUlDnpPzdqlZxkSy6XfhBKWlvxLVy/R5YOo
	PtdKuuraYLwsppsWKxHhf12iV+sHIBsPDZ+i43fqHl45n26j7dKPzIIiSChb+n1sa0Q=
X-Gm-Gg: AZFdTZfZcLRQpSRds4SrTuqIxNBM1BdIdbSlKoWlb8vZfvJp++79Fru633yRK+sgnKl
	HO0maEJgVK1l7t5+dj4oXxrNxHOH8qOPRNv7FbwO4ySUL0V1UcI0LvhJIdTUVqEdRtuYJsrWbTO
	EvaMDgd1P8Vo1/8YoYRu09OehjgszKo62l5wdkEbga2MApIQ6Ua78BUGhhOYz99bI/YYSL5p+MA
	c3Lchtv7JICMs69qzlxG0JBERFItOu/yi6psLJpBnGpdEtqpDy6H6E4/cK7yHuSmeQuCh0A86Lq
	i9w+XPdGjXEitPYNnvrby5y+qAsQE1IEGmx52oBpt2Zve4HnHgC54pmt8TtOs6pMUIckwi5bkxv
	fbuyC4sYVC/nU5XVAHi+jhlX6FZxvojx8XXDL3sopVALRfkLVClFa3UUFIATMJUYgrVSIihr3Bk
	HNV3dLomJNgnlIn9WWIUjOCXj5zOW8r8dKRd1uT0f23UfvC4HnN6V9kYkxwj8/cT85qRZ6ElHNB
	DkgSznngkaqKODCQUT8b5ZjQpi2iPnPUYZ+bULINUrZm0yRZFj9koBoRHARAMaxDHYeonFte2sX
	sLpML6D0W8CVocAZEbPFHFZ/OUNZdo1fzV2h2Jfb2nAYERuxDGudV1mtoUWyzHTM0Hqc1IbRxky
	J2EeTbRS+mpTntFv3IRbCDbDZduE7LgAO4Vye/HOwYHINO1Foi0BsDJmnvxHKN/WvnFyNX6XmiH
	LLLOTZ//J+iocHFznjFQudmavqWMI8SjyRfeNrS6uXIwZ/6FlxZloXDQOt5MULQfRDsfe4bck1v
	drbuiHcJ+dpZeE4qwaUrAUZ2CKH44faqO6E5efv4cLQIciIPJAfAk4xfYRrTQgg/6tqxOjUxvKE
	RQQFFulMFElL2WGTHXEQS5BAww==
X-Received: by 2002:a05:693c:2d8f:b0:386:b526:251e with SMTP id 5a478bee46e88-38a725a4803mr1805962eec.10.1797503775575;
        Thu, 17 Dec 2026 02:36:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/30] python3-diskcache: Upgrade 5.6.3 -> 5.6.4
Date: Thu, 17 Dec 2026 02:35:43 -0800
Message-ID: <20261217103610.603544-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134569
Content-Type: text/plain; charset="utf-8"

Release made with PyPI environment-scoped publishing; no functional
changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-diskcache_5.6.3.bb => python3-diskcache_5.6.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-diskcache_5.6.3.bb => python3-diskcache_5.6.4.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb b/meta-python/recipes-devtools/python/python3-diskcache_5.6.4.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb
rename to meta-python/recipes-devtools/python/python3-diskcache_5.6.4.bb
index 840593da5c..2ba76b1669 100644
--- a/meta-python/recipes-devtools/python/python3-diskcache_5.6.3.bb
+++ b/meta-python/recipes-devtools/python/python3-diskcache_5.6.4.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://www.grantjenks.com/docs/diskcache/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c60ef82f0f40155453f6d5f2c94b6e8e"
 
-SRC_URI[sha256sum] = "2c3a3fa2743d8535d832ec61c2054a1641f41775aa7c556758a109941e33e4fc"
+SRC_URI[sha256sum] = "2aef168044f9ca1323b7771423b60f63af912430795f82e868891bf4f2f0a21c"
 
 
 inherit pypi setuptools3
