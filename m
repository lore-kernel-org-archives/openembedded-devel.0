Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32585.1797073488380618929
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZVNPTn+3;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1534679c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073488; x=1797678288; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVNmMf26DVipNCNh7lJcmbqovZI4pDKWvYqJALzkRQ0=;
        b=ZVNPTn+3H+0CmXxY0F53yzVNomEYcFGhxsiJbHmqpwKxAAyVvMHLSD9QGPSZeXCZ9j
         bAglFWLOfTKBapuzDxS/JRyCV5X8Rny2bun12Hbj1ds/+/Lo5lZSBwekjYqgFDOYesGT
         CnvJyePner0l7aBkfJ6g6tRAizp8AYi2/PxKDgljR8FJhpeojXTyaqvSzdmrQlCW2bUV
         VFpsCixAn26nKrmHgT60zd5+vFqpTu3lAcpMC2aFjuT2sCrjIdpb3NoPn0q7XKj1suxB
         4L0jgsea6jtVjq6HAL6kG5KikUTsbrMKtPcKElYu2XWQbJrnqHj1Bg5a2aGeAi/z5119
         W01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073488; x=1797678288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YVNmMf26DVipNCNh7lJcmbqovZI4pDKWvYqJALzkRQ0=;
        b=VKvWx6BH+U4sGhHSTD3z3lsxMrGKyR17smV8Gsa3F434llKi/ZG9JutBJ/6wFV/Ckp
         YosxL+lJO11p4FZgoxQRmF/2OJhIMHgSnLutWprZmz0maAnUd9QvOewQXIorYziYSCii
         XZisC5JwCd8/iTKU5ua2dRnQ/AyFxN0z9jpWMDDQaPt5Mb5rpghBpi/1rRTeQMha4O72
         7dx7+tajkuhHxbAotyb1TrXamyDFqh7Y1YwPE2/UDh0bHTuzvWKGvinZUmTAi/d/4IaZ
         qxb6KgX29++OOZPrzUdLYyOMsmcoov0ZMDnAmpu7slqFvYTrB/cNbR03FgjB0e84wdEl
         InGQ==
X-Gm-Message-State: AB4q+uEDkacZoxT/CY2R5mnH1ccN+/KpXD9fzTgdYCl733v2uNglaTyN
	FzLThL4yqCTsFOBh7TLBudbwz8vn/xGET56v0DG+LfYTC/cJuYWUto2qYHQl932Z3dg=
X-Gm-Gg: AZFdTZcsXYFN0cxG+6l0GeiJLDD3uxrB6MBr/OQlU6TDZboRTHU9m8Qc2ygs30MkovH
	UFjjrngnrdtityTWUREWXWOVrXUF3BceVPbCM0SrgrfCBgF/nRy/9lazV6+cdM8GBvrNyKDJ+Rt
	UycP6XiYNtWhYeMDmvj/h6FKEwcB4iWdvyPLH1KkCwmncLY97iFkTZVgkyGpGzujm5t+d5xEivy
	7i05eyAtFLl1h8oslCyZfidKYdHe/WbEQpwjqTJKfKEKwt0ydTFBXUMwWfwx8+4ciw4TgkjPLi6
	oR4TCnKf8zRkVRuk+dtzOaVM+KOJXT2DeIRl5HhURP0Lwd4fLAXZZIvap4Y0IOWki1gtzIg3ciO
	c7qlX7KoonsyKVb7aO6unicnTIVduoVqg2B0KTn/oHtxg9Da87uBsIJAZ3qsJxf+uztBX0WIiCe
	dGPTY5eWWwSUzsgAnHqmw5wsf86O8u/7LpMNlrt5hkxCRhDbKQ965gVVEySUNlrU4Rby/qBcyYt
	A9NqX54Tn8Xj2v0mAf6Qq2t3Fynd9bDaHacpB3J6v9Q+FmCSEv+V2jOBVo2lHeU78PxL3ybC2zi
	tXydr/sOi2P2kCJ06ni3IPdd1EU/GzmL01eXd7HQMoMc/iUqaz9oikp4qmPdOJuTIGKVc6WY+G1
	HLePLujZ8jr1JZ2qmiyF8yxTGm9OpvGZ8aAYimgITw1UOAIFd8tPEq7hrAVAmoxtwQZ5we+tskL
	74spdFUAeSrkLkzpJGzIleCN37TQib5cx69IuYzyQzKdsqnwBGsG6HVL+rPaCPcfrJuU2n93wzN
	iUuyhZluu0mbQdgfpaIE5elF7Wpatx9ZlB9mJ/qPjgAze7gOS6BL76DXrAT/5Azk47ZhTV9jrPc
	7vZJ5vgVoxqyao2oUuYjJCNKLw==
X-Received: by 2002:a05:7300:8188:b0:389:f269:35dd with SMTP id 5a478bee46e88-389f63ee605mr1909534eec.36.1797073487800;
        Sat, 12 Dec 2026 03:04:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 15/16] python3-scikit-build-core: Upgrade 1.1.2 -> 1.2.0
Date: Sat, 12 Dec 2026 03:04:30 -0800
Message-ID: <20261212110431.3650968-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134380
Content-Type: text/plain; charset="utf-8"

- settings: format-keys for extra keys in formatted fields, STATIC fields
  can be set from entry-point config
- dynamic-metadata plugin settings can be filled from declared
  config-settings
- experimental variant support synced with variantlib 0.2.3
- minimum supported Python is now 3.10

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...t-build-core_1.1.2.bb => python3-scikit-build-core_1.2.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-scikit-build-core_1.1.2.bb => python3-scikit-build-core_1.2.0.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-scikit-build-core_1.1.2.bb b/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-scikit-build-core_1.1.2.bb
rename to meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb
index 5e4e80d816..04bb40fbc7 100644
--- a/meta-python/recipes-devtools/python/python3-scikit-build-core_1.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-scikit-build-core_1.2.0.bb
@@ -11,6 +11,6 @@ SRC_URI += " \
 	file://0001-Find-cmake-from-PATH-instead-of-CMAKE_BIN_DIR.patch \
 	file://0001-src-scikit_build_core-Don-t-use-module.patch \
 "
-SRC_URI[sha256sum] = "7893709119c5ab1be75cd10442383132c9433b9f104dacef5185949efbea7974"
+SRC_URI[sha256sum] = "03ee1bc2e82c238fa175a805444f9d1587e0e36fd55243b14486c970d8601826"
 
 BBCLASSEXTEND = "native nativesdk"
