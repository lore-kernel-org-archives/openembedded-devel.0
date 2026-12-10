Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13707.1796875493796567506
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Euxpfv5U;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3579190eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875493; x=1797480293; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzF26x5y1VpwBgdkpt7EfzDNQzxqrAemWhn9jT+bL4A=;
        b=Euxpfv5UCDXu8rJp/kJlEX4yb6gPD+9PucCEbzOo0bdtafFrNLYEGMj9tuIpIAc/G0
         uaLoNWTQ6EolHFtXGAGUcLkVGZetwn4H5poHM1LhGcitHc3MPwe02Gdj/G7z4LzU6w0k
         3jMreKALLAmjfVwO9buU7qfalbyLqSW9Ke/03kn0fdSaVDHYrwYx7rq5fKSyxnWfYFih
         aIATejnHgKQbtlzECv/eCXMQAPl2ewSBJf//316WJJapIAZQPVOp9MatmfxzeOoHJbPK
         CaxOVA5mLZ47ual83LBr+xGFcd6pYI03ClEKP3JULoqupvfUHRAF8axbIrlUDxThrRNw
         CZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875493; x=1797480293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzF26x5y1VpwBgdkpt7EfzDNQzxqrAemWhn9jT+bL4A=;
        b=qoSr2zRJA2a/yMg1WVRVtTa3P5Qo2/dMS8dTuS/oB0BczKNfLBdRKFghCVrFYaU3jW
         tlTV1TZhC/SomDTApB2z7KLnIk/fWQolE9gihbPpgBAiu+T6LOrQOrB9Ue6NbhE7Clpn
         qOG8F34C2wAEF2SdeAj1YPO4ESXnz0oIPpG9pQIy6zI6ZweV6j3DLYOewESgeD5FhStz
         CYqTZiLAUu2pQwMM6Vx5aaYdsBOe9ayCC54oMiSPbIS4/GVdzvgT7LgCVgKsNRcheX1q
         rJO+T3eV2/p+hfoApaiJGSXTWPjeD62EkdSOq0SztkF0logdd/n7YDI/N3U8z5+hJhbu
         XVjg==
X-Gm-Message-State: AB4q+uHN+QGsCq3aPvvvPWZ8YuBMdADuJDhf8WAwarHNrE065yKx4aBs
	kbE+4UVMV8ZAYmex4vyhwFQBsHMKYjKtHxLVTCKe65xEBr7Ms67JPy7CqMHSuTWBtYzirg==
X-Gm-Gg: AZFdTZfmCUiOmc2ZIGRXvityyOjuBVjmzzwjBoI+LxD+5G4lhDr3XskX9AHmj8kO2wc
	nEA9cMpRJjH1OdYdUhrSlQvjUH4bTiu3dg69rVFDH3oAyCcroZqlCsV7cqPAdFLxXou+ETBB9Td
	zz/WNMjPSOKgxH7OyKjKdz/0gckgtzsMNNm0Y7+mYBNOXf6lL9tDq0619QX+Q0ZpE8eJ1MNapCn
	nUg0mxTeJP8KDkcZxNYVi5g2jQzUzgu5iaVgucH4t5vxrBYReyckw3pNAvLcSQo4cpwbvFzP2T0
	L2yiHs9AvkT4vJjvxHQuYiC+I0XAS9CxuxS3yAknVB3QZ0OaWL6lQrjzC9r8CYrk6kl436UeKKy
	H3wDhrzbvSW9uPOvg3YsDWHFr7v4/3n76IHmveCQ4zUVO89HbyncHJ+c4iExpffIW6kdHn2eKEa
	KpG+ZWUAP8hI2//HfWuwYG7OmvnOuY1X2nXbXhDzDEsy7b4Vs58Drzt+RYCzB7d0fU1yxNk+qfG
	R8AEeMb+/pPdPItkDryMmdqfQ6/aq/00dUKgD24oUyPgUu/X+tnBOyOGHu637h84ZDBdz1HJu4x
	Q0PsCJJwhUYBocQnAxUZDmEyzwngI0w9my77pPclA0ZH4xlq7tyATl2NqDtY1o0H9ty7iPgJF+G
	FgDWiFDaEKwEMEEDV8oHk2Jqv3qSvNQehsj2gsqgC9gAiCLFzgFH43VLLG7/n+Kf7EMXvqvsEWb
	O8bcZQvpYHjVerRt7VQR5mvlr0Cf5odVjw7w0VqLDg7mJVxCJ/Fuaeu6KnQuNs+rTz1V/Ym7ouU
	nHrdg/wnfc4L+PGHl4tW4tSXhmiMMrOI2ABMY/+d7ki0Vl4i7PzOBp/5Eiy4MszLXRWDZLysOUa
	6z1S
X-Received: by 2002:a05:693c:87c1:10b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389bc5925e2mr4525326eec.21.1796875493097;
        Wed, 09 Dec 2026 20:04:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/12] python3-jedi: Upgrade 0.20.1 -> 0.20.2
Date: Wed,  9 Dec 2026 20:04:40 -0800
Message-ID: <20261210040446.1701695-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134287
Content-Type: text/plain; charset="utf-8"

- Python 3.15 now passes the test suite

Goes with parso 0.8.8.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-jedi_0.20.1.bb => python3-jedi_0.20.2.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-jedi_0.20.1.bb => python3-jedi_0.20.2.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-jedi_0.20.1.bb b/meta-python/recipes-devtools/python/python3-jedi_0.20.2.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-jedi_0.20.1.bb
rename to meta-python/recipes-devtools/python/python3-jedi_0.20.2.bb
index ecf2b6aafd..8645ae708d 100644
--- a/meta-python/recipes-devtools/python/python3-jedi_0.20.1.bb
+++ b/meta-python/recipes-devtools/python/python3-jedi_0.20.2.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5ed06eebfcb244cd66ebf6cef9c23ab4"
 
 
-SRC_URI[sha256sum] = "2f71208c3f9c1bca057c0e90d3f272aba44ace88fc4067d7587e9e069331b7e5"
+SRC_URI[sha256sum] = "51e9459f2384f89b4e5cf3da17f542bfaf83ff33291ff06ef675afdcbf2a8301"
 
 RDEPENDS:${PN} = " \
 	python3-parso \
