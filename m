Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9267.1796284316232589590
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f1X4fVCD;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8400567a12.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284316; x=1796889116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJu1zUp+/+pXyI8IBqrFLl/MkXBHKacY2Y1eSy7JJzY=;
        b=f1X4fVCDMVLqoNM6Sr+GSQXkfrOS03acnWCg+4MYrskCpGjoP433Q/NVYogXIgsbQi
         HMAfQC5n2Cb+ismoBebuWZVn4Kv0yJ229A+Dl5RNeEZ924dIMCUVuUPXJuQct/OQcV7e
         9lS+5tF3EtBT0bIyJcVLSUnobnAZKV7F9215Vr+6jCg4TwwP9CNcU0Bp1dLtF29x4+xS
         IEQrqO6glUOzzsmHCfqFfXIDRPpm9vET60OHdllZJUcmeWRIBm+KkXCQlRKwMwjaEUv3
         g4HNMI90a2Ez4A+O9Y3n4WykhmR7ZbUmTs+Gb/CPQmiMnDMoo33Y6AGN1b6YLeSs3dwU
         PU6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284316; x=1796889116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJu1zUp+/+pXyI8IBqrFLl/MkXBHKacY2Y1eSy7JJzY=;
        b=fovpt+YHxg1adiTEZKAOcaN+NsRDQCkYF0QYqyYAFTdTZnredprLYnUwH49aMVBRC1
         9CQGmY4B/FrkyMVpHE3ZHzu2tzF/MuYRs/2SQtUOHdI+ijf0R94yR40euDiQz7fqSdNG
         g1Sr4pkcJkZEGJ+3gF8bh9/xsq2/tNIggLz5HjHWHP+/yR1+BJNcvbx3QfZ2fyVFmDvE
         wnLZ9UFLrIVQTUp/TmPnMPnKPaPBnJ0Uf7I9Dx6sjVru8xylxji7SLzs3TT1yOlc7u4q
         XiN5PSfmt/HAAIxGVcEliNqyrDnxyuybXatcRGc3ByfgwkCIonUD6s3U+/bT5rHFQwnQ
         RtYQ==
X-Gm-Message-State: APuU4Z9+2xpkK24Xd15gqJhJTylgsGaQkOq+vZC0+nw9ekkfzhuh4ipt
	5QLn6JeKRJdnvU1/GbrsatNbgB9DnbI3CdEpB/sH36r/BF/VKZbwSngcEz8lgSZU
X-Gm-Gg: AZFdTZfGn7avzxi31UUcBy1CVsSvx2qcXbVObI9BZy6omAZSBcBeUJsYH2wWPAZEpq2
	Y8ihdHrLcHBGT4iIgQHThQ1Kh+/xFEYlBimivp233Yo6LD2ZWricyPZb+gOSt15m7JbvEU5ezRS
	4csPLD6cwJUZZjKkaSlYFcgucBVSG2tLoGaz044tY8ulADE2mSJQ++2SFcFkcKFvVHIHHPYRwPn
	mY4KBafQll1RlF6Ldqqp9xdoNKAd2xVlGHCVFRHYIfN//qLYIwkok6w2n0rEW29MDA9tn3Ui4lm
	amG6wPo7UXF9rqkYhbQijULifPOkLhod4OIyUTJeq/+rdiM5wuqjhXx8vIZ9Qi/CQTvLVPvKIVo
	563FCt5C3Eonz2zU2+K8x6p7qnSMWiv9TIBAbgnKDz3Gud3TuXQDuBsmmCcAbBiGMmGyjb6dm/q
	mN/ESy+w84iS0NAvV9/X+1UueuAiRa19cS08rfmfx+WKqmLP+JOkiJ33IR7n9AfMdTx0y1s4g1l
	N0HEhzueZZwYEHwbkMoyedlGHZil1O/98LaUFrZyBHjeV3rzGV4QmKsTTh3Aj+Vy1rfQNUqVN2Z
	CweVr0BO5YLYfszxfoVEvb+81OHCM59Tr1nWKxAmAGAl1x3VPWh4pJ5HIeFV3NqHJAzteVV/+y8
	XAf0tQG64qifiktdg/CSz+M1SzTxBZ49I9smKfrFMWNJ3R6r4KV/FqqNq4YHbHAUBDkiAF0vhMf
	upI9ykdRjSP/CqjI+hvepkNi5VX7ryWpaEWb6EigvC640GAwsfkD95+ZDk8tiIGVzbeUZZTrPDD
	qPnnD5wuJ+4izWlKoMVuMM6h8/HD+x0sLU010C8wfnhm2WHKAHT7AvsZtWilrEWaWd0fEk5t+8T
	gjWIfLwmflLHJcvZ1KUfbu4nOQ==
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id 98e67ed59e1d1-3b41c9e4290mr44338238a91.24.1796284315528;
        Wed, 02 Dec 2026 23:51:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/9] python3-gcovr: Upgrade 8.8 -> 8.9
Date: Wed,  2 Dec 2026 23:51:44 -0800
Message-ID: <20261203075150.3403376-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133857
Content-Type: text/plain; charset="utf-8"

New features and notable changes:
- Support coverage data created with -ffile-prefix-map and gcc >= 15:
  report a clear error for relative gcov data that does not exist
  instead of a recursion error, and look up relative files in the
  current working directory first.
- HTML report improvements (directory info, breadcrumbs, GitHub theme
  colors) and a fix for the parent page link in detailed reports.

Bug fixes:
- Ignore negative and suspicious counters for call and function
  coverage as well.
- Fix --coveralls failing outside of a git work tree.
- Fix relative --gcov-filter filters when --root is not the current
  working directory.

Add tag=${PV} to SRC_URI so the fetcher checks SRCREV against the
release tag, and UPSTREAM_CHECK_GITTAGREGEX so only numeric release
tags (not the old 3.4rc1) are considered.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-gcovr_8.8.bb => python3-gcovr_8.9.bb}   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-gcovr_8.8.bb => python3-gcovr_8.9.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb b/meta-python/recipes-devtools/python/python3-gcovr_8.9.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
rename to meta-python/recipes-devtools/python/python3-gcovr_8.9.bb
index cdfc007986..17a06daea4 100644
--- a/meta-python/recipes-devtools/python/python3-gcovr_8.8.bb
+++ b/meta-python/recipes-devtools/python/python3-gcovr_8.9.bb
@@ -5,10 +5,12 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=ba06c93410cc51bafc66fa06456879bf"
 
 SRC_URI = " \
-    git://github.com/gcovr/gcovr.git;branch=main;protocol=https \
+    git://github.com/gcovr/gcovr.git;branch=main;protocol=https;tag=${PV} \
     file://0001-pyproject.toml-Support-newer-versions.patch \
 "
-SRCREV = "6e49f2f4d05f0bde932dc40f95d6e501c0e42651"
+SRCREV = "f1716a6ca1f645fc188bb4d9e94086325531f0e2"
+
+UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
 
 inherit python_hatchling
