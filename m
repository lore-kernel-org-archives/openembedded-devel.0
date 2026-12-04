Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3864.1796409137814030478
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iPqLlFA9;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so343436eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409137; x=1797013937; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukOsLJE1ejopp43iBZQ+DIXSq8433qDy0lbrf85gMPk=;
        b=iPqLlFA9TMYDgWzianz2LAbCFk0QgvI9sYI65Imxs50pOmgQSNWGICY1DI3M2FwT/A
         XT8a16pP1nAPdU/jnVkwwYlX3r09jREERqrjs4AMRKkWk6lReEPQ6hNX3q+QK0YvaiD1
         n9PxnMhwbMqRX3/2WLwKXY7VO4iXXc1fdEmAaJKr8QTO4SFKwDkpSxSMW/bZlgFHlcFs
         IMNGpGTQ9/I2+lbqJfkNRwetBNXwz5KW/4PhDmDn4DhUinYO4Thh4SnEzEv7O4tIHqj5
         1L3l3y9o2bKkwqMh6KTxifEKlnsS6RME3fUk4bIkrVqWJ0XGsThoY/6CddutXlFuBc1P
         j8rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409137; x=1797013937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukOsLJE1ejopp43iBZQ+DIXSq8433qDy0lbrf85gMPk=;
        b=a4cQ6G6bRXwo815JqHEfnHaSQ1qIS8YBtg7p45xxNxGxoop1QIh2wq9F9H90CU1Fjr
         L3wc7ysiqEzbPR7W5aXsb6XyMAbutezkZgaN5piFTyrk65sIzZ8IOaKKQAD9n+qeBTIW
         NbddQgoVmhweiO+kY6huwWko60oIaHtVtEXvbJfqdxzyAtd20NMGeyH92bcjHuHzBwSv
         dKnrX8UNB0LiXeiKxYzXkB92iP8YodLprzrkGsiVNLHQj2d1PraLDK436ahTAvoXuNCV
         pgOA9Nli1IJFfHksuz8uFLN76xbw0vPvc3lucE8xWCPKm6OGRLIWh0ci6XTk72EV9nNh
         PcPw==
X-Gm-Message-State: AB4q+uFodWDrVE5suOnmM59AhjkNOYRF86dowVI3jSasq1do7GKBxMPB
	dUWzNFHyGAysqULK9xcvNbn0LAcHWTzH3JIbdq0rdDmSPNplLYTwSy+YZYzht/xa
X-Gm-Gg: AZFdTZciSIuBj1MpCS05haZBWLcCbBO1SFc5MXR6aiOWzJ8xwfdfgW5jCGtexey+0d7
	ErzyBmzs5/H+Ai2EXfVLFW9HdMoBFGooEYSCNizIX/rrNO7K30/bcQg+rnuDQXOS8PuEIbdY/kE
	8tW0ZOypQEcmwhcMrc68WikyyY/ntyW4+i3/ucBCULOyV86jTbWfDgpcnrIwWjCda4U4RAu2qxo
	reAAwy2cOUbJ9timuqRIrP26dv7DgRbMEYH6CYnArytaelVIsenRHzoUzJzCgqWUV6utke1fujR
	2iDP9T8Nfg+92eHvl5xO3R/JM1kF/wCIKzE1AbombqqG8TE7ZlP1NQm/Em939ab5iMJa6MWbX30
	zktccJsZvbsv0krD4kDE5osKxUzdl10ewinXoVO38RdtL7ItME8lNmIdgbhKzHaE4e6qST3q5Aa
	YH4sMJY6Fs7gqAoy+MbGugnW1CjCV63EQC01QiOMvI9oAxFmJdpvw6rchAAaf9lsAJCwIlR7f1R
	vDaxKdYycwT/8bvqGDqR8f+I8XlhoZp0Ttbk7/To6fSEObN2GuPlFyMKtXWNUqpDMYrBtdJMhKp
	zUFl7Iczk5dNxIiaxsgKyaCWxUYyET8kGSy65X8+r4pfU4jwbAy4K1SoetjDfSY++GeaMDMTJVQ
	1z2OcaoC2s551a62GbXKWuHZe2CgMiyPz+h30d4B6ieIWMVWjlZr1yswvXdAq2hTe49GINyzRpp
	MhHsIpysYmG6u9juY9ZQm0fUKhZByuVPFvR2KKwdFcYAW33itbRfLICXlW19s4CXrFAyTnaIxpu
	nCdoanMG6XtabCReQfzOXRQktuN9UuJJh+V1/Pet0pcNW5ZqnUMoyJqSyCo1HWDc0yR7LTMF0JL
	NXFy
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr2491037eec.15.1796409136967;
        Fri, 04 Dec 2026 10:32:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 03/13] exiftool: Upgrade 13.64 -> 13.65
Date: Fri,  4 Dec 2026 10:32:01 -0800
Message-ID: <20261204183211.546018-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134041
Content-Type: text/plain; charset="utf-8"

Geotagging from 70Mai track logs, new MISB ST0601.19 tags, more Sony
maker notes and Vivo live photo data, and -o can skip writing
unchanged output. Fixes MISB BER-OID tags above 127, Xiaomi HEIC
reading and XMP rationals with a leading "+".

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.64.bb => exiftool_13.65.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.64.bb => exiftool_13.65.bb} (94%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.64.bb b/meta-oe/recipes-devtools/perl/exiftool_13.65.bb
similarity index 94%
rename from meta-oe/recipes-devtools/perl/exiftool_13.64.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.65.bb
index c2096075c9..0dc0e01e8b 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.64.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.65.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "3d7a0538324e9b04aa8930201b007009491321d2"
+SRCREV = "7326db194efdfa620d16994b3e33e536850490dc"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 
 RDEPENDS:${PN} = " \
