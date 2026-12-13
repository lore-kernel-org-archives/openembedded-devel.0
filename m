Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49711.1797142148509073842
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PAovxMaG;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4204774c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142148; x=1797746948; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIbj+3HBfrIcYCqmqFSOIrvGI3bpbHPvJpb3lf4hVME=;
        b=PAovxMaG9lgnOhi79P47q3jc2RCzZlfCEbrq4TXXp8VKYVIA4BIw//+bvsIf4aXc2/
         ySh8/h3AyZ/s5vQ6I8fdeMrevFM9xTFSPG6iIwsGtFnBjWXRxO2mGbq2FjeL7Jz/itv0
         r5ESabItL+Drmstf/tpd5A6bz+KTb1280b30eHGTxN+fcCQySr6BprkIQm3EdY2bhD8q
         kDA5qzkOVFMz4YpomE9LrGeHOSAK9qlbejO3ev3a78nG4SoqUg5yOGlUXUU8Yg3qWzkr
         Y8U+KbXA/x0XqtdYOqIt1l9YBn1lApt19FCKHXMlGHJ67JXi668RfA8coU20sYuFw6/b
         uiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142148; x=1797746948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIbj+3HBfrIcYCqmqFSOIrvGI3bpbHPvJpb3lf4hVME=;
        b=KbhLF1nXTo0WkeRJhpgDlRyzxaVRcSZSi++ynvDrJDBSPVJh/8yoD2rkPGtSydUJ1C
         TxSD04MdNgUayqaJS7BiRO3id2RIlH/DCUFgyyLZ15IocPNSly9efsQdx1BYa9Qskpz9
         0b1rY2697QkshXyhNe2CkyHtg7ZkefPEzPeZWeOTwqA2Gu2Vu8CsWwQL5xVgOld0HV3X
         lLslr3Nmkd/rEevGo/W4at20RR1xOjdIdsRASkMK/Hexv19p/hNsNRhUGOdABBKaqen4
         oby/KWsil8m4CD+/+wRI7f8heCBBr+cHQQzaqOZeVgucApe3oyeeMaDGY8AsJyfz1vdc
         Ipxg==
X-Gm-Message-State: AB4q+uHpYYqkQtG8wBwK4i1LvmeP5XIJeUIA7pUtUT39I3cG6tPMyem6
	bMq4VRCandUoG19SZYA+UEv8mXbU7t+RLypEjiiYzzzcLsnIwOaVp6sdNHhBuV1dW2U=
X-Gm-Gg: AZFdTZfyooWVC1DL27/FFGrHt32750d22QXxI75iSMA6oyBwOCrsyPzyIm9UMZNw6mi
	Y+wQH2C7gdwnkD3mCe37GL4FIlcIi8cpfeHrTLg6ocHr7pvqEt7bFG8J0KgrqmCvuvjfDX4fl4u
	eIBJS9VynSIwVI+0zkZwOPkSquJd7DJne9TnpclOqnX4M2DY/CV/z1KJXCSOSdVh/XdO5qsQwxX
	1AAyb/NSk+N79wa4rxM+Hwky1v3zullaEBMdZT06ZWSwwNwdbLUbPKJ6grBvghe7k57ikqjSK38
	BONHNk/6TfKXqQvh8RNs8W7bwpQ9KJSLwsVUzVBAJ5VQBU0UOFjLZCUQ7eZ7aMOdCmGxnZNNzCG
	frGaAvQXy718giHWkd30V8MC18OYYSpmB1ImIgJsabkVSA/NjFFagMGuQhXOQULJbY9LxtfoWdK
	0jUUqxMCy80REtKBILkpMVU707J4ZH/2k1pTcuWLGKknH/JdogzL7QNNuU6Wy81SD+Fdb74+PH3
	0ivshSlFHkcaDAc3tGj0R/X5eN9jczGA/NkXUYq3109D2438eivBF20HF0Bau/BRju5kZcEKwx6
	P2pDkvsowFlbO0DiTNnBrNcgcj8kv6J7t9kLD/I2u0VZGek6g+MULFSPxQiIaCk5LCy59gvpR2W
	YltpGTY4+GcOjM7vn3FCJGb4KgLxVCA3j5zeg97IQ4FzzPUuVVsDYB3lWe5xk46hzHv+tfpQwS7
	TpJwTTGL3Tv1YJI9mhA8I+0OZmY+lXsCuZsGlyy9XyvwjK6/2ahdjyiv6s9ekrs17jK2fhsXC1H
	t0h5YXUBj1SA9zB9GFDZWm9fU5OsrmLI+xpG+2bu2/jPmLruw1+7N5Eh9vqyivwCRpQay8KlwSm
	LvQR88yPE56z4Y9L+iEQQzh7pA==
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr3251830eec.5.1797142147853;
        Sat, 12 Dec 2026 22:09:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 7/7] python3-wheezy-template: Upgrade 3.2.6 -> 3.2.7
Date: Sat, 12 Dec 2026 22:08:59 -0800
Message-ID: <20261213060859.1403123-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134406
Content-Type: text/plain; charset="utf-8"

Allow a compound statement right after @def and chain syntax errors.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...heezy-template_3.2.6.bb => python3-wheezy-template_3.2.7.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-wheezy-template_3.2.6.bb => python3-wheezy-template_3.2.7.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.6.bb b/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-wheezy-template_3.2.6.bb
rename to meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb
index f52bc04d0a..1fee7634a0 100644
--- a/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.6.bb
+++ b/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/akornatskyy/wheezy.template"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fa10554c46b94944529c6a886cf85631"
 
-SRC_URI[sha256sum] = "a00429a7bd1cb83fb6a4a5b67c486a08c8ac5a58e96bc9de7d806f9b1918f7df"
+SRC_URI[sha256sum] = "8e286a5e708ae2dea75d17796885a036cfb5860b7202d111f18855919ced3c11"
 
 inherit pypi python_setuptools_build_meta
 
