Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33086.1798233564015372520
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DPPZrRvl;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2426780eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233563; x=1798838363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NM2aY+IUgWC5DqA0TT4MNq2BGJmS4SN0z3Df/ui1Q3U=;
        b=DPPZrRvle/H6dmmjKIXUUGktkp/Fqs3EGEG5srT32ShaZ1KimZS/E+tvsSiP0NzYxI
         6ReKxJK4mKEPF0mvueqqDQwElV7dq/lMu73LaBxzJ21Eg/3pg6dplvhtN3LxVsTQ9EkR
         j/Cdgi5OV3iLPCaGbIJa+7wUyIGYOIJUHgcreLDC9hD21iYUgybvF7V91qq0TZVbGIk8
         hiRpTtTIzRF/mLEvSUbHmCsZ4Ym2sctCpzSOYcB9vpIB0SkiuBEAjy6tTMva+jdtPe7u
         XgiRv6LfsHv9SmRPRydXPcfmRsptxDvej7sYZnRCiE3bA5fwRTR/rhfURmtrNVLEEfSk
         iukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233563; x=1798838363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NM2aY+IUgWC5DqA0TT4MNq2BGJmS4SN0z3Df/ui1Q3U=;
        b=GFzKERmi0yFnbOxWrf6HSUsZ/DZ9guGUYlNbiWjxV3oehDhcHZECHMFD1W0e31KAsz
         aCS10bVX1EPZ9pHiEk6QOiONV/nc4GZuMVM7kyigIwKe7e0EhkeZLX2fiIzaKQ4uN65W
         GCvvr7vJIgrBjFtfz5X0nN4W2ycOIczWv5h3wDI7dtr7kklc8aQjDlL4gCraS9WD5W5D
         3C/zgpLk4vPnFBHNPCE8m2Qbev6xFe2ZO5S1NX2DYhGxNvtLNf3sx2kFdJOLOGnLiw+5
         gSRFEKylPnN+hHkGnSa8IyFgYM5SP5QhQYqdHT9VZ4TULwWBzEI7KgmPdllpDimA+Giw
         usRw==
X-Gm-Message-State: AB4q+uGPLXmopKDhO9AoExFrurAH6B+cjfgfcaMzSFeR6+BgSx/Bclab
	Lf8pSnjhWE/bvrA5uxIa1h2XqhzAVw7+7mjNeE9DuznlkCcO5DW4nSFouPU5avH+piw=
X-Gm-Gg: AZFdTZeEBpDZCQAdKTxmbFaZUARH0nZJ7ZA1AusldoChqRUxL15k9+84QLKdF2s9Din
	wnB2UJ+uWB8M1Z8Z4j2Qd+m80NIgBSIqlsmBEFwbll7il0tzlutq4UrQZ/Zf/x3S1bYrAmm3BCo
	G9XKLXWHbheXbB6EZtHJc6djFcjv7g4CAFRM4IgtYBZKnGPIMbVUsKA36qJPHYM2nIFYA/WgK9u
	epaE9V+0nfBKQb27TeVbZFX5zSHHyy+I3UIBDh25X9+whCdrpYf7ZnwplgLqApcT225Bat7Pw2k
	vF21Hziix3v7qh77zMrO3jDS1CKgG0Sz/3V5XDT/2MseikenaT2RIgOhvJpaeZ+rC+rRE84AkzG
	BPRs8ufBcs+/aZvNBsq4ZCtajUpSp8evm0p7oMJD74IgUkqie02nn/rDQ5BZ/qz6w/Eu+Ir8ImK
	aVDdPwo4mjRfd47AHSPx2p8Qm8pgzEGzvi1owp+yl+sTXW3BvJErY830jVMwyQUcpGp5y00lBqH
	WJJKOXqgn2vwC5+ARnDlwp9jisA69+kaONyND6Rufu+/V+Q9xpCNEAfVcmZihQ3bTeBP27r1CC1
	I+zo42l2QthWXilZj6mw0Qj3nYe52fKZUReF/8T7C+GoduWsb9uw4NbI4lzzP9Ae6LMSYXGCQEt
	KmEOaOvX9FPy3LjNwNH5cmv+tvwt2ijVRpCtJcBgnnarxz9SXQyXF61iLuvE3LnspifWMhP0uc1
	MPgAulsw7sOykY8cPRsJwC5yJBPJROrmCDqgayRCIgXU4JuTJxV1hDO2n1GXWge3aszkc1s+cC6
	g9a8/wOS1USeUzIa72VWlYq/Anu31Wb02ODqmPpzqT+7Q8pA0bVCqBJ88/2rC8NeZaIiqilafwY
	HxvlQ9s3cuqkOTts6H0VRlwV6w==
X-Received: by 2002:a05:693c:2253:20b0:38a:c691:1a37 with SMTP id 5a478bee46e88-38ad4ac9421mr14121526eec.11.1798233562767;
        Fri, 25 Dec 2026 13:19:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 6/7] python3-regex: Upgrade 2026.12.19 -> 2026.12.23
Date: Fri, 25 Dec 2026 13:19:13 -0800
Message-ID: <20261225211914.3868265-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135052
Content-Type: text/plain; charset="utf-8"

- allow an initial fuzzy insertion after a word boundary assertion
- fix overflow handling in Pattern.__sizeof__
- validate named_lists and code_list in the internal compile function

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-regex_2026.12.19.bb => python3-regex_2026.12.23.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.19.bb => python3-regex_2026.12.23.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.23.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.23.bb
index a3a1e5a45e..3b7da10cd3 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.12.19.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.23.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "a37cc60c211acc3964e62acea22188636f90c6d4a017e0b1adf171219f7ae724"
+SRC_URI[sha256sum] = "eb23d2a9bb8380da2fd1020325c225f4d1131e748e965fce793b84b6b002fbbd"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
