Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102474.1797348453323158102
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D0JyLil6;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so2134776eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348453; x=1797953253; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ee1KZ/d1WhiK3E9sRLWKcYhN9e8eDctpyp5V3YiN5gs=;
        b=D0JyLil6ST+v5qqvjn9h/AeZH/myjuL+KKRIe4OLz9fKflRcGKv3+H3jN4K7ACS4S+
         IcGX6xGTwS190K1PGK6UmJs2Ecr4BZCoh/jQZADtwQCCVV1zNmW0N4Wa5do9yaa+oTCa
         7XVMI+Ewr99LlDQhyapI1+CspoGH3yJOhJ/8zIueWxEYAcdYhFue01Ij50/VLuEGNjwG
         4wxENmoAX1N3flj6LV/s2lC3b7TeMQcqAHe/5rRmtqI70yw0WCIJSiqAHm2AWwMayuRW
         W1a27D80Ndn9wOQ26G+dSgVyAI7X8iLVJAbV2e/cUageJfC5vRjqxo5Kf0s1xggmi55Y
         vNYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348453; x=1797953253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ee1KZ/d1WhiK3E9sRLWKcYhN9e8eDctpyp5V3YiN5gs=;
        b=Y4/OyuzZ4WvPxVSLBg+xyG1+MiPBi7CntoGmGlB4Oeu0j2iwkT6cT8RZvRgDDaBGX7
         Pnub4QKRiBwQpQU+9hyOecH6xqsK9EdWS6kcqKBXHbdNF2CKpisdrRZgODWr0GudBJvh
         aGQT0R6I/52NRLs/ftIc7G0EWpnEiRC5rS35PtFfFdGvm11XGkGfK4hhEBzqq+1pxEjF
         CeRoXxJkofJKOem9Ovuajh7zPjwI8tcTl6/2lQbWdas5IEd6ixEMwPrecOn5djGs6Pu3
         jCGrH1bz4rKz1ncM5RJJ6XLt6sH17oyaWhMpgCfMjh3oKT1GdK132lR+OawkPn4kGXRR
         +yNw==
X-Gm-Message-State: AB4q+uGFXPfwVPz4+PeaNPkVFmAGL8IjNKrULYdlPdJWJGix+pAuku7I
	pBNUWOFuPXLqmgslhDggbhdC/uVbqBYtgU+Vn/2ifUgg2I2rHro4d5OX5Y5kQ2y26IE=
X-Gm-Gg: AZFdTZeQTl7oJm3f8xhTjWOBwtdUOev1mPU7ViwK2IDQdWkecB94OH6D896eD45gF9a
	TdZ72Z9j9OPGDbk9eGXcaHPdyK+OEHH8e43lVkHPYGeJ7SixCU8oNJpv1+Oc0yHR9KKorvHgvvc
	x+gPvad+gCTH8/8yP+BTL0HtcdU0CFLWPw3tUb61+igNxjnZV4munhDC8+xT/a/ij/+Xygam9Vl
	dwkthhecME545kzCi39KOqtNaY/7/xNN5xX+wIEMPEMtUGpLlvgf6qXV/btbVNXnK1VWHwZaoS4
	lPFMUItuFHatZKbsXonpg7X0aRg4Tkgz8MaKpMAj6243idO+cVtmVCv267216eg9psaQrfJm4UK
	RqF8AWf5myi5rCag966+QW7Oi1zlYpfXe9v+qdxgv8fOLuoVxHhIYwwLwX6J0PHIUwyWKw66MKP
	PT6krFKS9T4rI/hP3HBpGXLyQH22R4NvyXKDo71MT75x25qB88boPIz9iePIDwxtRYSJBoSIX12
	g0bR93I2oVQJg+GPDL3uj7LR7hseZop8mxEG1Wso0TtJMvNc4lD2G/GJMCurtm0nlTDSBxD5Qo4
	R26DWtVIEMlyPwDITTO24BHD/7pvHcayBWhYqcpzHsVflJCeJasmjLWYeagaew5i8wGlbYlZR5i
	wpZXBJXIRMrSBH/Blwbcpm8TS4YKXxdNKbApS1vHfN/ygZNSQNCktkeNnvS8uTkTa+W158ik9wP
	PuyE2Zgtx4Xht8d1dy9sbqvQiuFKO/PtPEVASPB8OrWlBxZ4jHB3dKpQzCpS/NHjtbxUPX6aRab
	QGt7WONo33Wmlcgfir0SChwsJuA3JiDmjky9LrUeEj17JUGH0vKJXkKTToREvicZ2d+orUPfwWn
	v9anNVplpP6/DR2EC6bzDmAdOg==
X-Received: by 2002:a05:7301:d86:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389fc7ffa47mr13251780eec.1.1797348452575;
        Tue, 15 Dec 2026 07:27:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 6/6] python3-wand: Upgrade 0.7.3 -> 0.7.4
Date: Tue, 15 Dec 2026 07:27:23 -0800
Message-ID: <20261215152723.3934674-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134486
Content-Type: text/plain; charset="utf-8"

More image properties can be read and set before any image is loaded.
Setting Image.alpha_channel to True or False now maps to "on" and
"off" (previously "activate" and "deactivate").

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-wand_0.7.3.bb => python3-wand_0.7.4.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-wand_0.7.3.bb => python3-wand_0.7.4.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-wand_0.7.3.bb b/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-wand_0.7.3.bb
rename to meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
index 260b7b2663..6948b4d97b 100644
--- a/meta-python/recipes-devtools/python/python3-wand_0.7.3.bb
+++ b/meta-python/recipes-devtools/python/python3-wand_0.7.4.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2a2b05e6331064556e971cfa0efca0bf"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "0ecec0f972cb82128a0d2918b9fcc1d1bce04d5b54f590839943df31e55e5274"
+SRC_URI[sha256sum] = "97de7565a8c37a89829925092af74d7b39ed18c098455db82ba58573a50422b1"
 
 inherit pypi python_setuptools_build_meta ptest
 
