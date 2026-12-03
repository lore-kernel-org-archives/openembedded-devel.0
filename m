Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11870.1796296687953246945
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Nkq2Xonw;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7330753a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296687; x=1796901487; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFR8iJgY9XQOw3G/R0SB65USiAro4R343kPUEhrNIK4=;
        b=Nkq2XonwXHFvzgHU8Uw8WhxnaZZU5YGqoIHY5ZgvY6RhpIWUmVoZLVapArHV14nTB2
         FeXPhanjiidbNEJLHjNNr287oQ7dDAgmbIIRHtod/itOoQ82AXSFaJro1Upq+zbIFqig
         rog96O5+rikg0UW+1FMziX4igccXRRdGgMes2rTzzG0Q85O64xV/CrG7S6rOlorgdlpc
         0TsSC4olHJ3H5QP7/2dEkl5IgFF+wq5005j93EcEsPYXAmK6hIme/vyYiLXcF/5sykyw
         DrINds+BRzI07QI11H8qKUvaPjN6iv4jXcNJpCUlER0Ec7L61qLHsvQ1Km0kEuRIyuNr
         mUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296687; x=1796901487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFR8iJgY9XQOw3G/R0SB65USiAro4R343kPUEhrNIK4=;
        b=T3C8iFfaRtIIoPb7YV0xCdAtTQbFAZyHex377ZVCHwWM6ntl3IrHVTWfPfcb8SytRd
         e77dUYC7aOCxB+drudlCbb3HY38aQoVnwGmgi5TpRWpMtGHNflAGoMfyMmxrHlNHBmP5
         5mr/Umgg5j1gQV57EDeNF+h+ivyTjq1kSO1f1zTseU+N3lJJ+ZyPVGDncMouyyn6YZsn
         b/q5kKxvZo9mNMvFVKS6ErIhTrcjo6Uoua+tsSWw+BG7w3WDzstJCvE74RTlKNBihcIf
         vJFuEF0GGba5i2MvLrcfwCmdCB9SbuFdi6MFZj1DAxjrYrI34I/hoBPMsPZw9mF8E+me
         Hi6Q==
X-Gm-Message-State: APuU4Z/TJltpCkQgsdCKW+bkUB6HutuGsim6kIJ17Hz+D4cpGlaxBCIR
	DMw/+paDUQ8HJ83UKGa5UKc0/kWMIVdZ+VEHA31m/S4uBja3oQixkB878aS8vw==
X-Gm-Gg: AZFdTZf5bTckpv7LAK30CrSm3YR+PgsLWN3ffCpORaCrzb5yGsH7E2sTc+A+DMKZfG5
	AEuCwW94wfvXIXni4c+sESYfWme5KClJGPryTfLgGByRkQiAXIIlg4QVq6s6uBKwsWdR9/0ZL44
	92nRJUbLaXnOllbtdXTdUWopZxYyh0HyYKZq+I9HSLdt3rJrQQH9y2V9usypLqmPv87aVQkcIpp
	x2BjUqe7uh+MgSDpOL/7eEE/YpppzLU/TlOrY9OwXUYe7bbb54+dUdsq/e03Q8dxGA7l7+9SC1N
	LRC75VhJMqngUwngUuOB53VRlQtrMM179aeXb8lQ5eaMHLMYM5PGewPsO/fHkZkJPB6CiEBDtRV
	tkbIc2nNm15VFYqbab85GU+WJmTbK+VS7YI3sRDS7gwLTJwgCU9/TlLVG1wl9bjFmyy+y3T7o4F
	6HHqv+Nd4PyCxxPP3lKz1ri+ybB2rSW4q1tPj8Si+LllvjPXYhzP0n++peZAfaiNtBjP7Eusq1y
	6Y/4VdHqICwB1rTSCwf445RoMFsxReas236PJczFzWJnARks06JJtGgYopxlz0hVbfC6w/rpAxp
	kYJy8idwd/Nh96z7HdnJwJNDWay4bsueTdc1W7ID2V2cLYqhUq4Tc03LNfu/7fKZpaaG+3ZR4du
	5nl1gStIcLQvJ84PsSH5rtA==
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id 98e67ed59e1d1-3b532db0513mr22727642a91.19.1796296687325;
        Thu, 03 Dec 2026 03:18:07 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:07 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 71/95] grpc: upgrade 1.84.1 -> 1.84.2
Date: Fri,  4 Dec 2026 00:13:42 +1300
Message-ID: <20261203111406.4182597-71-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133961
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/grpc/grpc/releases/tag/v1.84.2

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0f963f83ea18e82aa1972e1f397d15c6e34eec6a)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-devtools/grpc/{grpc_1.84.1.bb => grpc_1.84.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/grpc/{grpc_1.84.1.bb => grpc_1.84.2.bb} (98%)

diff --git a/meta-oe/recipes-devtools/grpc/grpc_1.84.1.bb b/meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb
similarity index 98%
rename from meta-oe/recipes-devtools/grpc/grpc_1.84.1.bb
rename to meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb
index 274aeb4ba3..db0725db3f 100644
--- a/meta-oe/recipes-devtools/grpc/grpc_1.84.1.bb
+++ b/meta-oe/recipes-devtools/grpc/grpc_1.84.2.bb
@@ -23,7 +23,7 @@ RDEPENDS:${PN}-dev:append:class-native = " ${PN}-compiler"
 # Both dependencies are mutually exclusive
 # RDEPENDS:${PN}-dev += "${PN}-compiler"
 
-SRCREV = "b0c0c4f8823ba69e7e43aaaf183c30a43e549924"
+SRCREV = "41ee9aad18b902ea75a6ff5505d71dce6082613f"
 BRANCH = "v1.84.x"
 SRC_URI = "gitsm://github.com/grpc/grpc.git;protocol=https;branch=${BRANCH};tag=v${PV} \
            file://0001-cmake-Link-with-libatomic-on-rv32-rv64.patch \
