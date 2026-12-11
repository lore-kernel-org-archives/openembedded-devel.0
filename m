Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7043.1796974420705436461
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IYwYM/Il;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso1109447eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974420; x=1797579220; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lthCdQbDkOmBRLNqOuU0Mfi9o9I0NN1mQbo/a+pE0xs=;
        b=IYwYM/IlvAOEhOsPUwdfgQqa30YJUKrr17wBCku48ggoA+yOq6Q3N3MacE66M6QHWt
         xXGeJPo2a1nMa8FD1PxX4SiEcSzpN7/GvPgPYNnPCUQrH+L58GBhgiWF2qtRrQYWDwHN
         sxsSW36T1uCKmKL1OjJ5dty6cQtyf4ZE/k6vmucejtbnvYzfOnGVWugVtf/2LMH1kVU0
         U09giVm0TbhswWMdVroc1DPzeT81zUSM03CNQ3m8Dk37yMZjj/ySJ4BZ7otHaORzmiWq
         //VXp5Vr2paaH6BHlJzedJSKArYPrIg4XqHWf8FP/4tItLlkhcMalGpohLtsreKkD6Ev
         CQDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974420; x=1797579220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lthCdQbDkOmBRLNqOuU0Mfi9o9I0NN1mQbo/a+pE0xs=;
        b=guZcwAkP73Q/OvIXUBSpb0NaWwJu7fGG+492JpHxYtiOwDAt43Qz1n5DVGizwdThgp
         jzC29v4nMELjNmRx9HobKQtmyqBXbi1Kz29EajoiYPL+qfHEdYbgVThNb1Pf0CgEPl79
         57c+qua4k8mCy0Cg5tlxHikCiOPPGUTVvYkzFDw6hU3ENwHb31lqI5IutRZcFDCFJFzQ
         cLf126Ke0ro41OrSdgzC4LEq0RvLfZvwWyBDqyDz9kn5pS0zjkbgImOhA5jj3s4HjCOP
         cA4RdF0aLyQeCcK8k316O05bJ99HtEjVvDNdKfAwJThvrXH3gzLoYAuLv9HnjRna3FYl
         rwxw==
X-Gm-Message-State: AB4q+uH6utcvNsJ+PmvK1SLBQqbh/hq/07v73GuASLkO6zWGcRmFJ/Tx
	V2cFsQly09DAwu9MZBlg4WqJfJN9bZCK+sdMAKvYYHBrhV45AVy62i0f5m+jfCfV09jlNQ==
X-Gm-Gg: AZFdTZfXVEUQBcEX4u+VJPFm5MELaEzjiCiVkm/mwCbxzpIczGHxvUH2nmUjucDJ5Bg
	WMDoCnK70MUZ0K8062vmlSvA6pkq3LUuqjT7VcN02C9NVXG4CH9J2bA4OaIb7vZ6JMGTlihzy0O
	+LTRDUVOAqZ+qS84kT5/Yg7KkcOqx7NyK7sgqeVoJZ2kyfuCEYl2Cf03X8E8z4OaUiRhaGNAZDS
	jQW900OhlYZWZHv4A4pbYSLgMEMaO55CP4P6buMEaQRU+F3/DlVpNYP6dXySSOhBD/OvAmRtBR5
	5YXUiEA0JQ3KjSdqLuk/YO/VQmh14q3lLKeKWCEu4QxztpdlDwOP1lYeHzXQvpBCy/Y8beVEOrE
	T9fb1DIP/5dwQwIU8y8mxN1Obb8tfVCbzRJOT20xudV+7xkfiZJurFihAGvH2D9K9eAtG6edpNG
	4fpZc7KfOfbTdd9T5LHbPBuslunD22kKaIRCLMY+xsKj/rR2PRDDTP+KAyk+fWTMJXlNOQ3hk7a
	ok18cjBxdlFBKrd6Q7EQJFneMrMaBBw6eyICgVeIaSTIfelknucgXLrMZcCPDFfpJUhcv28WMmr
	+trt5XvI1k+VhQBDipiEUvnmytSPrWujVI5BT0MVAAsovqWSPaLECm/aOILWQmArg2nZbXnxIjR
	Hy/84kA4IMu+w1qNOE0d3lBvng7fO5e0dlEbAVm9TCA45LJRMFzif8zeZIOBr+OGHho2hzyw0Zm
	BOf5QHrk8RYyoYbN4QMtn7wCtIjsoSBIWTeSG9sGBiZPt9vHPB9pyEFpAG58KGEclp0Olak5e/L
	Qdb/xyi+h1t1DF1dtBdaEdnG3gwTc3EV5kIxzFcilruUmdtRbMJ623fzNGm/fLw5Loj0Rvb1R7c
	k3kSEJc0Nh54Enk9GxoLhnz5fw==
X-Received: by 2002:a05:7300:768c:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-389e36bdce8mr1964215eec.34.1796974420044;
        Thu, 10 Dec 2026 23:33:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/6] python3-tox: Upgrade 4.68.0 -> 4.68.3
Date: Thu, 10 Dec 2026 23:33:32 -0800
Message-ID: <20261211073333.2956062-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134333
Content-Type: text/plain; charset="utf-8"

- tox quickstart refuses to generate a tox.ini when an existing
  configuration file cannot be loaded
- reject -m and -f with legacy --devenv

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.68.0.bb => python3-tox_4.68.3.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.0.bb => python3-tox_4.68.3.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.68.0.bb b/meta-python/recipes-devtools/python/python3-tox_4.68.3.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.68.0.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.68.3.bb
index 203bd49d21..ed67f2af0f 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.68.0.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.68.3.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "a095223adfe4aa5acad5eafe9b18852fad2bcd28eb24e5ecf31bd3427198e80a"
+SRC_URI[sha256sum] = "b0fef7470a903aca0d09200676d05b326634ae2c00ee5f116499bfe195fc873c"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
