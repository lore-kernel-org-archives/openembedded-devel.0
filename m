Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4812.1798097501939732978
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HROYPsC8;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so2472672c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097501; x=1798702301; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vQ25+ADSLZmbrbaRdU+lrivagbGdFJKnLK4CE5KZqIM=;
        b=HROYPsC80mvQVmEeU5Ix2bdqqPMTZY0Z4z9ZL6Qy4z4ACpH8c1VYhJK9b0+ZmwQtvg
         ssTaX9uQUMTMPw+Qzm/+C0oixhUbhlFA5V3jCG7ce+4n9PNxj45LM1F7EYKhEeNcM766
         YKTwKjHXEkUL8vJA/td7MTcC6n5Ngw3RoqM16+VqsWHlsEoPXbvGHnBo/wV35dQ7FwAK
         YodQRApBWz8tWgMqefSfczbqScEDlVtLkRtwMOsU1NrT2P9Pb+9lTdX84y7QOZd4pivk
         OTBHHa/8xDtnecTYRnEvAk+ZuuEY+5Riyap6i5yRs4Z8vPDEEYOsieoJjJumOngtTm1I
         5K5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097501; x=1798702301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vQ25+ADSLZmbrbaRdU+lrivagbGdFJKnLK4CE5KZqIM=;
        b=mn0wYf2882CGMr1FJGbxvhNZxBx3Ybaicv5zJm76uu32xkXOGa/ox8vIPInpkkfB/w
         N/MiIFIpKvH9xsEzvUO6LG4wWZRsLQDRMYNsCd2zN6D+5FqTP2zh+FJcO3HGlX61vFui
         XUtSvLd+cE9oBK17stf+dxr8JaCI5U83GmuXpR7MB4pULLwWQtokPtegL2JLb93XDRYY
         jR6UEyrFMfe30bMCz+vU3FN7nLNuqfC2Z2VcJ10lYdax5z7PV8LsuRxk/RK9CAJJZgBY
         UBD3kxbLnReroESRD+ZnE3lfS3QyyoVJv9xDBM6pvD6zsF5dXyK6LWUkj0JR8bSqE1PO
         LHdg==
X-Gm-Message-State: AB4q+uFVO3kPYEim76NjeVPzq1J8s1P+onWeWx4Eq14v+JmlmAk3cQoh
	3wMTlbNHl448//nzCEQlK3fpXfN6bNGGZRZDqqN/MI3PtfFWBScBGry4JPezlXMqu58jM5ni
X-Gm-Gg: AZFdTZdo2KVSHlApiffGJ92UuNWzmY+IH+L4LKBbMy58n6BOde1BQ+j3HSkyBtdGlAT
	ArGYj7iHgaJaiyAFKENG0WNqKcBgzuld5t/5FTFsj2s0Ln47iLJ99PoETajyGUFwQ/HkVc01DPT
	mqC80+RaX7K5sG2jg5hLU7M9E2ME7uhUF3xjIa8MaeLfoYUy2o6g586tKs/kOf4eYNKLGj2eHc6
	Cu4VeMw8AkE8+j8bo8OcKepHIzDch3sD5Sje3eCTtwjn26VcaUItqBfMCLSZz9KEEwu/UZOXG7H
	Qg4Jm1Vbob7mQ1Soxclr6ijDwmt+mGYwxNeAiaqgcdvo6+P2K0d7H4o+LIeuAlZ/CpuKqno/fTD
	kAeDeyKdNW81M+YTn913n2k1AChFHxHOTasLV2rkv5CUAZLb15/z25dlFGdSLURR4tBmLAedLjp
	eBhD4dalBEf5e1VHxYE5EytrmvWKzFaVnPQufrOv/2CLEj375nnOckWez3xXHRq+bvGhBIQ6Qy1
	Jf/8yHfTh960VNwxKtgJoIvHeTWV1GrMp97al9LI0Gj+rgCRY+R9i/35IY1eTYk+LX+nkiqhoAM
	j+u3vxD66dvsF2Ep95/PQG1muEL7S7pXl2f2OKllDRP9lRQ9IXu1GfX6qgO0K92C4OEZpLlJrn7
	sCF6CH8LDBfDjPapNMLaGyrPH41yieh2cW3e0ctpl1mMV3MdAME2oZ4tSm/jRYMqaCW1pjU2E5C
	XWKhvN1+UjkmHprvWvTxfNBSrH/jdAf2Iun/K9/qT3Ihy/flPfWu7Sj0F8CwLvK/HbUaO3OLnvq
	0TiYpkbIchZpmYeHHM0RrA5Rj0d2bANMLaDnSkQSAN3t7AFs+nR8m7fNrD41kPyr8jeYvvOWQpt
	+yq+ZeTl5JbwoBYjE1ysI63rCw==
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr7156244c88.12.1798097501237;
        Wed, 23 Dec 2026 23:31:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.40
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 10/17] opencl-headers: Upgrade 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 23:31:15 -0800
Message-ID: <20261224073122.706848-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135010
Content-Type: text/plain; charset="utf-8"

- add cl_khr_cooperative_matrix and update other extension headers
- cl_khr_command_buffer is now version 1.0
- move CL_COMMAND_EGL_FENCE_SYNC_OBJECT_KHR to cl_khr_egl_event
- do not include altivec.h with GCC

Add UPSTREAM_CHECK_GITTAGREGEX to match release tags only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...encl-headers_2026.05.29.bb => opencl-headers_2026.12.21.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-core/opencl/{opencl-headers_2026.05.29.bb => opencl-headers_2026.12.21.bb} (80%)

diff --git a/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb b/meta-oe/recipes-core/opencl/opencl-headers_2026.12.21.bb
similarity index 80%
rename from meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb
rename to meta-oe/recipes-core/opencl/opencl-headers_2026.12.21.bb
index fbfa9ee3d3..63c617e995 100644
--- a/meta-oe/recipes-core/opencl/opencl-headers_2026.05.29.bb
+++ b/meta-oe/recipes-core/opencl/opencl-headers_2026.12.21.bb
@@ -4,9 +4,10 @@ LICENSE  = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 SECTION = "base"
 
-SRCREV = "6fe718c31a45fe25151362a72ef041c3a1047cbd"
+SRCREV = "7bb4d0f409b4f8087e1a978f67f508d6fe9f2e7f"
 SRC_URI = "git://github.com/KhronosGroup/OpenCL-Headers.git;branch=main;protocol=https;tag=v${PV} \
            "
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake
 
