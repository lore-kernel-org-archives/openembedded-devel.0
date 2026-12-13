Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49708.1797142143957232356
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xk0WGqpG;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so3517372eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142143; x=1797746943; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=freQ5+YVFgYtY9fiii6+yY5b1spWl4EKt2EmAyzrD+U=;
        b=xk0WGqpGCW2KVoZ+EoOD1rF7BbWbJzBkOjF1JPSlh8X4zUcwTPwWmk3KeL8ZWFBS1W
         FbXkJTAsMBjeVhCmxcX2UoLc8Ohm14kEItS/M2ppM3YQhodlltTNhtnz04W6SAlY+6Lh
         136PCKSG8m0+Z8ipjLzW5iftTCs82ZIF1nq00dtK+bs0HaaGPwjDDgNCeX6UGu21PmLv
         L6UHT7RELxSzZ4DvH2dyIhBNBDmJrcukDtqf4xRuskHNBzByv0pks4ErQc+iA+NhVirH
         pTtgx4S2rXlg1v0Lz8XwMZzxlZ7/HAOSNf0UOalDmESKgq9qMIQVR7etQ5gayXvOCrR6
         CudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142143; x=1797746943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=freQ5+YVFgYtY9fiii6+yY5b1spWl4EKt2EmAyzrD+U=;
        b=qgpb6U+w/PN5gddYlT9SVfHSkxg8o89gT/khdbi7YjKJkusSTWZSgKmLPEXYg4//Q2
         aXoDPaPQfgoomrWzKpRs/3a/E5ifr1h7FtgpnveJPmwSNRLadknpLUgheYOBJF0n1OFi
         oBK091Z0V0p3aqC+t4GWUCmW/onKsS8mqP6tMPoC7EmuC5fMjF0aPy4ao3njovRyzP5r
         g9L/HP+8jDU3iLS40hcWQGBFjPgVA3NAWjC4Yp9fTlgpmCR/eRQjctEChOujbjhEiS4f
         pZyRg5wIR2msYKyMIZBVDABtUwjwFmMhTjshZVYUHqqoAdN04IRUel3eAG14Ie+owP6s
         fDPA==
X-Gm-Message-State: AB4q+uFD7h5EsgxR+6UDZZ/8O5ycsY2Wjb/z8a4suQ3nM7Hh3DH4F2+N
	jFgo58z4PmzsMzcZaTOQHP08UfZ8qXBptsrIhOM2ok1gmNnFNzAS6XCpEbHElMGWE3g=
X-Gm-Gg: AZFdTZcTFMVhE+TV+4w8MTKFhnAMcRMPRxbcLnAWeV60ahv0t40B/T+rSLJ06hX5Rem
	wROjlhZUK8LlXQ/JMr1xBxZgW8Rm6yiriICctY/kgoJkYGoXIcVqormY68TA8nJE2/sg/tCpulI
	TtbyOtV07XIVJ4VunBvwtM7DVIDA7sxMbMDCIgITnPgln6zb7hkrnmCbvDAqM0k+OO8y86SP3Xf
	vy5dt9JVDViJ1YnhrB4Do3BYgEWHK2K2Tur2b1QE3lmr93ZtNfaPd3u5A/5FKvWV5fFEutfbQPL
	+1Hz/nf/yTiWv7XGXSibPsWJX03yjlhPK2Cogu1Eh7SXceI+H6D4x3FiJEfDuA+fS0DYCX5D0yp
	z0aTNO4pyCiK9prBMqsrC3+mO41IZ0DAOclJBTcF+hf6oA1sbi10+rFA/x1fRmw6SwN2MKrWlw4
	rWFH77ezOKy2vvJPeTHpZ5ssLGAMmjQ8ZiBNRdppnGikZ9YWSs4voOl+Fj8XBopJsEuzUQPNc+x
	pCM6cwMLvreTz6fiMmAJ+hxzghEtL0PuttuVk4JRXxLal/NhrP8AYtkVtxn8fmsCaZwYwCbsOP8
	OPFohqfJGpnetbdHl0kkh+lFbyXhnFhIcejE2zf4qaQ6ms2rFhJJsjkJbbVk4BsFBJcd3DifpJe
	C5+wGjGmGpZtCv/plzHRYZgeZ8uUhjWiDF4/fdUwP8YQoIrnhLFPo6612aR3iuerfjSUACn5GtE
	lIZ7X3gGuQp+Z/PZZfJmmo7KKdl/rTmO4qSOAll1gKuvSOGWp9WHse6PQP/tFdXEaZHplws8q5G
	eRxfrLFaimyzEvGCF2rLKpdjwTq/0rG34/oHzDSEBMOPyQHHU/UaQqVx/RCUB/Vl53FyWzdNe6h
	47w4/MmCEV4MYnpqPNVZSzChLg==
X-Received: by 2002:a05:7300:3b0c:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-389fc98c33dmr2710781eec.32.1797142143283;
        Sat, 12 Dec 2026 22:09:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/7] python3-fastapi: Upgrade 0.167.0 -> 0.168.0
Date: Sat, 12 Dec 2026 22:08:54 -0800
Message-ID: <20261213060859.1403123-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
References: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134401
Content-Type: text/plain; charset="utf-8"

Support @contextmanager and @asynccontextmanager functions as
dependencies.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.167.0.bb => python3-fastapi_0.168.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.167.0.bb => python3-fastapi_0.168.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb
index 87f312e21d..1cdb1f1b1a 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.168.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "824ab1a0aaed21e2bfea98c9e4b77e673d5d75a26e7e2d61c599319b822cd432"
+SRC_URI[sha256sum] = "7f7f382445916c61eea70106ba4929099f661c17caf63f4e1d05e8013ec4e78d"
 
 SRC_URI += "file://run-ptest"
 
