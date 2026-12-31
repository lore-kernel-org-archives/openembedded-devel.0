Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26847.1798678727713464405
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iRiIj8H0;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3627246a91.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678727; x=1799283527; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtmMCWIRSOW89H58I2ae3WwMTRY1FaKrfg0KOphzDJs=;
        b=iRiIj8H0upPOI/89zmvAtiP78kvCmpb6EsrmB/d9ph1E06/MIvznAjzE8OpA4+DJMN
         LDcTTMH7VQ2GmOyEEuRJ6Wkj3H5i868/LeorDB+wDjYyA67JzIFxw65wzN3HsGQvygjq
         plpMkPNtOgBo7QB0OAVAgC2H9p9DV9EAsXjbOrMzjeuPE1t5hmnsSiN6rNTl4/BgVC4y
         +cHgKVgNO3Onj/xHZhReEeVvsi6+Gqc3/JcQa7Lbkr7m+D0nLFyStsY+iebTJ/OospRo
         jnxXQcHbmZ4Ng/8YFNxiENQmhSvv6XTbRoL+/Dxzfy9MvtoRlb70FGgjWYEa/AQWpp75
         oNDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678727; x=1799283527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtmMCWIRSOW89H58I2ae3WwMTRY1FaKrfg0KOphzDJs=;
        b=jAC6xhB4LIDW/bFumP8F8wDj8yah+0sYP1hxeX1mCsQEhR+pqspM4FBoIv5C2w7V2H
         hNodoWHhUTGXIKNXInk88VAM/Uk87yx/zO2nt61MzW114GPaWEuXajZdTu6xuFCpaYRO
         FS+3FQUiif9m2vV/c3mCuitkE5bNf5EkrPKWeNGYQQ61mi/LAYbV0Bb26Memq+7akWPa
         q5Y0fgotvZGlbb+p1hyUqMf1U0InhfYPWC+Op6q1nEmS5v9wKRo6Aj4AIcAvhg4aj+Td
         G+Ve6GWqwHkvIeFELwBTA5qY8Z7TcmRaFXFtjz1MVvx2PjV+gbb3396QIjqINMFH6znZ
         lZRQ==
X-Gm-Message-State: AB4q+uEewg/4KNTHFhdhOb3AaLiFCy//lS2PAFf9wdrPIXk33hbV4tbN
	ut78c0o46J2PUl55xkM+GYKrj/+5enRotJU2o6eJfW7DXtfkfuWv2sEnOZXvyi95
X-Gm-Gg: AZFdTZc/HoJhpAVGnnUKgUh+RVvRJuABuO3C8zyU93C3SDmpeVbiah98Us5aRdpNda9
	f4Q4a8q4tnL9QZll11A0VF2/mL0IDYgsdHiM37jSfK8UqqeMcoJMm+QInAz+QJtVfFtfWGfPRoc
	bq+U0rH/sqRsm5oks2WhDCQ4wZvYxpWsVeJ5YX/lxnodhaVQEFTBTBE/bRL6rgLR8oFqf8HY5Ym
	4vaALIRrFTNAbvFldOxg8Wj+XV15AUAS6/wyk8F61jhfyDR8UlnTxyNK84IDUZn5mU/TMfbuFZ4
	j2Eg22Ur75aRHYBWztUtP7JL0/Jf6qeXQRUSUpcPplFjm/2noArFsLALu9/5vugHM95IohAu2Of
	teFfUZ08g0IrYeSb6oXFApt0QsEjozjF/Lzk9nVCjceeoisvqX5mX2gAlsFsb4TxZH3k/4lTYEm
	+vzwBdUtoY+/HaBAMr2h9rwSLXNh1EiDTC6amKJQ0Gxl5hHAVoBFmeIo6ATkYtyti9QD7k9amZx
	GEYaN32yZOBdD4mKdHttPKsRM8DOginWjSoYw0Z+44XBg1xIqmxivPePYiRm5F6Wvvd0AWzmOxO
	mlC8b2GLgV8WBt6hd6gEoLG37BM+HP+wOQQt7aRya87IBUpTbGi/HIDIQ8COUaglPHELxIlVrBy
	qvp5vG3FdFb3PjNwEkiKZaP7S7vfHWZmab2rGpt4/tmhB
X-Received: by 2002:a17:90b:52d0:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3bbbbbce456mr20417145a91.64.1798678727012;
        Wed, 30 Dec 2026 16:58:47 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 9/11] ggml: upgrade 1.2.0 -> 1.3.0
Date: Thu, 31 Dec 2026 13:58:10 +1300
Message-ID: <20261231005812.2017834-9-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135182
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/ggml-org/ggml/releases/tag/v1.3.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/ggml/{ggml_1.2.0.bb => ggml_1.3.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/ggml/{ggml_1.2.0.bb => ggml_1.3.0.bb} (91%)

diff --git a/meta-oe/recipes-support/ggml/ggml_1.2.0.bb b/meta-oe/recipes-support/ggml/ggml_1.3.0.bb
similarity index 91%
rename from meta-oe/recipes-support/ggml/ggml_1.2.0.bb
rename to meta-oe/recipes-support/ggml/ggml_1.3.0.bb
index 731d563854..e7ce39998e 100644
--- a/meta-oe/recipes-support/ggml/ggml_1.2.0.bb
+++ b/meta-oe/recipes-support/ggml/ggml_1.3.0.bb
@@ -6,7 +6,7 @@ SECTION = "libs"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=223b26b3c1143120c87e2b13111d3e99"
 
-SRCREV = "4b326040f9303c302abf1ab9703261be2286b167"
+SRCREV = "1b7fc2e968acd728a254926a97e673ce375e0942"
 SRC_URI = "git://github.com/ggml-org/ggml.git;protocol=https;branch=master;tag=v${PV}"
 
 inherit cmake
