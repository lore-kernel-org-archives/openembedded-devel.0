Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9393.1796284338794630098
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DV3FQPI8;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso5921714a12.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284338; x=1796889138; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2bs+2+eMuQmW3zCqdIJrioL0H4/NPdL+InRzm8dpZA=;
        b=DV3FQPI8qMb7CZCgRJ5UuyctWU54LjZzDlwlYJaFO1YRpc/gZk8ibsZfYaxqPEqSGZ
         4p95tJ/IVJUlKNVXuJup5nzi3dipK9t3Tfo2rxnODSwKfV9vaMsj3Sh5LMjOXdLty6kO
         eivH3x1JtrsCqkAGUUPXlTcOnTYGDQ6MilWmdZNBH+4Xolgzr29goHUyFH/8xfMAgQzD
         f+uCRHjtIdH9sn4Vq6rnW7aiguYtwY293+T/fGnhqxtpEucZ+XteX7D811Izp7eC2s2k
         DFhVqSVszGicZ/Xztc+em2gdfuF3zuYsRjAK1UgRIxQdBFLynXgKMacjqLzw0YRUuC9x
         fxfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284338; x=1796889138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2bs+2+eMuQmW3zCqdIJrioL0H4/NPdL+InRzm8dpZA=;
        b=OR5eRwwM0u9rvHhkksTapAxxYOoRSzUXJtyF5JWyOg0OFyQVlsm2dce0xsVZWBh5ZT
         cOf038sILogabR/Mkq8mIdU4DIK7+IeZuh16tR59rQg6JnfyUmCcfRtHLew9fKCGhh0F
         tGvd4se2FDQTFcxSkdL4vscwTzRvRYz/7DVdttmahajQLv7Ambw8VIPBsOi7FpGu7pzB
         9P78e+DiV6E9jzxppa+qUlT/i0NAtu3sC0vfNCzIT7yLx7wWmBQbR/BBgDm2gtYRGMhr
         8vBlRxqufLwEGxvuppEW56quT9QL3uHSID7QuPh7a27s9PxJ5j0roNcHR/J7bCy7Y2z3
         XyVw==
X-Gm-Message-State: APuU4Z9jPwBDZvSOpTDx8kfsMqP4Mw7n7kVwGVhID2ilEMsQRRI8qPOb
	fOxj/KlEcgqK8PRrNkzOCGnxZRrgjWAnROJUquU7g7O0AqxYTxxPkC6fN9ARGYL3
X-Gm-Gg: AZFdTZcLIVLZIybILteVpJ1pwhWIkPyio4lSOIynAyXm8/3MRgXTPMcNInf0jREuIK2
	8s51kYJpX5KFffkSVHI7idz9pLzkTY+GB8wDsrQ1Dayy69Hx49PdkCbqU23Wq195L4h2AIBDCBR
	Kqy3TeUoBzlt8BhwKTVmTQZ0IuO+rltdl+ogWjFNK+fN+6Jby2ztUuTibIAWfleixo82DSpLq5I
	TXzahQq3wvj5FwXvKD21js5HnN0VEFkg38U/m/uM800+q+Cr6J9dPaIa0xrUxDPBEiiZsHaGOCF
	53fdLMbZWO7PmjDLIhaIac5Yy8mBGZMmNKk7BOE99wKnctwbrQZGvaSmz2pMe2AgSljYG8egSxh
	rT8UwPg63rKRO1ej7JDPiiPhD0IqtG2MRsbs55ZaBGSnGYja7fz9N1qi7altw6/JFiTxKpBIAoO
	YrWIfTWbYNJD5iPPqqh+kl95VILOoPZyiLTyQvZyyCKzpPIBH72hI7CKjNly+77fZLo+fyrzzLi
	DWbZ945/7qR8Ay7EshXA+JTw6BOs4vzIvEaGXZGMlOSejnzuoEuOJdP+4E/tLHXq5lbgoldiJx9
	bZEEczwjsVZrc+8dLHCeSKL61fMQ5czJKlCtOm7I7pRyu74Y8sA8zT7DD5asdWLVv/6xxc8HSkA
	8o/4nunFS5KbnQ5o3TPFqSUGWutOQllOs7+Vmp31XttiO4A07SMmXbOn5/9GfSZQe3Hbf857lrs
	vVYMLIcYIrCjNbWH3wGLCCHUA8zi6ypOk3kLmaEzIJn4zpAPuJxfQO61tLAidgpFvM3A+BtzF+a
	gtYMI/BMZIZSrpEqLK6adp+vo1Glye/Dy9TApBf7aFsliJ66U8jFVrgv3JpGWNbxtNGnVqpZNpn
	oWUK
X-Received: by 2002:a17:90b:3e81:b0:3b4:7ef:e265 with SMTP id 98e67ed59e1d1-3b41c979c74mr38509610a91.57.1796284338079;
        Wed, 02 Dec 2026 23:52:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 13/13] libflux: Document why it is not upgraded on its own
Date: Wed,  2 Dec 2026 23:52:01 -0800
Message-ID: <20261203075202.3404502-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133877
Content-Type: text/plain; charset="utf-8"

influxdb uses the github.com/influxdata/flux Go module (v0.200.0) and
links the libflux C library through cgo, so libflux has to stay at the
same version. Set RECIPE_NO_UPDATE_REASON so check-upgrade-status shows
this instead of offering 0.201.0.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb b/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
index 5aa629dd1e..876a4d9364 100644
--- a/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
+++ b/meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
@@ -11,6 +11,10 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f39a8d10930fb37bd59adabb3b9d0bd6"
 SRC_URI = "git://github.com/influxdata/flux.git;protocol=https;branch=master;tag=v${PV}"
 SRCREV = "b03b6bce7c27b8accc0cd00b12e32439a8fe19c3"
 
+# influxdb links libflux through the flux Go module (v0.200.0 in influxdb-go-mods.inc);
+# the two versions have to move together
+RECIPE_NO_UPDATE_REASON = "Must match the github.com/influxdata/flux version used by influxdb"
+
 require ${BPN}-crates.inc
 
 inherit cargo cargo-update-recipe-crates
