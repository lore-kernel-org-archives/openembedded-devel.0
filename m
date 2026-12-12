Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32581.1797073482897603200
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t+9f+8Ua;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so2651041eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073482; x=1797678282; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yD6o3v4H6G9Q1DYnFO/mRxvove5A3+1wU8l1bfUQRjQ=;
        b=t+9f+8UaLHNrMQ+5AMByzyib7VrDw6FuV7KAq+yOPmQ1LjaeTirOab8YShFvT8a4tJ
         3xycRNCO1r/sHTmYvVTYoex0ukPew7i2PrMC9bg9TXDjcuFuXjSiTaX/8EpndBozTLsB
         kuBeT0svX/wCOnr4qpJq8AP0VvG6Ai8etLK+t9zChCJc+RAPpt8LiCtcUUVLc7Ofja/O
         GkQSUPRc8DRJe8Ix0gxNR5MehbBXzB2d+jZSMCgJMAmZvVQHEKPdy/GBpMHAuNYpxqjZ
         EXN0YRHuLbe83DYz9q8gbSBdEZW0z3GDOPAv3RlVlrjvk7G7BO+NP4tqCRc0Bg2jsiZl
         pw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073482; x=1797678282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yD6o3v4H6G9Q1DYnFO/mRxvove5A3+1wU8l1bfUQRjQ=;
        b=hmdDn3QqgVf3/14BlsbkVbNaqfityUgTb+SL8aZgrS+uF0HDap64HSivSYoPTAmtPH
         9jfpDpXp7c9hwbwA3EmkGqj2h7bUwr23HdZkJDYfyfyVlmIDrFIAZP9xwEw14Qd8pSjY
         mVp6yRq8vGaFU2MqtoLDmTeqEGYO2+dlwOLG990xe2+j4bmhbxRUpDzzR4SIv+Up+TPQ
         rDbOG2Qurp9/x+Uwx2sLLtK9DjdvO4P88jX3Qb5XWkuKoFrvyI4KeDqU4dRQLq9AIQLY
         tB9f6GDTGvdKsdv1CBsRmKJi8LscWPLoe3ymj7gmkEFxn6uR5S1I5HUY44IksaynaxxS
         02dg==
X-Gm-Message-State: AB4q+uG5eZpkPXoCNa+OmhHfGHTfiDTRSrCZkOP8d7yc7SxKK3ZKxaxZ
	0FxM4ff/WTgAIOjY1pqvySqFDOaZIKGzrKspEkYVtyarcHlrya6M9ASXauPqnbkbaIU=
X-Gm-Gg: AZFdTZc6MW/eZ9yIvHdr/wnBCfdQNnR2eHW2gATjuhEPe5IOGPhfyaj60I99RrixhQV
	R0vCB9ZleQkNHq5HdU1qjDA2IEylkIFGZZyj5HbuIAPlqNYwYpI7DUjfWLm/IZdV8v9wxzqI/uy
	0mU6kFaZkVs8Dgh+mHxfnVyxfWLY088CNyWjKs4PYPkkQX71AdyvQolUt2qJ2tYK/IvowwsB1/q
	2YSjP9Rr0vfxuvP930L6Juc4A8NHlq5J53HC3uXR4HR3MghLIIw0sBF1hS7xu+9OsinDnWs+ESx
	XefkkownRKJquPM1yFYto263qP5+00hnvIUwLoIUmJoM5Q3tqC7uHEPTixTFrwvH9D4BbGe85ts
	EY7Q40Rk8g9m4DoID0FFErmqaYgpT3YGmjnBjfR0j1F3PyWBRq1tqJPN62k/gaQ8l4z0G0oRme7
	h5KdeGNZn2MLfCWYuAslLg/LkZYtfp9gI5ELxUq4LxSOuLhgOpL51rlPVltdUCPV32HUXwLS1IW
	ugggeWxGlE8xWX2sSe11jA91P+INde/mNOHkDU+4bbW9yxfe5vm4nK5OJX5x4geCc8crVT5ykI9
	4D1FlKXPfSk162xySmRtbIOvrA6MtI0abv1Hs7g2mt7LdOOVatNonHK0HkOVo5gamDUQQz5K/oO
	JPLu1Dl+Ryha4nHDR/8Kg2g5dgOak/gqfeDW/cQ6c5OFWbAkBwy3q5TvxovXHJCfhagdRQLUY/j
	/W5WrcyNVEhimyS0hgPose2se+j1qfBTlFuVuzTt4bBfKa+n0hdzK/lLby6udCw0suiM7DWOS04
	376StGaAt+6cARXwMhSLS/8VCiZ/QHGNjCS6F/Dg7CfZCSoo6n+LZLeO8/tkzGJS3EZ7bylhYsd
	o2YFLGPNBaRgjUrggsVrplG8A8srJSWSy0qvZvLGh/zjUPk=
X-Received: by 2002:a05:7301:9e48:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-389f642ed89mr1642237eec.25.1797073482197;
        Sat, 12 Dec 2026 03:04:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/16] python3-pid: Upgrade 3.0.4 -> 3.0.5
Date: Sat, 12 Dec 2026 03:04:25 -0800
Message-ID: <20261212110431.3650968-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134375
Content-Type: text/plain; charset="utf-8"

- pid file handling no longer follows symlinks, enforces permissions and
  validates the file (CWE-59, CWE-377, CWE-732)

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
rename to meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
index 55667ac81c..be5b8be7f0 100644
--- a/meta-python/recipes-devtools/python/python3-pid_3.0.4.bb
+++ b/meta-python/recipes-devtools/python/python3-pid_3.0.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/trbs/pid/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=83d53cbd3105063f20305bc313464e29"
 
-SRC_URI[sha256sum] = "0e33670e83f6a33ebb0822e43a609c3247178d4a375ff50a4689e266d853eb66"
+SRC_URI[sha256sum] = "b9493cb927de1bd67217b73b72bcf7b811abb2e819f216020d67c1dd391d5356"
 
 inherit pypi setuptools3
 
