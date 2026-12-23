Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3868.1797998904688772774
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=srNNWy6T;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f79ad9e321so513205ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998904; x=1798603704; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UyVbja6sCIso+JcLNuJbCVAxMNiYH0BR8hOQVcmfF0=;
        b=srNNWy6T+pSZrtz3IrCdC7ouXrw/RH6MEb1chBMREvgSYpG7mpF7zkv0191+2nLIV0
         19J/Q6VY+4mxChrNFThrlm4qKv97Px12gceeX/OukVGLTvJd5badFkJhxxI29sheRaKV
         vXpXi0MwZf+CNgqKlAz9ErrvVh8j3T9B7QGVQxF2ZmZndBoFq+3XtipC5h0t5pIoEJHv
         ARcenkmbMwcqndeUo6R8Srk+Lmn9qvX4y7+cWP10nuFIF0ISJ5HHuo62H9kA4L4jxOU3
         4jeUgtnKn9JM0Pi1gOG4jaew7W3WFxbq0Wppz1etw1Wn8N/up5foqSn8vWQGUKy0Tr/R
         4/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998904; x=1798603704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UyVbja6sCIso+JcLNuJbCVAxMNiYH0BR8hOQVcmfF0=;
        b=BLEZMBtgbeBMz5HhFzXB+Q0q9lkdngCPy4FFdi7sPaBqQaTUnrHOLmbzx+xiXDNW/+
         NKcHsF99An1QOGdnkPF3QkUHDJXrOai0hoIr3W9ahEKIVUft5/uWSK/gc+uaLZB74+Nk
         oXG+ii4G/AMN1VmD5nsKUfRvmdroAT7DhUuvuEekPJQfzodxrGXhwc6aK+7SvUEWl41D
         6Qa7440s2tdKssiO2mYjWRKsWugor68hSfSapV82/YIbpqr0Zf6jtr3nrA75ePC3xdeT
         v6HjxzQYDVBDok+KRiigZ9BwmN5FCa2MijYykcTjrjVIu8vtpuDL/vjjqAUt1UWmjxpD
         MTsw==
X-Gm-Message-State: AB4q+uFlsj7lweHVrcSIHi9EOfV+iIndXQr6ggThFIC/syIeb8iq9PCk
	Z3r29gB9Do7vyldOLsn5w4DpeLW4wjGgJPZUL6pD2/SyLY1WlykKivJnB7NGdg==
X-Gm-Gg: AZFdTZcYvJcJwTwt60nfZSuFB9ZWP7e2BCbrdur1idibLW+LStV8zESQjD2ygUrXH5F
	+Wqh8hlPChyLnS3eCRxL3ZRgHWLoqXUuZrHpSbM9YyoI78CSHEr/p+1iH1EcT5LbJGVfiZ7y7uK
	sW+G1tYIIN81jvTmR5Oc1yaecjTFGMkRUdZiS/biUllOBboMm03xTtZrllyoSqXILb+zzJvCePn
	GG5X6LOOWODQ2sGYbjeV/0XpqGFkMe61g568Hr05Klz4qxa9T39OUkVTSBJQTDavvwIlJtarWVV
	hnbpjop3dzWcWHI8IK/wNc3px19Tf7so9QGJ3oQvAVQLEIBr41YASyt4bXueXoR7qTQiF8i1tdE
	3gZf4jOllYNt3QSz6Qg8ekxRLB1dAH50XyCEi+Tp89iW1ZWr88Tf1O1aEDTtn8NurNK7zA7Ceup
	Z68tbdvokQzZGmNxr0jQG41GQtsh0kM9Nh+VnedtNyfsgwNRUMvJAd4dQ4ZhhJjovZpQ9qhaiNr
	YvU+WvbmfxLQXwg6juKV9Mqjnc1op2o/NUR+SGa8Er9hWYPiC/mzrEoWmX6cYp1A4vxDTVkRWI0
	p4tKab0lMTHFUrBuwoFjpn0X/c65cDt+C4S++AvbhoB3z+8jAwTgfMJ2WLkQSEKFG2t4QzJI3ly
	YQcmaDap9k/b8Sg5HZZJad0Da0S3FBHFHrc0fyyjlznAnoemu
X-Received: by 2002:a17:902:d2c5:b0:2f7:58be:d913 with SMTP id d9443c01a7336-2f77215fda5mr42102375ad.50.1797998904067;
        Tue, 22 Dec 2026 20:08:24 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:23 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 15/39] python3-pid: Upgrade 3.0.4 -> 3.0.5
Date: Wed, 23 Dec 2026 17:07:09 +1300
Message-ID: <20261223040733.814184-15-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134908
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- pid file handling no longer follows symlinks, enforces permissions and
  validates the file (CWE-59, CWE-377, CWE-732)

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 99fe2a37dd7e14f3d3156d38d34da950c0caf9b5)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
rename to meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
index 55667ac81c..be5b8be7f0 100644
--- a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
+++ b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/trbs/pid/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=83d53cbd3105063f20305bc313464e29"
 
-SRC_URI[sha256sum] = "0e33670e83f6a33ebb0822e43a609c3247178d4a375ff50a4689e266d853eb66"
+SRC_URI[sha256sum] = "b9493cb927de1bd67217b73b72bcf7b811abb2e819f216020d67c1dd391d5356"
 
 inherit pypi setuptools3
 
