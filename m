Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17155.1797695887511021261
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nlsfEjAT;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso283446eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695887; x=1798300687; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVsnM38W7wj1K3BjgTV56hFkvACHiOS3cz7ST3tcy7M=;
        b=nlsfEjATLXBKCeHBouwrwG29mj8vE9T82WvC8xCGVbvwjXS7vl7xowkxsTuNHclFtV
         wMeTnUIjl+GX+lbKS2G4LEjvE5WJ8UQtitOCTjJJ0Fts19JOGPQyj3jgwy9adobDuclr
         UeFuTPWcyCGarv2MNZjWhZbLWqD0quuBklnc3s4zZWaJLZcaOdi2s4fVtZIWPbQw4In9
         kVOQngkFBI3YZtMRq+/Ktl1MdfIwVpgLQTrRX76tYcYGmFOsDbq/gxVNoFt1lm7HgF2/
         o94foID+K8TRAa477Zt/DqFxCV8wijibgl1I99Igrjq8jXsMRrB1tE3XsQN3k87QQHoP
         9WOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695887; x=1798300687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVsnM38W7wj1K3BjgTV56hFkvACHiOS3cz7ST3tcy7M=;
        b=B7nUn7eBalz+LDf6Ve2MHtQazOTVYDobeQ+UERLm36PGTJPrCQcCmz3TiZA1tvlv6B
         uftYwXwAwVGiKC8PzNeHxzmO/Z0Q+NaFvQ6IHobmLcv7uums3FfRX6eX8rkuvJ8zTWtD
         XN/Et1idJKDdNLy15fqk0rNen4kcqGsKMOZGqrRyIdssJuDtBbuoUrJdw6IGzsbFFqUw
         1nn0qU3PMpH/8r3XjRFHkrec0aEvGVw5MnNpAPlNFeF+Gs5xh+B7wzLnoNNoWGg1wmA9
         ydhEBKXl+OoRuav/eaZD3i1p7P9gwKwtZHAkxNoCJtW32kEUHsePG+UVm+C8KGl/5KwV
         zX6g==
X-Gm-Message-State: AB4q+uGYPygNzxnhvBg00lwWfPt4m3irdT86xnv0sLR1BPkxM3ofwmdB
	4AG7D8GKAy6D6jRmWZmZ3x+gtWEpRiREBe2R6ELLilMNzORI0RrbhUD4qzz5nTTng94=
X-Gm-Gg: AZFdTZcO7E30FvuTvTvxQF7/Sf2jV3mgCKJ396s4RiE937sZfg7Ez7rsTD0PxJWtn3I
	NtIXhLTqRfkNKkUYrhpPqStm88OMjFVr6yUXqcufNct6Vj793sUyXMX3HG/h49Q0rhYC/6JZ8fM
	0VazQkwoJ9Lmg8wQ1avqhNaICEXlCA4LLvdYeeWlS093e9J7g3aWlqah7XwWZrF8FGu2P889Kor
	N9h291yt2oF3I629oR9lY+DYlr4H21zgL1cOZzd43Y4IW6eqlAOXjgO3EylbpoJ0LxU8xyxL1Po
	j6+GaYCruaR9OK1s+2ilxVuooLLdFL4ULXz7bkN4Dh3IGmYEQTsxk03lduVZesSXlU5Er5oO0In
	aKW3akHZRq+yy8UuWe9WwrDgyHsR9bWt6eVlBGVnxOKRqxYERDpyYbCPz3SrLjIyZBahss0acis
	TdvQhe6aCRHCOr+MMuTmve+CqBoSxIpe4fLySk3QJJhd2yc8Q5ww5Uw9I9xlHPstCPaGQUS1tSU
	a5gu0afyACe0zbjNrPNaHaT4HeNoioUbGXQmmdK2M1tnMC42iqNYv1/qQ6HE8QgV16s590eFoj+
	m90THKVi9mLZM+gEp/2OvG9ZIb5lYekCbgtd9hfPregrN+lmjQcPSXNIE5M1VDou7B+cKbv7bP6
	XxTKl5jd2TF7ixDHwTq0D5OK0WZOqpcLNXcaRKjMEoAZGI8B2nPaDQvJ/BrB6XcMYSad5hCb/2f
	0f5qIx+IH/5Bu0CctNEVDaOS7UhMaUu02gylKKzkzirRQqthO8//rm4q3ESHTdTkPYNSZAUJNoZ
	kpNtlnoqkbokkAo/e5GsoEntVx1JYdtW5Z1OLN6+ti0I8YgLDtv/fXdSNdjOrH/bgPVd+oUoSRT
	O/6cLgj8sRZ6AfINZAN9NAcIRA==
X-Received: by 2002:a05:7300:214b:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-38a9a1111f8mr2796836eec.16.1797695886737;
        Sat, 19 Dec 2026 07:58:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/13] python3-python-sbom: Upgrade 0.7.0 -> 0.7.1
Date: Sat, 19 Dec 2026 07:57:51 -0800
Message-ID: <20261219155757.423015-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134720
Content-Type: text/plain; charset="utf-8"

Packaging only: the tests can be run from the python-sbom-backend
sdist without a separate checkout.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-python-sbom_0.7.0.bb => python3-python-sbom_0.7.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-python-sbom_0.7.0.bb => python3-python-sbom_0.7.1.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb b/meta-python/recipes-devtools/python/python3-python-sbom_0.7.1.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb
rename to meta-python/recipes-devtools/python/python3-python-sbom_0.7.1.bb
index 87d462dc06..3df63cb006 100644
--- a/meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb
+++ b/meta-python/recipes-devtools/python/python3-python-sbom_0.7.1.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = " \
     file://src/python_sbom/_validate/schemas/LICENSE;md5=68aefe2439be54463bf213af4ca4d678 \
 "
 
-SRC_URI[sha256sum] = "fdafa03cb556cf8132b78acbe9a033c56055d3a79e062d7666a5c37da502c4ff"
+SRC_URI[sha256sum] = "8bd026d6f6b15d6c00d7ae8ff853aec50981496e1fb73a171c0f3ec7c29fda95"
 
 PYPI_PACKAGE = "python-sbom"
 
