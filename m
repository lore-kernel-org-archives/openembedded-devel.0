Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29867.1797057942422880712
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LpQWFmUp;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so702526b3a.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057942; x=1797662742; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrTI/zQGsQrelwy4pxAklJJN7ddCFVDg1EG2N3ZG2cM=;
        b=LpQWFmUpXEsL7jtNME91dQpD8irWNapqUwUx4RakhFizSMFBTZM/749Y8Wxoc7uIk4
         p2HcWBHIWT9Bt4LJ5tl/hmED6nU9JPTPXvjV4PB5j0pcX/JxJvRzZ+jNOw1n1bNY3+ae
         RKdZzwxj6/odl//SqEgXvW55JQBetdgSFhdKgOtxMSj3Es/dEsuOCZVWWT6UpmTcqRSe
         2QNxYkY1CHH0mInNCBp+TNMvMdVcNBUHgadr39M+k4FVTQt7jMA4mpCSpW+E3pW8J9oO
         ybMNWyFWDlHAYXyZeSmc2f1Jso02kvGOTBqvYcCNVHqCM45HX+X6ydyGXCMMCDfKQg2t
         DwgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057942; x=1797662742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrTI/zQGsQrelwy4pxAklJJN7ddCFVDg1EG2N3ZG2cM=;
        b=Km31f4uXaAM42Wo/iYoaqkO5l+H7NVODGeIXL88rPHR7SaSZo1XTPpTYkKG1cTxRVH
         Lxk3c5x7lmZfyVw+uk/GHKFXeQsg+4DsjrIGFs6Z4qrxsSjHXlGb5h6KYMYsh0WUdCqE
         P1+akDn0MzEuCfXNYBMR1EgnVgt2EGqJ1rSKAfbIDFc13PI+t6XHXaBVre8lngnQrI2D
         b+QHFSaLjcTO5L8HAWB6dhog2t6qgfJonlY7EIsmLDx15UWCFhZQ4YAHoJTrrRkxGaI3
         adfP4IiKXoxAbNRG9Hm6sJxZwNdPrMQj3TK8TtIv3A/pIXn1TZkSFqM0o3BgqemXPAn8
         RQSw==
X-Gm-Message-State: AB4q+uELo3zxTrEyu4MtDPfOBXu3vjPfk+aIUrgoUSA/zj8C56M+KZmY
	T9addyKmiZ9BbtlS5eSVOP+mtTdn+YVAJ8ENKIyq/Na+EkqJAN7BuPoC9PM10A==
X-Gm-Gg: AZFdTZeHFq1CciMR85pZSOxrS5KvbucgKhGD6TpNIi13KWaxwih/ngaEjdSOvk+T/oU
	af2MK5iv9/baYNzNgkR38LTc6geoKZRwvePeId2oo2t+38w9ybT0/xBDYWs6buX6rAh1pSdCoId
	R+EP/7VC7z2AiN1FEEYBGEXPEQxw1AhKCE99HZGjuD5g6/0ciTqjQE+WTOPNOghlxevEKFQeXJd
	zRxp0B5rCxo8PorFpjXAf64p2G4mEORVCT78eKZz26CV5Mg2lT03x29iroY8BchZvhIUtwnoqwh
	E03r+KYcoMe0EJYgEKR1PXHonx85e/FyfbBPPOKiEBJZYV8v/wUc2Bwn9jkNiXhbpIuW8knZwMu
	5sf2NvNWRbfl6aaeZQRphd0d3AuZEGJmtRwvc72mly2mv1afh0qUnNfyaxr+pt1eNrOkfL3Lq7x
	DeemAJDqiyxVmHjHVYlQBu1/vlqnoj5ThV9e2cWixEVIGv3Luck06GPYvsLL4gvffm0QT8/uk83
	GhOeX8foISVIHVqkoXVYRteMYWTfjsnuSrV4MLctHzaY9ONB5Q1vA+a9D/4vlWyOqGncu/oTYWw
	DJliXdppA2Iq9u10nIYbAX3dksl89qEHSAJtMXSp73FOaEHOASyVIpb8u1MvdMcvrE8Bjs7DVIO
	fRAt9ugefzX2lTDKq7t36vd+j
X-Received: by 2002:a17:90b:558f:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b8ea0108b1mr29789a91.61.1797057941742;
        Fri, 11 Dec 2026 22:45:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][PATCH 5/6] python3-grpcio-tools: upgrade 1.85.4 -> 1.86.0
Date: Sat, 12 Dec 2026 19:45:18 +1300
Message-ID: <20261212064519.2037385-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
References: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134354
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...n3-grpcio-tools_1.85.4.bb => python3-grpcio-tools_1.86.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-tools_1.85.4.bb => python3-grpcio-tools_1.86.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
index 7d96e3a11c..99bd69afbe 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-tools_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-tools_1.86.0.bb
@@ -10,7 +10,7 @@ inherit pypi python_setuptools_build_meta cython
 DEPENDS += "python3-grpcio python3-wheel-native"
 
 SRC_URI += "file://0001-abseil-raw_hash_set-include-immintrin.h-instead-of-b.patch"
-SRC_URI[sha256sum] = "85a46eb8b59c208138c36a936a7407b27d466130053ed35957b39f13a939f24b"
+SRC_URI[sha256sum] = "2f02a2256a659558f76dd04217a810669683d1565f4704d2694599a3a6a23464"
 
 RDEPENDS:${PN} = "python3-grpcio"
 
