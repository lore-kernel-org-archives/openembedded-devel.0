Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12343.1798908063884136301
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WPSo7Q/5;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d6231bbce7so1726752c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908063; x=1799512863; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CRzbkf5giJSE01AK7HeDutqNGluw4FwBN43xiYari3Q=;
        b=WPSo7Q/52kbtA1jG7kkEwnzCFzVv3cwIOxvEnY2LCU0p9IL8BRkWi7NfZiztV1zJGH
         jrCt2FNnRc0wCnLdng/8eNj7qNcMKNlUwP6YV1SrwEQ3OrvyAxyZihJrK3Wq2T78ABCm
         9TEOdQVKV27X59nnTR7sTP5rXSdNjJSaIFEXA2JbauMJqgc+b5FyNnV517NrZfRCqohA
         LCzhiQlAeuPDyMNdGmepqyTV+rRUnKpCWT2JqrJUV7hHiyowVxdu80uc/Cf2UyZ/d6oE
         HXZpY54osbG/Zl38O6wi9lJ3DJpHdWS1F5cSMIBznVCm93bDY5bAOxIt6OmEczZD+33v
         0qng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908063; x=1799512863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CRzbkf5giJSE01AK7HeDutqNGluw4FwBN43xiYari3Q=;
        b=T/aSWYGSJgIb609eZ4494CewyN3XeoJRGyIZT62r8SVAE8KxDmEZyo1l6awvQAC5bj
         4xbjR/GvkzBya+zYJkMRSJaXePT2q/WZ5E6+OmU/+1TVK/yRunEUcANtxL641sx1EA1k
         RXKg5yQvYhsFBNgTulihlDSm9niilrgiE1jIPbgfneBqlcMh6mwjF4i6VCXQ/E7dTwCT
         zEurFaZSRMDqM2065dMfVl7Zqw7HXmLYIKer8vMyeGeHN0ih7AhKazKhpJiDGk3Vv4UF
         kwD7xpmLsyaxTVeA0ioZTEDdFmR3wYK/WPdXA6vqggYXJ6qIwwOdJXTB3g5vEsU1FwWf
         lGbA==
X-Gm-Message-State: AB4q+uFlQojIKloMtAQ4d6lSdRpkMBF4Dzwl90vR0DdEhOxjL2lwttjZ
	o+Q+3R6B9ENH+PmjpqlUkU1sW7ZIEHUmoyUI5rhTU/ThUztnpudhKuJj8E7Z4saXpFI=
X-Gm-Gg: AZFdTZfHF5I9ejflVJfQV90Ilrb745R8mB+KyKtHu8Df/rUZ6jWZMKADQJbkkmpGARI
	5JqIURmr2YLf4c5XGZUEIZ/67qae2kBkC54VdHsqfbqU4/CYZeVlo9HmnIIgIrxPttyc6QyfkD2
	7dtW58ERojOL6591GSoFniPL+eHwlvr+M40nEjci+HzMdw6GO9so9d0sUCC4lZidh2l/JKIoU1u
	NYvV5sHBFCi0EwDdQfLP9uGjYqcJ5OmhqK6+wa8LUaHItiJHFNUB87D1CGgj8m//dzj1iF42gdP
	4beKvsGoICaDHNTv+1DrT92zBK3BY6P4QLy82+QCPeA/LEM4YLNEQk3aINY9S8jCpYTNulrJlzA
	Lpx916+YioKQ6cESfbyn4zrMKos1p5rJ43CzOPihY9PRixSw4DWdWvjHjusVaYc6ClcpYroIXr9
	GlcukFm+TcISa+uOCQ00VK/6hKo11FR5HiOkf5KMc/cA3mCsQb5Yeum877/rRJGF8DSSkKTQ7Sb
	eSwYszEDUufLIfZuwHoBSVuVxeYOwaVADJ7Z7gd9bhMtgYsjTVNqhTXxV0ofyB1DV5/Cl0qEAuY
	/ih3WVr0jI9qwR/yc0xvutP6t7QvuBPmmoqy75i30sil92KhK/d3l0uQ6ELflf7i6lI0nzeRc6n
	2NrPvq0XLd8Am1G5KPiCpHsJ4nDJEPwLjR3lLk6g4X9WSVbmtI6HY6jiFzUIY6z0vet3fr2ryjZ
	r8mEH7xQXNh16/+QRvQbmwZTbwza18kNZm9tnQ5UH4BDpR4M5kPhmA4aNKiR1V3DC+HJd79oRmY
	AzTlTy0OrKwtltIFWD05rdGZYW2h4VKr82CHRhqexKXqx+K+FYoOvoT97PzVJ9uvA/v0WZWaB3q
	DIQiyN2BB2p+qkEGXkxtGkmN2ENAFsqQW3Or31xnRSDBq50=
X-Received: by 2002:a05:701a:6991:10b0:1b5:b713:5863 with SMTP id a92af1059eb24-1c9b89402b5mr37418619c88.20.1798908063212;
        Sat, 02 Jan 2027 08:41:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.41.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/5] python3-huey: Upgrade 3.6.0 -> 3.6.1
Date: Sat,  2 Jan 2027 08:40:56 -0800
Message-ID: <20270102164058.3684578-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
References: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135273
Content-Type: text/plain; charset="utf-8"

- Redis storages: leases and a dead-letter queue with acks=True, needs
  Redis 5.0. The Django and Flask-Peewee admins show the queue.
- hueystore: scheduled tasks are enqueued atomically. A relative expires
  on a scheduled task counts from its eta now.
- Keep the microseconds of eta, expires and revoke_until, tasks could run
  up to a second early.
- FileStorage: read and flush only with the lock held.
- lock_task() no longer releases the lock of another task when its ttl
  expired.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-huey_3.6.0.bb => python3-huey_3.6.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-huey_3.6.0.bb => python3-huey_3.6.1.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-huey_3.6.0.bb b/meta-python/recipes-devtools/python/python3-huey_3.6.1.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-huey_3.6.0.bb
rename to meta-python/recipes-devtools/python/python3-huey_3.6.1.bb
index c710db35bd..91dfb4533a 100644
--- a/meta-python/recipes-devtools/python/python3-huey_3.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-huey_3.6.1.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5cac039fcc82f01141cc170b48f315d4"
 
 
-SRC_URI[sha256sum] = "31b73f4df43d647cced5a6e566240b01e9d76361064f51523730af92a4c4a171"
+SRC_URI[sha256sum] = "aeb7715ad2dbf3cf68c98178b01b6bee5804331d4edfa226c9dce87084d2eb4f"
 
 RDEPENDS:${PN} += " \
 	python3-datetime \
