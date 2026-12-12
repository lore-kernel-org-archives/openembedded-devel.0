Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32496.1797073474477051567
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fBT6y42Y;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38190551625so2650935eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073474; x=1797678274; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s315AvLdOnWwmgR2y4aHbOH370GFzgX16OLCv6JToVc=;
        b=fBT6y42YhuXzEJq+EN+Y0LurA2WEAmBfMgtGuv4J6LbkuDTJ9m2oCarejuDzF/fKW9
         KHYmfsU8YPPhxIlv09l/bzBEQWesUocx7D2/uZljMnPgFdVhS/wyWbg43T2YMh2mLBhA
         kJ6bCKzb439HFnCEhCblmou6l1tEG1ygd+u1z1liivKL6cisDezL+hAw6uRQzl4fdA6j
         FYPlaVnKj9LZOrS1FbyVeDnYm2bCjlquL2VFAr4CD2Af5Xf1migLwfjww3como8lP6Pt
         YffoTVzrwThOaAxKFeXK/8MiY9B1/KpNNqDvu5LzW5vIyD0XbcMj3Ebgw2J7LhQX2ZqI
         ue4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073474; x=1797678274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s315AvLdOnWwmgR2y4aHbOH370GFzgX16OLCv6JToVc=;
        b=M/m2fcP+ia2PyjylnM4Shdit/OErFmH/XQ1MzfzJmqu2d0t7eaw7beo3I6orUn6Auh
         OWsLHtX3EQZw3WEvO0eTQ7X64FFTqWoEMUU5eefRb/51TDINBHdJn7aEs/Z8Dvtg5Fmq
         bnG9V6yf41pVMj0wB4BthFa3/oZZK1CBIDcVx2b/uEV89/KSzJkmi12jfDNjyO3+ySzl
         X5pmdBNVGX9sCIUOvbTmSSgrfR24FPfO2l9t9YWu5gQFaeM+sy634bME60xeX9l2pSh0
         oLc+Vn63L3qrI6w/rqyER+MaB4l3xoP0Yd/wPHkgOcXPdmXwt+HDp1QqC280YjNjq64/
         FCEQ==
X-Gm-Message-State: AB4q+uE1KamePiobKFYeOogWcAu8ILqgrjISn82u77K/A/aPvFrfSYQs
	0U98byIpNHUAZgpdDlGJCygNufw57Lx96bk7goPCHO7kJSfzxwlDjwbZzZ/TRWOpZ+g=
X-Gm-Gg: AZFdTZelixQH9cQ4bkR/s3Tb82viIbzw3MxjbmZx8TKIPsHIFtj/fyyfRMrEOPIHlXE
	mRJDPZlBE5T9xVgT3CV15gRbtnaVKK6PoicXt8IfvnBb7VOC3teHkU554jwy1fcfoN/x719UO5k
	aMPaej9SoZ9orQznEMNgxVp1GDlqNT79BIV9lozXeL/eah+NoFIxdiu2KlJIQd64w4o+AWs2DJ6
	ZewmBMhq7ibaQJG71t8BzKUi1JW3QIdEQ9Kiv7INGXgz7KlVO7s0Kl31Iwxa6mdhTUGSBPZxfvV
	hA3ea0+0J2yo8YxACoPBi4S95Y73IV+GatV0Hu7iRb9hGLbpJ6/mZLaXfMJ3il9buGLJdpiPkhE
	Uw4he8Ta1kcYOKQf50drRN6lbahUEEu79b0nyBeFBCMrRu457PScL87y0lMSRP7ZbTyMmzmOKMK
	lkE5O9aFLwHZzsIQ4AVY0+NySqKMN2CMgGqtulyJ4SHIM6ztoueRMNm04q/ISuR3wnDjfaMXNFt
	71hDMEmZTBcNtiFWDOU8btaf0ex2bVWrcoiRkyIQVfglOALog+5rGrCTm2ShWJc2jGPn77T3Uzk
	fF+JdLw0St12Q80t/4Tm141QqTAR2w7EZAhba0qxRYd2lof5eROeh6bOPqUOx0b2zhsg2Xg5v5E
	j+1sESFEdnaXXWk4umDC0jpcPdti9ZpRRTLWcVsycQSZ/zerNZfjigfihE3ZFv4k5DBtNQXzIzZ
	0S3xXJAWvXhG5uLfhNl2eTJGgJxG23gAAfMRyIIsA0TW57v/LHN9zTzX8EptL5RyBlaQoZlt/9O
	u1Loeut6KBDt7Lbo98gXyRO3lg4mpcVUKIPxumA+exMizD515i/OreEWteDfrS4l/6NaFUse3WZ
	dcOCacWLs3v+H9tt1j/oqgu07A==
X-Received: by 2002:a05:7300:fd03:b0:386:95e7:8497 with SMTP id 5a478bee46e88-389f644dcb5mr1649028eec.28.1797073473800;
        Sat, 12 Dec 2026 03:04:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/16] python3-aenum: Upgrade 3.1.17 -> 3.1.18
Date: Sat, 12 Dec 2026 03:04:16 -0800
Message-ID: <20261212110431.3650968-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134366
Content-Type: text/plain; charset="utf-8"

Bug fix release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
rename to meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
index b6c292c268..b6fd9c4204 100644
--- a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
+++ b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/aenum/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://aenum/LICENSE;md5=c6a85477543f8b8591b9c1f82abebbe9"
 
-SRC_URI[sha256sum] = "a969a4516b194895de72c875ece355f17c0d272146f7fda346ef74f93cf4d5ba"
+SRC_URI[sha256sum] = "e02e12ea6606b5ff0a92a872933f4c22e9c0f51a43c436e97ae0eca3ee51c2c5"
 
 inherit pypi setuptools3
 
