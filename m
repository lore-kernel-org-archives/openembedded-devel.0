Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3892.1796409171077907242
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Jjvcx4AI;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1458315c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409170; x=1797013970; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4berDq6KGNwMG0IONALqyA17Z9+FjA01c9g/ybI4SyI=;
        b=Jjvcx4AIsykUtPT5Q1nQa8ilQ5cURDZk1k0j7gLHEc2exKh/2x7D9/8Hcu60xeY1da
         XuAIo+679bhZEPaMVVT08ojCSxdOgT/18PbBrMRvCNnHmzYgucxU7OZ+ErqzQHtjhS/R
         hcPKRC4f8I0vLZgme7w/DMFLvfU9AwDxZySheffVychNLiVu81s4Ne1taP0F/JQ6N+Fn
         Ms0mA/6O875f9v499AB+4o5rsofpgMLCixrgBOK8ak1U+9o0rb35CRXS8jDl5ZVRzYv2
         tvi4dQmPv0QpZb8RphyuDHtMD6ocLmVB0DA/FZL6fPDQsW9PVVHKb9lvWrXghg9nwK4o
         h2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409170; x=1797013970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4berDq6KGNwMG0IONALqyA17Z9+FjA01c9g/ybI4SyI=;
        b=dlOLo3EBOT3oulOBsZmAFK0VG5mmEfmC1xNZtLATxg6yfjk4N9YinSo3H2iFz5jaGy
         b7RchVvRAwHPSYVPqbV3bxd6nf70dvqpJfN4JQU5wQfa3fAZISc++X2K/qb5MNGRP2aW
         3FSOPXStZy/E1FsBKeqWAIL1sf8Z+udPnlgk+mYWyeR7a8/uFuxxgM244R94eQwcGJ4m
         xP678AqYsZ22FJtexnQOnPJYCpAwg67E9fzrhtI1vrmcggRsprTdscLrgl8wtyKtIEOZ
         80cnavpwkxlDrVtrlN61WZsSQPX21nQUlfX73V/nB978fRB8e3o91FEZYgsAzFq/D9CC
         Ywcw==
X-Gm-Message-State: APuU4Z/osKF0Vlj2+Qlwm8W0lHzUu3TocN7dNKygkiiuhMrr7nNl0zgo
	8wHa6TkAb1c8WKxFPJ8ttB5jt4N6GQU/ZOQu/2pkVCQz3k+p4FzU3iHMKODWm0uO
X-Gm-Gg: AZFdTZewz1E/gcMajk49HAexZBWl8u1fJF0UIQ5yYRsfef4P5w9UNyg0UQTAgEJZbM7
	SKdwiC7EsHl7aAYEj27RPHmMZeb8tNCFFSoB3W1UHlOk5IqNzjsGz+b//p14rlGOo7kr+w+9yJK
	R/F8TvrvkEK2uyBs1Xp1DlIYZSExQO0AXP/nDTfmuizWmhmXeFe4i/mWhA1Qb1sXXv39FeFTEXZ
	n+MIrjmUAo28FKQ7tL8yV+wr5mHRtjhkbWnvKYXK9i28OWGn/djlJXg1k968h0URr9kSnUbCQN+
	Yy06CPidVlct4b0vvxsRgLaaDEpwfD2YLL465tvXPwZIDr4E8kNqBqnnVC3lNji0oj1tfBWi1h5
	NG1hIsSHjoGh6IZoCK6Pl7C+hZTjx/oGuMDy/Bfz5Ix1ncFvPyVaJlwbkJSC7u7BqdnRtS5s6HY
	+p+VO0k0c/KpXHueonMYsZBSChmr5L1MmlNe+QqXQC48DvWJDjpVXIbET/hgiLSvgU25KzFx6lj
	BWbm0ht9TM6BnmqeRr5d0k9eHD4/pvxhvJJUU2GuT3j1k7RIASvDW5tfQJ5I8QUOfYpcc9jxeG1
	WlA4QBScn9Gfyq2oAIp2aCatkKP8h6FJSqRvz4O8wmVSBaQsVw4PLlOesUpG+TgwYUsRV/FLpiH
	l358f8pr1mESoLTWs4GQhnArQTu5Loayj2uZZ3jj03mxxH3LgTd5ZJR58mpyqZYEO6150Gs9UzM
	KgV/3BMq1wsSZeI5BxSPry5CVp/hLgFpm2CgAuJ3kut0zWPRq30uw/Gq21GxvYCBIyUNNoyUJ65
	3BfVi7YlqgABPgEyged72XfoVusKmA/YLsFQ9R3JchMz+U5t6CoC1tQ821IfzxraPxsJ3CIh4Vm
	G11O
X-Received: by 2002:a05:701a:844d:10b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5d70f3952mr2467728c88.22.1796409170334;
        Fri, 04 Dec 2026 10:32:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/18] python3-django: Upgrade 6.0.10 -> 6.0.11
Date: Fri,  4 Dec 2026 10:32:31 -0800
Message-ID: <20261204183246.546189-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134069
Content-Type: text/plain; charset="utf-8"

Security release with the same fixes as 6.1.4:
- CVE-2026-124827, CVE-2026-132092, CVE-2026-115868, CVE-2026-125673,
  CVE-2026-119642, CVE-2026-127929, CVE-2026-132809
Also re-raises a GeoJSON RecursionError as ValidationError again (a
6.0.10 regression).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-django_6.0.10.bb => python3-django_6.0.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb => python3-django_6.0.11.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-django_6.0.10.bb
rename to meta-python/recipes-devtools/python/python3-django_6.0.11.bb
index e2ac220b86..62c24644cf 100644
--- a/meta-python/recipes-devtools/python/python3-django_6.0.10.bb
+++ b/meta-python/recipes-devtools/python/python3-django_6.0.11.bb
@@ -1,7 +1,7 @@
 require python3-django.inc
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "6005d030df924f85088454c18bd35dcf082b058aa355ad3df520d8de9aef9f41"
+SRC_URI[sha256sum] = "54959d52de552eca94266c7d1ca5eff780245457432b0e8c4b26d43637bbc04e"
 
 # Set DEFAULT_PREFERENCE so that the LTS version of django is built by
 # default. To build the 6.x branch,
