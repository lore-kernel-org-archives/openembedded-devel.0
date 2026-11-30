Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28561.1796028456458837121
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i8ERenQP;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so6057176b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028456; x=1796633256; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCsyQ6W+caz+BqL5loFxqIHE9cMSo/2r5DkmzHLZNsc=;
        b=i8ERenQPiTuTSHOLuca1Twn0ULPtlZDMydis9rSpIE5c7rkE1gCrCBPU1HhI3t6jWi
         ZVjzO8/u00vI8h8G7fMr7ApQI/ov6ncvL3gFWWgbD54wsxsRzwtj9sOrlHC+HmVgb0FS
         wOrsYiHICNNoDJMXOH5VzfZnCQZs2NL3LyKKdexRppVcflG8aqwACxxfUMzGAVVoGX3J
         lZTLjajaL9V7Vc7HQRSEOwKLFIJqtOdtbVItWvWV9GnnYZgi4oDxKOBaKNHILKGRqXLN
         Y1imGWKpJm/tV7sNsCfrczk9ilpV/bznmyUVW3Cu8EKBwfBa9F/EWXayjUmGerK1DZ48
         SsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028456; x=1796633256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCsyQ6W+caz+BqL5loFxqIHE9cMSo/2r5DkmzHLZNsc=;
        b=EyFWP5UPS+U2gOZBttkgTQ/DkaEXChk18G2zZ0eiwox0bX3yyLYtjzsS6NgIeu+ov3
         FCnq5UdXM/11v41MLgqoEtmV9q3TBFJEFaDREGg5sx8POd670iuJIrgUje18IPXdV621
         IvAi76aouAxV5SNr9y/hCrTe5eCQEQkFuOVr7mXcTLZ2WbwbG1qlZEJDsR/Qt/0MEX5K
         BHsCdeyWgClGJGhYMNesSxs9vRp4HoEQ6lViGJ+yGZpTiqf3AhNbbGwfwt3R7K1Vd2gB
         LhWK946SwTunNGpOGOU4dVFehFivSQ3kfAhoAtq0ZKO28c/qBZdKZzczPB4814pKfZJX
         JLlw==
X-Gm-Message-State: APuU4Z+XAruadE1SH7M6k7fpAD89/lbJWB8SQX4JtZyk7EYGyoyhzpXh
	ZmXmbkvh8IXqpBxVguClKstqSWZmpxy8czSkV23wgLrVMwICRLZ2XyHvVjI6qtnN
X-Gm-Gg: AZFdTZf6oeE4rn01dQaSV/5nLK72u75wXBLyWZ8gYp3cSiVl1g6+rpzMTLXGvgtLh0e
	swc22uiQTX3wwcP4nEZLc7fCFHrdZeibrMLCzLQRiPede4PMW/wrICuO4igndpONszUACoGLs1M
	OS58VyEpTPxfdKnUld1EGgskltlWWyTh5FsQlWW8LFhscqN1AbDshjVRz8P2EgUdCEzvZrMRsaQ
	HLEfkuk+4v8Y1Y+bcQFHOAaQfQsb/yv82nBhkQ/X/Ru28dbnHS8lb86Q5ScMMa877SgyInSx76I
	DVqj+ZbVjKZsYiwBNch7J1K+zxVefnU4Dx3Fr60XiLNoCIocc0btz+CGplYYtal2crnIawrzlkR
	zIw9q43hq5AylUt3ovEwqvDyJM8LtSy/BTNn/7AgXj46sxKrfiHPuv12Ri7D0hSTQMX1Ud+T9JJ
	GsNJYh0hJF3k/ByBoRYbi/W7DSNCyJ7v6X++QIKcV6la/kVd2BE42vzkjRYhkZtfQVy/PB0REWH
	wHaktm/vqUkJ4vbC444PALxU+htYMqKuFmLU2LtE9jrYY91lWfDmRIZsWzP4b0FTpGkb0/2sol0
	0ZMvoI8PkbxPPyJFb4IGVa/wW5SroFE1EFDB+zLJ4rTwQTOXtpkmO3I38qp/vik6VRpUWArix8o
	Z1Ii1Gpk/FvJVa1e5MonjIJGck+QgSEpFSir3AvSlsqYO4Su7aaFvG48ZKPQM4Q9ImcKhh3UovM
	w76xZIoJINKXtMB8EZMYgEd/dfxl9mLrxRrxS6QgjoCfPJT0rKR7BKHdJ92A18kq7Ds12Fs9jzL
	yMKBNoH9+xTcOnbHgncvOOQys76+iZQu55LWjRDBsJXN6TVS6z4VrDEKHDaCDQO/5iY/b4FgsgA
	qvZH
X-Received: by 2002:a05:6a00:a117:b0:897:ffff:c18a with SMTP id d2e1a72fcca58-8c8796a7cfbmr28442445b3a.7.1796028455869;
        Mon, 30 Nov 2026 00:47:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 49/72] sdbus-c++-tools: Upgrade 2.3.1 -> 2.4.0
Date: Mon, 30 Nov 2026 00:46:20 -0800
Message-ID: <20261130084643.1500716-50-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133486
Content-Type: text/plain; charset="utf-8"

The code generator gains custom direct callbacks in generated proxy
classes, sanitizes arguments into valid C++ identifiers and fixes an
out-of-bounds access.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{sdbus-c++-tools_2.3.1.bb =3D> sdbus-c++-tools_2.4.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-core/sdbus-c++/{sdbus-c++-tools_2.3.1.bb =3D> sdbus=
-c++-tools_2.4.0.bb} (89%)

diff --git a/meta-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.3.1.bb b/meta=
-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.4.0.bb
similarity index 89%
rename from meta-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.3.1.bb
rename to meta-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.4.0.bb
index 56e8bd9234..5a102b2345 100644
--- a/meta-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.3.1.bb
+++ b/meta-oe/recipes-core/sdbus-c++/sdbus-c++-tools_2.4.0.bb
@@ -8,7 +8,7 @@ inherit cmake
=20
 DEPENDS +=3D "expat"
=20
-SRCREV =3D "ca073434d2c03c2b619f7e23f285cebbf32c7e46"
+SRCREV =3D "83c6786e843795bef1667c178fd387cdafbc5d84"
 SRC_URI =3D "git://github.com/Kistler-Group/sdbus-cpp.git;protocol=3Dhttps=
;branch=3Dmaster;tag=3Dv${PV};subpath=3Dtools"
=20
 S =3D "${UNPACKDIR}/tools"
