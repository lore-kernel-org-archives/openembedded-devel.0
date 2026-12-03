Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11804.1796296522517356898
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=b7dlDI/n;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0458cc9easo110956095ad.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296522; x=1796901322; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWq3hnIkucKBGYoEIttgmJluEVntvj+YFoZzNTj4ZVM=;
        b=b7dlDI/nonh4ULRlAZWjPNnOcOtzhf5HbWg10Z8mPjO5mISo9b0PxzqflN6TmRgUje
         5UB9Ml3So3ojfq8C/m0u6R/7vuTV2XEwY10df1N0/15nsYhRPI+iJ5c74oJjrOB+aqCi
         nGgRmXT9tO9lHuugLQuOF3yrtud90g6XAQH+wnWRzu7uOnT/JQMmE85EAi2aWSWT6LcI
         sUVv9qS4OvxMikaXM/xeWRLAWd6VwG+eaacZv69jBkbcKkEIqp1zzamdW+o/O/zN8GYc
         sbYMRhFmuMOMIR4hQUbBV+FYZ701kfW10sOAmlS7mQiv60ctU5H2l19IlOpTiE9dHwUg
         fiEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296522; x=1796901322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hWq3hnIkucKBGYoEIttgmJluEVntvj+YFoZzNTj4ZVM=;
        b=x6dp+pP6NpaMc6VaLxCL3gbT4XpNJyNWrJfLfXSvayLtMxOliTbGHnPN9GlTcXLBB/
         GRr3gzFYWqrCSoL9XXa4Iujjx/pXP2a5TkI9LyARlJPIxmmxXoB+n5Jsbc5Azp8/3LvE
         1eRyS+aVWoc43qsvdT61ZkWMZiogKwnHRG8oqvKUQ6l7/92B4N5wY1Uasa6vf1sooLcq
         rETMMKOZGxPDeqP6n7++Y3EsSidCImyfQV3QrF7puIcSbWmrvFLfseYWtcuY0/LHH7ip
         6TwNYB1FtqHRuOgWJOXpIEXQbdMdOVxMycYbcnm8SJgsSwgjCyaEBUM/ywTZMyfVfyou
         32yg==
X-Gm-Message-State: APuU4Z+o7FOo1W8+oq9s6KHngBlQYgWzp3sBRBtTlqqzV5A98aPm1mJv
	NJmJmKrXphW9+w+SU+t1DdXulu+OMFp4Qljr7QeQb0nTHHD+1XjF0YG+T5TUj7hd
X-Gm-Gg: AZFdTZeMno/7XpB9+1VS5khl0rjZQCX5MY8mznyzcaZveMC/qJp6+VjyCxJ1VfywOV5
	8HWJMRFmmd4FC559X1SnQmyV+cGsNg5GQ6N/Cz2Vh9ToQO2PmxbDiUSw4/gza+lXFupxGgjRHZK
	T4KLnQ7B6EEwI0y6bmn35Z0yDrJhDswqIVc79i14gMdWB1uYf8D2h/VXNt0MCHCjlKB0VWproXa
	q8PO4oCwpb8LzFWaTmz2pyH3Wu1qgqv0tHwNdPY5iUzxAbsPw40PtUn2vsswx1Jg3QLp39mAcK/
	DqoFmmyU6DoGWyRXG+FJYth7aw1JPL3LNXk1arLn+y1/pSC69Lphz1Qkdhr9RNVAEpzu5p7Dyqm
	zcrJiXpz3va4Sfc7WcCA0Z9wE+vNUeD56C6WXYXRWOFfMlNFN27mpULQDCRB4yNp1Cb2w0L4Pgl
	NHOqCiuXYS+TxtPQRDoqhKkXDtjZTRD9Jwqtzbmd327Tvk56Yzs6uOjqJPGTacOdKvTqqrUv/vC
	n4TWiTzZV5sOmMOdBZlcr0cGl+PRUksQEs9/Xsop6tvHPZNEfu9/mdm0ZduNwUokHQL74Iah7sT
	OmkVEBf64CJM8oR0sonGW5EVEKPAh1cSiIwv6JPWgEriXlCfXgpyw74MtoZwTitdINNVoY1QgjG
	vJoa8/nwFNVcrGSRSf2C0qQ==
X-Received: by 2002:a17:90b:390b:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b41c97ac6bmr43300878a91.63.1796296521640;
        Thu, 03 Dec 2026 03:15:21 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:21 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-oe][blacksail][PATCH 21/95] boot-time-analysis-tools: upgrade 0.7.1 -> 0.7.2
Date: Fri,  4 Dec 2026 00:12:52 +1300
Message-ID: <20261203111406.4182597-21-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133911
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c7e6e4ddeef1412abd3538594e7ec457ea155f28)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...nalysis-tools_0.7.1.bb => boot-time-analysis-tools_0.7.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/{boot-time-analysis-tools_0.7.1.bb => boot-time-analysis-tools_0.7.2.bb} (93%)

diff --git a/meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.1.bb b/meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.2.bb
similarity index 93%
rename from meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.1.bb
rename to meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.2.bb
index 2a65e7e463..31530eb609 100644
--- a/meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.1.bb
+++ b/meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/boot-time-analysis-tools_0.7.2.bb
@@ -5,7 +5,7 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=1c2e0cc0dec0b709fe547806b55737b0"
 
 SRC_URI = "git://gitlab.com/CentOS/automotive/src/boot-time-analysis-tools.git;protocol=https;branch=main;tag=${PV}"
-SRCREV = "2409ce37e7389d8079bdb8740cb6a44b505fb8d4"
+SRCREV = "f55dc0c2fa826e80fed6fd32254697a91cabe61c"
 
 inherit setuptools3 features_check
 
