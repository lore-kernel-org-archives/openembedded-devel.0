Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17959.1797503780762837385
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ur13JTEt;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so1092421eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503780; x=1798108580; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m99NtfKPLCrABkwqiT/R9vd9LpoYBQJsrpjuAfAHXhM=;
        b=ur13JTEt0SHEgpPzO10OG2ypr2GNoyGlBGN1VKRkqIL+P+mwhgnqlQ8yis+WJKqrMU
         5IMdMyZOt9akLJOfHwat34I4tWR7JMOemaraQko6n1clUYqXLyEKi6kjixUpbvFMFRY9
         Dz/hXzwnYSIc/hybs3VCP/QfU2FE5t4BAWjKJKKxaehPeCoAS8ZQoNVYw1RmMECVj+dB
         ZKrhwPOHybLw+WL6HHbEV8MFBc68qLyx8mMWFmEezcyZCFpAdXazIB/1z3Jrvu65G00O
         UDU22jm9APd0hKjDUbWtY+zl0OTimeHB2nkbHPlfL+8FjZoeDUQDm2lIiwv7E18bK2TT
         z7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503780; x=1798108580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m99NtfKPLCrABkwqiT/R9vd9LpoYBQJsrpjuAfAHXhM=;
        b=fVoV/1WQFqayb10uR/2Iln87bR7qj3eeXhM+izR/9pMlIqTJh9Ovy/glX2C+AsGbiF
         BZLTxPbE4Txo6PaFQUxiqqwtXDSCF9xc+qj2vrC1TtVvqrW46dC5jNpFEW4rPQCew3ho
         G01b5BsvkdZ85O6gmxmznLtJE7TlJKPOBeVc8jWXQp9D4KddF2oUNwrbiFKglOxlytOw
         Ql9vuO83JfQyBVdmwX1finGB6eZDtej62A5lfP8/zI3glDlCLKf1NaFffIKdXmbL/2qE
         ipHoyHcH+pTv93IZnshMfsIgU9DJOcY7/OZZGxiN2Y3/2EHOw46lit5A6f1+LS49CFCf
         Qcog==
X-Gm-Message-State: AB4q+uHNxPSAYGhexL0fxlUnzofXWOElyOh/fI7zzn3hoRC2mCk+ZhJS
	KfmqjFRn86PNbrpcGY3e+8TX/9QDwahalD+wJVsvHcvLd6fFWJT/Xm1Gwbg/ADAmTJA=
X-Gm-Gg: AZFdTZdSCouuTjjpSSZeYivN5tqvL/RvGF4u9I051Tq8nocNd0LfjzhnNZ4EpNnU1ym
	o4grWgl03inePAaNAR/6hNluen4v7mUOtPSGragOUveuWn+6uqgMvU5NOAv9XpOf2VLbj5pV591
	6W/QYnbzD9kfii8NoYfscgjs7dZIjhMjYAPatc4DV6ghAGvuq3l/5cGw/NcMvyaLwoD1ytngSB2
	GPGOkldS8N0hCl/IFSZVNcBkZyK9HWZXcu5g/qMB2gHrVdB3MhOZMO+qregJznb2l/zFI46HYjm
	BQitl0ndyE9j+H6UGkxa/NyB0Ec4WNMikS/kOSBRYDhzq5cwSTwaLYc5jKcPwXicWISgwoWHVIp
	4bIzN/xSDwfAvavGZx+xDeVirziEQ/ZSmiIPXulooLEE9WKTBPcGQS2MNQSpyO9zpjspEgvKWzr
	uqWUyXCJGdC2uUrAnaAhEKXqkEtGb85UhUA0veEM2lsmOxIOdmrdNaLe1kDw8i0+/rRRZ6lgDeZ
	9NkVv48eN9pfZwXDJtgbMaS/4n4GhWaehEUmv4pcNT4qVp/CN8w+nYd1Kh2HlCqLcg6a0bteI1r
	F1FgSvZ1k+gmpqMF0QzAfeXugptFvAnOeRMK8eXbpMgVmMKo60C4DfmoF/ZzRv19UdRgn0CPVqL
	ntNcPlAvTXhND/ZAx32ZVoX1qZcMCYZDSKMS7c/P7tSFh67ZlUwUnTUYqpwOTXmNWtKRdVMDcfK
	wfCj1mrCltwvOLRTULSi4gugEfVqjb7eKavuxes9XDAqRwbEzi6k9Q+u7YSa1SOExHtb1i1kD7b
	tvGoEAIAKH89VK7kuf2JQep2MA+IURTtduUFn6bpqoV2DYwNwisIObXq1EpFTriCSEFOZBV0kjg
	gpRrwbAC+9fTvK4IbnuLbyEZ/Q==
X-Received: by 2002:a05:7300:a286:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a7266475dmr1725998eec.29.1797503780046;
        Thu, 17 Dec 2026 02:36:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 07/30] python3-rstr: Upgrade 4.0.0 -> 4.0.1
Date: Thu, 17 Dec 2026 02:35:47 -0800
Message-ID: <20261217103610.603544-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134573
Content-Type: text/plain; charset="utf-8"

xeger handles atomic groups and possessive quantifiers, and no longer
picks ^ in an alternation after other text.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-rstr_4.0.0.bb => python3-rstr_4.0.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-rstr_4.0.0.bb => python3-rstr_4.0.1.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-rstr_4.0.0.bb b/meta-python/recipes-devtools/python/python3-rstr_4.0.1.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-rstr_4.0.0.bb
rename to meta-python/recipes-devtools/python/python3-rstr_4.0.1.bb
index f9803ab15b..18918657d2 100644
--- a/meta-python/recipes-devtools/python/python3-rstr_4.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-rstr_4.0.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/leapfrogonline/rstr"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5c15c04f1cdbd42c6152066f0b02102a"
 
-SRC_URI[sha256sum] = "1a1e7f304b0291edbc12955a9cb4093bfe1c7c1d48e0797e752bb3bf2a24574a"
+SRC_URI[sha256sum] = "49ba77e388d2974756ce568c60f71118111c12d964ed29d1f06fb3fde3dd8159"
 
 inherit pypi python_setuptools_build_meta
 
