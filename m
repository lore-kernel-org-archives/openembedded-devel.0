Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10294.1797657125028660457
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kgaMbVaM;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4566432eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657124; x=1798261924; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMGWdWmmELRDu+FGpXKfU+T9TQHEEzLUF//X7pRuD+c=;
        b=kgaMbVaM8dQ/aUvpobPdiw80uO/UgoJYw8sWIhyhTQdGfJi91Jy9EYLL+Ka0bsXWfv
         VQmbIG+JYjBvaI15p75ZXTKpENASvMce9cNOWzTfIy5YRQkrBBZuWObWJnfLIHMFizNR
         4fpuMkgjOTzM7gGYjozC9K+eLh6qDD7nMGje8l4WZ0JVNhvRpLxFVJc86P6rj/pagWU6
         SQC4o2ZwzYroKmkS/qEh2z+4LuQ/bwpsGw0AN8UzQbRBl3XshL5bokQxrp0o6PzoITKq
         jYkuq9AgP/ZIq3UwaC3ZAyqgMq5vf5cOxuo6Wh8B0lbZwBmSPLNi4b8Kf82U4d2UHuFf
         SDmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657124; x=1798261924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VMGWdWmmELRDu+FGpXKfU+T9TQHEEzLUF//X7pRuD+c=;
        b=L8yFfhQrDWZDzNtN0evbW44cr4k5+xdCYyAKV7EIU2js+62kWyFYGVnBlhXx0Tdr5f
         JQtLD1dtct0IObdwiiSGx+sjOw2/O0MMT+2hpHitlXivsFq431wDixaAGcPya5o1F5JK
         wOirl2FGy6y0Zv+o4st6VLzmxccVYWywEiD1CJleBYjGPj7cf75Y2Kj8dSptym3T65kg
         4dTCp+iszGLqRvLrrxlkbiVLlEtpcY+ylPStzl19elFaOjHKjEV+zKqFOnQ1qsXgg8H8
         rDKNOhabDwpN7PfHTfcvZSyQ8dmEfG/WosMooVKYdxAmNmxJta43+i+E35E8Ap/4Zoln
         bG+A==
X-Gm-Message-State: AB4q+uHnnB4TPzFzCgD1HC5wx8yVka4Np+klZ+rtaJxQHUkC8fi2n1Ct
	8hZU9NPj710KJpZ8NQgf4wiTWyNzfwmi/KPj14yhbLGyDZ1iBA+FalSAy34DT/XlM4c=
X-Gm-Gg: AZFdTZezsvXUxpeR6A82e9qCEcq2Mtllv54oVQqRI8G7mwmBWE6qat1yCJxUtl68y2v
	ZVi6pqEdjgiEXQd6CMJtc7Ls88PsNoqOgUoSBaNQJ5dEqEnCCCnfR9AoS/E2C/aax2rAomeAe+h
	jKm9uYqniaLb0Tw2QCNWkOlW2+VXETr5xVz2q2OTmp9MY3ipdAMy6SrLJdz8UVX4Fl/FFxrA7DV
	m/rMvvTs3oa64mK54b1ICtpJhpdo3JEkn0igbHgQxqB8SjEdBcu66zCuT3y71AxrTzcx/DOs0LM
	EIYAj869YvIvKu2TsLMqmFM60Y481RwJ+7nIhUvOuX2SKOqzLS5516pmApMB+EikRwA4B+6PGwv
	jfTAwkiq9nVOBddKLdcsxbeNP2POVuOMwBCyxJSqPVFCAnvQC+UVgq604yEVRuQBMuEVo2lodRL
	YgjGHQAW8lNoqupKyVkBnY1//2ygmm8BMMYoipqcneM/Xq86OuhmfGxaolHPiP6eZdW7o5sDrkC
	vQafdIcTJmHkfylsePpzUiKh0WkGLty1NvGDK8UjdNV0cxkxV+CcQIlOdYeDy2044EUU1oHboPw
	E53sD33cBlY4DrLGOM1+mcPl+TaUJKSGHPSNsFTp9wV7avYnxEUP8fTYKFWORBVNezrHr85dK9g
	j55DQwkaQFmbSuLgZ41/dHAF02Fo7h8qkVwKYR+cW57bspyZk5Z4HJPZGhbMV5JEjvpSmvH13rS
	FuPkkgUAcRd4OtnwbcuZLgdfL1CDdnT2hwyyW7nutsmtasCD82hzGmd9l62RxLaqV2V6yWVPENL
	HkfhS4sEumJdqUWtgLhWrPFFT9Oh7nX0oO7zv8kdr+i+9qNox5NTAoUekP1AVmvGuZdKP1N62EP
	GQBU9rwDn16livATJmNJLuHYDA==
X-Received: by 2002:a05:7300:3249:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a9cff9f13mr719022eec.31.1797657124316;
        Fri, 18 Dec 2026 21:12:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 18/32] python3-wheezy-template: Upgrade 3.2.7 -> 3.2.8
Date: Fri, 18 Dec 2026 21:11:30 -0800
Message-ID: <20261219051144.75146-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134685
Content-Type: text/plain; charset="utf-8"

Security: the file system loader rejects names outside the search path
(path traversal with relative or absolute names).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...heezy-template_3.2.7.bb => python3-wheezy-template_3.2.8.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-wheezy-template_3.2.7.bb => python3-wheezy-template_3.2.8.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb b/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.8.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb
rename to meta-python/recipes-devtools/python/python3-wheezy-template_3.2.8.bb
index 1fee7634a0..f712d7049e 100644
--- a/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.7.bb
+++ b/meta-python/recipes-devtools/python/python3-wheezy-template_3.2.8.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/akornatskyy/wheezy.template"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fa10554c46b94944529c6a886cf85631"
 
-SRC_URI[sha256sum] = "8e286a5e708ae2dea75d17796885a036cfb5860b7202d111f18855919ced3c11"
+SRC_URI[sha256sum] = "4317471c0cb41a400874e05cd1cc5cf20c202408a5526a9a1adc333603c2cacc"
 
 inherit pypi python_setuptools_build_meta
 
