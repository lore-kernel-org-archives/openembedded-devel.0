Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13830.1796875492994697853
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dST/FB/6;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so339006eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875492; x=1797480292; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaAEzd7Huy1CTu8dfWPxRWg4Q4X56Y3IMnoE5bcKdKQ=;
        b=dST/FB/6zfNWY4mq2Rh6lGfzndu2LMUvxQ7v3yB2eSZhSR39Caz1QPB7mqZTlqA3ol
         rkycBdZnqvpj/CP17suu/O0l2u8l/kAvBxJtrtrp8uofyqWUYpJqVjZaY1qXPXKgoIuj
         J5pbeOc2KIkussL5/o9aBX3xEFHUEg689foM8nIfj3eK37CUffKoEHBqkVuFFgjGnTyb
         DODJRpBIXGvm5A21fBq2lXY68pR8ePBIXzTbMwvLaaaEmocM4hgcuURrRiYfksWn3BZI
         DH0XB9cuA/i5UXEfyVGIJYGq9V2a81tHoLE08f60YmRxJEoJYvy7vrFP/Y984oDJDlC4
         8GBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875492; x=1797480292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaAEzd7Huy1CTu8dfWPxRWg4Q4X56Y3IMnoE5bcKdKQ=;
        b=ITCYRHjcTRpiLDYcUmgHjVu4vqJq5OBCC/WRNPwlcrH4gfodkbcU7sjZ6oMbQap7T9
         FU0Hkz/W4fT+Ju9TXU2BVO89c1d1LTv3QUOiGz1iRr8ChEWtDq5ehhQG1Ytp/zfIRAIv
         WHnvXvm0eRUVGVxrG6iTgRDpVPH41iHhMr+9TErYbhlR/qI1wsg1DddosPHiPHC4p1LN
         I3FJKnEAz5AoQhXeYXfmT8G7ZAtiH/5Llho4riMMxrhia9qLOECyCb7YM4dK77aG4DpR
         mIDpMqZvwQcGyPkeLtBw35tC8gATYtoskS23MKQZH8GM+ppJ7FnxK9Zozi8hIQkUZ6x0
         kMTg==
X-Gm-Message-State: AB4q+uGWzStg8mw8HVxy9A1DJLzJSIRQdA/smms5omm7ykrZvCMRCduG
	HulplXyM4RvJTgNFSdCk4holNCFf3ZARFc+ZRrjIDsrV9teghD7CbpoWDBLxTkHNjxyg/w==
X-Gm-Gg: AZFdTZd1wNmy8KWB9kg0sTvA6Vpo6qun/xbnloYN3S/UdRuctbv9uFLAQL5a3hAToYk
	nPDjfeDVxcbBbldkdxVB5i+wmihcBhU56cF1YSmC9WPWqBQPdh3jUdApxYXJdFCFyrn0SMMa+/x
	oPrY1Udzyhu9nigf5cWPVvNXGG73OBfM1BjMRN5E5yCQBpSEN9MF2rAjxsGD8B4EvCExHwUtbKT
	NJDZnjqa1yIaRUfSUHZ9dhsy3gJJ6Nbg2l3Zc/GVAacZA7wFBuuZThh4pifXW07gX+Yp6EkNOFk
	Q6ivkT2HNjD10En+Ynzg7urQ8u9z8YfETECCy3NV0Efz9MBbNg6JJ1W/ZjYHNJElS0dhZu5Oh5Y
	dT25fZQlTcHGr51UCnyxaymt9qnqq+9/9/l9IrYK87gk/ucLkA0rHkPqa413tbFgZLV7D3iarhp
	kIE5JjuerbQfvsXDTU0R7dIPvutrHvVIdYn7SyWZG/TOUPtmckkG/oVRLY+WDprV75YMpziQeFa
	/mtU1p8XF7j4JNulux/eRIJlPgTTMT4LxZVanXUg7UEx0KC+HNGy6Hc7clqSt889G423z6i6ccH
	1NIeEVLvEmCystNcXCskxuCU/x4yDrWgxlJeuQvlDc4VmhdEa4UuQpN8up+kwiyFcWoj+DWSw+t
	fWHCY4jBMzU/obI82LpTWWXh56LHbV/TCLqG3PwEgPKEMfbTO4fmiG2JinZPCoSoah6H8t8QXnV
	3FgU4Xe6Vq6RPFIlZOwYezi8bJdGinjszdgMf3rGGnWmYViPHoxOE4yePDoEljrxgcSZWf1VCtp
	yWlCkVGI9cHn8xBoNv1fjkUW2au+zAalQhjAMlSfQCij4sNZDc6BpRewH1313X8fZuYju7a/tL/
	DaMK
X-Received: by 2002:a05:693c:2204:20b0:36e:800a:71fe with SMTP id 5a478bee46e88-389bc23bed2mr4628752eec.1.1796875492199;
        Wed, 09 Dec 2026 20:04:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/12] python3-parso: Upgrade 0.8.7 -> 0.8.8
Date: Wed,  9 Dec 2026 20:04:39 -0800
Message-ID: <20261210040446.1701695-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134286
Content-Type: text/plain; charset="utf-8"

- drop support for running on Python 3.6-3.9 (those grammars can still be
  parsed)
- Python 3.15 in CI

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-parso_0.8.7.bb => python3-parso_0.8.8.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-parso_0.8.7.bb => python3-parso_0.8.8.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-parso_0.8.7.bb b/meta-python/recipes-devtools/python/python3-parso_0.8.8.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-parso_0.8.7.bb
rename to meta-python/recipes-devtools/python/python3-parso_0.8.8.bb
index 4e7a112c31..1a6393017b 100644
--- a/meta-python/recipes-devtools/python/python3-parso_0.8.7.bb
+++ b/meta-python/recipes-devtools/python/python3-parso_0.8.8.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=cbaa2675b2424d771451332a7a69503f"
 
 
-SRC_URI[sha256sum] = "eaaac4c9fdd5e9e8852dc778d2d7405897ec510f2a298071453e5e3a07914bb1"
+SRC_URI[sha256sum] = "8cc31cc3fce25a75343bfa1bbb4037700fb9f695a6c4c3032b3cc4a53d1b996c"
 
 CVE_PRODUCT = "parso"
 
