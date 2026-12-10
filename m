Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13704.1796875482714848496
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jNXkBFcj;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso2259787eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875482; x=1797480282; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kc37fAo0t6rnIwfcY8b+X6cUr8YqEEthvekGeL3bOrg=;
        b=jNXkBFcj70W2NToH56YLR7xP1blmf3jGzZKqyncvvEnUteBC76u/W9voEUzySt+3NI
         ezlDAY6F434fpQpdtqPeRmolCFIrZuYwSoqz9H22+Tp57BvnzEuKy1FlvKfTbLX3TfTm
         +sfsjWKdATwiJ+zDK4NY2oJFgZ97HOM59M5EYEv8kRVg/qVbMd0iTlIFC/VnuJJIOgXj
         177Q4f5NV9ATWwragpLBVTjg2nvuEAkUQqDGmH03/ybTJEt268Lb2QEQlOwG4XHbK4OC
         unRQVmrnzR1ESQcuHZqG3IZmaHKpj1fFaqrmZmvx6eok4OONd81ROQXe+Ybc66Ozaao6
         ORlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875482; x=1797480282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kc37fAo0t6rnIwfcY8b+X6cUr8YqEEthvekGeL3bOrg=;
        b=jeHfFwvk8ae/0Engp//8+cTeRAr893CF6u5LzUl1xDKrKXUl/H37ktstLJbfo6MFMa
         +7c3JuzS43bdQ0m6uFsDcisj81RklkC5OnFpLfvMNPet6SmTSkYhimBFHWIueSF6ExCT
         j2agc65r6WghD7sixMdSxFIl3LkQ3Mq2ChIHFI2Yv/xl3DpcBvVoxQ1ewc5sehws/vhR
         04PfO/iRIyv7gGDKK190pr9nGD5+oU8O9wHunHwMg23U12ZT/WJuNSDf6JOSIk0HmlFi
         oir3NU+JzmmSCJooUKBUsyHOu/rOAwUvXDPRSbtV+mNlCaJpS15DdF0r2sntGAqiepgk
         7l1Q==
X-Gm-Message-State: AB4q+uF9wxOYtRmGbD4SljXApLB/t+WtFx4BrwZ/IcX0SWmO3Q19WrNY
	WBbxaE0XxhypV1e1GHwFAAoZ0wWGKZb8uOqWKwbbI6SmYC5so6dO5QkmlsTEHYVaa8Qjdg==
X-Gm-Gg: AZFdTZeun5RPXXTbSewQFrOMnTuh+lkIlpzmJ/fvCv/Cf3Yg15vcRTNSPqM7zux6sG5
	tPBJKALzmUaVSq01EAQ50IN7sOCbsswqAMrw27m70YWXOGnmFzz5AwWz3ErPAFDa+WtAUqkeOBT
	pSlxW5aMae5qMIys08fBS70IsRhqF+YctKZTN5PR22qfLiaO5s1xSpOa+2W/MZ/z/SoYw6UUY7I
	kc7v4ic9vmyPRrswVB/8o8qAX4zx2sCpbeESbCZVI0xDMroomjRKaSTUdzL23FMk82xb42GSQP8
	7Lg2lamQkQL6X6kaTz6F4/BcnKIz0rPi7+hhjWVHKmBPBWJBFUO3KpS7+6Udl8ZLR1eInRQWn/P
	OOtEVFK5bZiJ2qN70xregjKOEYkeWsNaUeAz6LMpW7T/YqpX7Yw9qOS8bQ10DioxM5qk6THkS5a
	7nA/Tdoc3QxfQKqWzlYIsNrM52LnAR3NQNGFxrtP7Z1ksuAarFo8DDoebLfSrMoqaTmXe96artz
	RONAzkz8yMty56JqaqXFbv2HdBhNQbTiHgvT1IKUFFgRMPHFyRkHnwhoIQBMbeHec31/FQBwOj0
	DZ9Kcu9802LyqKyfZuRRIrYoyD5cOP+NaBx1NBga/2aLgrTJNffeJNOkApAL8vH03RxJEqu8zh1
	pOmzLlgW0uQP2a7MG66lSgiL34OGTAbEQNtfUd4xA3elftqfZODfSiPS1NcRSOsV7C2zScADUUN
	mQfEbOAN2EiYyGaQzp8lFGVZ1LHEiazDbg/QiAqssovbCKMYCOhLHayjbBUYtIebQycMCh8oO3x
	nZj3GdsYkAz+bGZHe/Fvpm0R/HDtSehnyOnpF5rWZVnH9sDkVPqoxUdNXAZlApHD9cNuIXbZU4p
	eOn9
X-Received: by 2002:a05:7300:a191:b0:389:cc12:c59b with SMTP id 5a478bee46e88-389cc12c9ecmr2148865eec.24.1796875482092;
        Wed, 09 Dec 2026 20:04:42 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/9] mcelog: Upgrade 213 -> 214
Date: Wed,  9 Dec 2026 20:04:30 -0800
Message-ID: <20261210040434.1701628-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134276
Content-Type: text/plain; charset="utf-8"

- support for Zhaoxin CPUs (KH-40000 and KH-50000 models)
- fix the imh/channel decode for Diamond Rapids
- fix the /proc/cpuinfo flags line check
- fix format string mismatches, stop using strerror() text as part of a
  syslog format string
- client: stop when connecting to the server fails

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/mcelog/{mcelog_213.bb => mcelog_214.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/mcelog/{mcelog_213.bb => mcelog_214.bb} (96%)

diff --git a/meta-oe/recipes-support/mcelog/mcelog_213.bb b/meta-oe/recipes-support/mcelog/mcelog_214.bb
similarity index 96%
rename from meta-oe/recipes-support/mcelog/mcelog_213.bb
rename to meta-oe/recipes-support/mcelog/mcelog_214.bb
index 0e6a5c1418..c7fac22f18 100644
--- a/meta-oe/recipes-support/mcelog/mcelog_213.bb
+++ b/meta-oe/recipes-support/mcelog/mcelog_214.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://git.kernel.org/pub/scm/utils/cpu/mce/mcelog.git;protocol=http;;
            file://run-ptest \
            "
 
-SRCREV = "90d5875e92b63a17110a8a14c891a98e7dd4df0e"
+SRCREV = "aed4376757993cfd2e9dd182fe794e34eec004f9"
 
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
