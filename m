Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17777.1797503783045379475
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=U35oHnS2;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso786575eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503782; x=1798108582; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3Alwua/mvZUSEb2LbjYB2oV+A9kLR3JgOkwiXG7bDc=;
        b=U35oHnS2xrB76S07hMedbFlO2PLZKe+hSh/A56yWRpDQ5KxpkFKYMQzK/nNS3xocMJ
         o5J55/r4SDEg5bGeiOBGdKUnK7B3cSlyj2H6X853tZfkpAYiayxatgrUz7RfzTc6t21z
         6znFXuAvsb91zKJQ3hvZ7ZfWtLNdV39NqcCIcLsGOuE1q6Jo/8WNCnGrshF0r2lfB30T
         DjKL8f3e9kPWPBRJaxsUqXzwGxyikVK60jXL/oPAhvGVBH2ixUVIpD+P64uwGdM4a6Xu
         +HTLOBZixLWwIktNkyPM1udmfEE5/f4w4q9SAw2q5wd1uf1MVoiGr1Xdvsdi1gzLWftA
         Q50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503782; x=1798108582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3Alwua/mvZUSEb2LbjYB2oV+A9kLR3JgOkwiXG7bDc=;
        b=t4oB/11PYKFQXnGGZc2l1jmZygdEnUyMmLO/EugBwB8jd2p1iPRpjXzNzPpV5tbjZA
         Zp/l9LxeO5wByjpdOm0ozrLU+yIMkwZDEx5TM7Fp/baegy/q4ZTs0fwfCgTgNxGr68Y4
         vilb0dweFwbaLyTGkKbJXxIyZjSul2uuWws7KEuXyO6rxr3UHJ9AhRS8i+fKlBs7njSv
         VFxw0ZjGPVHSD0dFkhbq72wSi/3liL/lkcj+36OsVTee1rsPs1x7oPctKFMq8bdhqKMs
         DHNPEv2PQ8b3SPCHfr097ZHYnGiMZcTFvaFWFrDZL/WyS5B9JlyG6+D3O+ULuNSWSMD5
         q0og==
X-Gm-Message-State: AB4q+uGc3HMfOe7cc8PrngvwYwe+Dvw94HM2BospW2xdh1RkrBZic3On
	890XJMSugA1xOUogCmyxrmF6VZGayTzUfx2zajmP19EhW0ESBoCH2cMOPvRp3GzEZ4Y=
X-Gm-Gg: AZFdTZdBSgoEyxB223Q8HPBz/SR8Sy9H0GLkvSQbCKmS97OlOBs/0friRiQ7p6Z/U1s
	VtBvr3sO2+fp47mB8/7ztlLxbXYB17bjI8Uguu8cadiMYjfjh3MT8e4psQ3dRo0YBwBTKlNdEuo
	YRTnJi4xyBmczp1c1jvyUNVpIJwsob/qjpggNJqhTO4AjMCrUMIi1Mk3xA0zQlMP3hvCuCdSyxj
	j1IedRcAjJ4d/UzZZkFRjWnysqkXP17TwJFg9mI+2z4pJ4xaTJMucse86TyrcoiS0bXlvgm6Sla
	U8ylXQxSqZXnsxAk7HJg4c7BhWilY9mDb3GJ2mtDd453S9TmA5ATg7PsTMqTVfVZCli+O1p6qqX
	D7GqtbHR+/7F/m/7AYPjNGv1l/8AZXZDTgYE/HSq9ZLuhP26kpc790U/5ei+agFf4wMSjE16VnD
	nZRg4ArUszQpHqIhWPbDrsiy98/MuU7E7ijR5fJwKZIY8rdt2wGbojlyYbqfkWzI6aJBqYSlKM8
	pldKGNv3X2XM58RKg22WkrDPwJwp0csDAXhfeTb74NsokCSlYf/XGSRnohrJ/us6H7PZnJJ1ASq
	DAq6iJ+JpdLYMy5O5zC6Fd1P3LP+qSZXj17WEZQaUFlBxzjPiPbgq13vFH1FiJLitXy2gChIDwq
	/ZAb8k3WvD4VYfSy8OfT1zQWQTuqwfaHpjc0UXtVUS8GMhE3xUjLcEeKMt4OP6fDnw+MQlYjQX6
	ZUROnH24M0KsWDEA1qIw6suhMUsExfdw2ZDgIsAhrujXrTu6NgrKu+PCZVx99HhHqCrR3tPTqIw
	FSMFxGNcmiyrG2MiweDdphHrzybZB2r14+tDCAZ7QFtiUDFqU+iJ80qhPtons+NF17121tRyROC
	g5mrPeQtbSXnDSVxCzmu1o/FGg==
X-Received: by 2002:a05:7300:1887:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a725d1848mr1649608eec.17.1797503782341;
        Thu, 17 Dec 2026 02:36:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/30] python3-asgiref: Backport fix for test_timeout_is_deprecated
Date: Thu, 17 Dec 2026 02:35:49 -0800
Message-ID: <20261217103610.603544-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134575
Content-Type: text/plain; charset="utf-8"

The 3.14.0 release still carries a release-reminder assertion in
tests/test_timeout.py that the package version is below 3.14, so the
ptest fails with the released version. Backport the upstream commit that
bumps the bound to 3.15.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-Bump-timeout-removal-to-after-v3.15.patch | 23 +++++++++++++++++++
 .../python/python3-asgiref_3.14.0.bb          |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-asgiref/0001-Bump-timeout-removal-to-after-v3.15.patch

diff --git a/meta-python/recipes-devtools/python/python3-asgiref/0001-Bump-timeout-removal-to-after-v3.15.patch b/meta-python/recipes-devtools/python/python3-asgiref/0001-Bump-timeout-removal-to-after-v3.15.patch
new file mode 100644
index 0000000000..2b28a23518
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-asgiref/0001-Bump-timeout-removal-to-after-v3.15.patch
@@ -0,0 +1,23 @@
+From 7f375898586148cb964d10fc38a1e3c78815c23c Mon Sep 17 00:00:00 2001
+From: Carlton Gibson <carlton.gibson@noumenal.es>
+Date: Wed, 16 Dec 2026 09:18:16 +0100
+Subject: [PATCH] Bump timeout removal to (after) v3.15.
+
+Fixes #631.
+
+Upstream-Status: Backport [https://github.com/django/asgiref/commit/7f375898586148cb964d10fc38a1e3c78815c23c]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ tests/test_timeout.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/test_timeout.py b/tests/test_timeout.py
+index 7ebd8b85..2e0ec8dd 100644
+--- a/tests/test_timeout.py
++++ b/tests/test_timeout.py
+@@ -18,4 +18,4 @@ async def test_timeout_is_deprecated() -> None:
+     assert cm.expired is False
+ 
+     # Review removal of asgiref.timeout.timeout.
+-    assert Version(asgiref.__version__) < Version("3.14")
++    assert Version(asgiref.__version__) < Version("3.15")
diff --git a/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb b/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
index 96dcaee763..78cae0cdca 100644
--- a/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
+++ b/meta-python/recipes-devtools/python/python3-asgiref_3.14.0.bb
@@ -4,6 +4,8 @@ SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f09eb47206614a4954c51db8a94840fa"
 
+SRC_URI += "file://0001-Bump-timeout-removal-to-after-v3.15.patch"
+
 SRC_URI[sha256sum] = "3304fce373d20fcfe5aa986f489e93981e8ef83a002c6fa2525d7a549048f928"
 
 export BUILD_SYS
