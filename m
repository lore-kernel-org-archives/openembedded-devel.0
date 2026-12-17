Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17958.1797503779732887671
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VsMgrIRv;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so1535131eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503779; x=1798108579; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o1OkiWxjdJ/6iXClgcVWsI+C3tAwQ7Q9htyFCwcifAg=;
        b=VsMgrIRvZSpMD4BJHfLZdF61Fc30HW4rflko8HPLENGuDxZ/WqUKAISkHOOlAbQD6X
         VSlDntyo34VcSjlg49IO2pILQCTwTsSaq3Ku5R6iAjWMViiS0NWi8YjbvST4fHV6zcNL
         XBvMV1frxFzQluMwDRXFkTIoQsKst59Yo7abaLLpzFuc/MzRB+0P5aKz3ceypkC1WSYv
         c9/vMD13vh1Lnks6qloPBQcbvl2DXY8p4Ul7mG09AwrJ2rr2s86Z57ozP1O7Fq1WB7WJ
         zLLzyYFMxjUTNXofDi/Btd3x2dSUpxk2zNYiH/3CXQdB7F2tiOTNAOv7tSZaHyoShg87
         ekjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503779; x=1798108579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o1OkiWxjdJ/6iXClgcVWsI+C3tAwQ7Q9htyFCwcifAg=;
        b=sz6hpXQgzbfZUfXZwiFVzPi2knIA1JdQ9mj5MZUj4nw9TpG8b+ni1ElvT28XducObF
         6WZ9+BwpoEpdyr5sNGzlHfs+ec6W0zGImgs2vgi4hi5T/b1EvPpCyZ+dUy591KzWijtv
         Sb6FP8BVEIY0ELDxumcXLtqemzXvt6ZFitUa7Qh6fFzTAWk8+Mnx+fGA08BIqJlsKKfc
         8GTW/I8RuT9/Sbw3Njpee4iXm43+2Mxvo1eEy5Dx2ztyy5mLGVgeZoWfzM0NapeMDP/o
         k6hhJqzSdlGQalcJgMAz5c7Q36GpQPiCaq5K8qgW8G6U0UY8aNQWYG+dtN8kswWXNzh+
         Hp/A==
X-Gm-Message-State: AB4q+uHAI36LG+2dHnXSjZ1CHs90pHnfdOhMiPU+Tw3eNcOkD/MeVvYJ
	//ncjuW1aSIkf3jDJcsCU3G4ZxHodNkJXarhtwewgLls5apargeZ3j56BmTHV+9DUhQ=
X-Gm-Gg: AZFdTZc0OXOGyKawX6a/73cFlKjQo6fJr/3RrhtwGYO7WgM9RyTfRzWBIn4jSyieEo4
	Uz4lHHuhDVp1uI1fnf4TYasSKCc79SE2pr3zlWktcDZ5C02w84BarLfcRzVV1U6Bo9kEfnqcwui
	WjiBc+6jz1vo45iGI8LnbmyJMkt6Ggq5xuXQSGfWy6+IAyHmJct2yo4WdzhstsnzXHDIKLL6Pw7
	WULw/TlXu4O2CqnY1FiEkrPCKT7jy1bEaOM1qVrRL1nzDAtxrxfQGsrVLETFCbj05YLh0hI8/4p
	SZdWJ7/Ks/8bTxPoTx+gWczAssUjIxU9/K1qSiwO7Vykt9cmOVAcrTC5Y1mbqCGM5dTOUx0H7Lj
	pA9Uwxu8pbz1v24AMSeTaP9N2AhcgxU93YcNwQcoq6rgHEvuMy8bqpGoWb5qKNu+OKpbka/8nLg
	WnK4RK+5Sml12QSYDTzy6y78e6m+DfLK7t4ZwER5sny4Za4XxeI9tYKjWHQQVOpNRLv3WR2F74h
	DxZEVRMqtYek332JnikoojL88MNRemispYI3FU3ANDH66vMHDMVBI0Ujhhg2di+EX22um1GmmwX
	pVs/AE7+fVa5dvtFuGdBPu5zsXLZssoOFZrfIb3hx0V46Hqhqpa4C2xqNWSJzM8ORyM9G5cauUD
	WFKggGQ/G5FoZFO3fAq8NBiBzBI0DC7Xi8esQl2Y6zXoN+CDbMeRiiot4xPaPL1G3EpCtfSEVnS
	RE5CgvYkZLv1/LQFapA5gOT9+h1Vo4vwDMPYxFPMx2G4K2zxB41K3b4BlmITreWSiwMdcEAtc9U
	WnLmLWWOPPocROhpzgKT+HVLN5RvOGfi8uLfp9s/xZGLDqbdHIalGpBZHx3ClP7X6zyKrLfxEEg
	TRc5FEpeZ9A9CUoVMx16bt1JOg==
X-Received: by 2002:a05:693c:2d94:b0:369:21a:dcca with SMTP id 5a478bee46e88-38a7259e598mr1821447eec.10.1797503778924;
        Thu, 17 Dec 2026 02:36:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/30] python3-pypdf: Upgrade 7.3.1 -> 7.4.0
Date: Thu, 17 Dec 2026 02:35:46 -0800
Message-ID: <20261217103610.603544-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134572
Content-Type: text/plain; charset="utf-8"

Security: stop keeping EncodedStreamObject data for text extraction
and limit the number of articles. Loads image content lazily, measures
multiline form text with glyph widths, decodes image masks without
BitsPerComponent and applies /Predictor to /LZWDecode streams.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pypdf_7.3.1.bb => python3-pypdf_7.4.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.3.1.bb => python3-pypdf_7.4.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-pypdf_7.3.1.bb b/meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-pypdf_7.3.1.bb
rename to meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb
index b74efc3234..38f2d01d65 100644
--- a/meta-python/recipes-devtools/python/python3-pypdf_7.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pypdf_7.4.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/py-pdf/pypdf"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=15692a75ec5daafc92ff9e5505a17cc5"
 
-SRC_URI[sha256sum] = "b4ff1c72c540a8491e7bab197e34eb4f21db5d92e4c962a66b1cf4abf336e234"
+SRC_URI[sha256sum] = "dc7965d25055a11ede1fc1ea5c2a737505c46eb747f702f45b2c696eeaa524ec"
 
 inherit pypi python_flit_core
 
