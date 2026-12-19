Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17405.1797695872485091914
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zI+hh0Xn;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so5550036eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695872; x=1798300672; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhzIqcAiueWntA9or7v8Y0gdE68gsgK7HFTQZ2YG2dg=;
        b=zI+hh0XnF6eIUlj/VYK3j75I2d+dJrrYRYSJlD+a9+w4KKogPKfsVXhiqp7eCcI8uN
         KdqOwJQRvGMgM5MlII3cayNRZxEYMRAGkwEEbeoELtvpzyncVb/t/dBhmBs0xZemgzXJ
         vaF0Bl0Ympgw/IIRxhoX7NdnLiL2dW2JSP9YcVlrBuguhkPUcLK/xIz8Cnk/0JrowAsg
         BTAEJo4c0UNRpQ76CsN+xiewZ5moxvgfr/4jmPsNrb0lqsOst35Csg4DqxnMeXvaUyRl
         HO7jzV/muR4e6vB4RrzX0HxVHxr4XneXsqv5CtiwVNmmn1QhFEGJL+kMzuAhMo+oxOS1
         /A6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695872; x=1798300672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhzIqcAiueWntA9or7v8Y0gdE68gsgK7HFTQZ2YG2dg=;
        b=jAWXqUycoPpb6PKpshoqFj6tXbis8eQWa7pUFsLjfpzXxtxXqMHsCtzmwKdFTBI342
         Wyu2uLShNdzc+3WGpFaBiKuAoDEp2xWgP5ZF9hYo7NVCg+xBV24bWkXn6JGXWOs9eNPY
         Ki8EqP/dnPzq/kRapImoNHIcUItS40b3gdGiJpUluP2LTiyI7LHqHcR2QZQ3exC3FRhN
         Gt5Hgp8iCEezgz0XWNYBZX01uIsJWGZ3GlMs5h+UGlVpNu9iZkd+ANqihNLeczz+SuQB
         U3lTX2Da1a8YWnrCG/eRkSIra2wqC4CrIjKtIvN778OaznM5MgXmQGGatjcG/PbEQ3VP
         likA==
X-Gm-Message-State: AB4q+uGl+Oc2WNUx/Q4/y9cIuWGqTQW+PtD88OY36fqlJQNllt02A5tf
	h/dB4q9CPzFoG6RnWYkmfLD29k6sOUvDhQP6zYDCA1MocyxPnyrhqIPnOYvRkB7ungE=
X-Gm-Gg: AZFdTZeucThVCQYNL1qetBXTLRac1RPyhsIXFoHPZtLK1N122egG/dDoSwRi1EI1A7D
	GnHNSPuVqF7RIO1ElKjoaH5IJ/FOmaG3Yq2/1skmGA3KaP653a0OhIT9D+MHNzMlSOErSgG1Kbi
	Q+01MCStPGm+KJKRH6IAeQhtPB664IThI+O/U/nubMyUCZwZYjwlJC9rCqjGi0JTnaOcWRkf+Cr
	7nSoo/6Bwsmymu0EqQtGyO6cKohKgqpOn1zGio3eajBERLHic2YutlJS69mJ4SPJ2a8W+pOHD1M
	1yj1j66MbagQ89Im2t3V2RfiMr5b1viZSn503SECfdaJjqmKZwbhTGuzgV3/Bz9fPwxfJnMlozG
	q/zAaJqQQr55TSEuFkWpOGGSDV3yjv2CQaGzptrzlBajbLxaKyJJymI5tchLF6KFh8OqeijRKd4
	0crSNly8MPfmCmGza5k35wmnDpt8/v7UoRWztHDxQlaWUFe/PCmkroKD5YZQT2d4JUYe+Tm9bac
	fdf4nOvoHNXEMaS23B8YGhFNqSXgAiT7z3/AIhnyYVINHtD3oev2LxI1efCCIExDolnWNmCChqo
	xrdP3v03lHlrAcZU4R50V9p27+ojYS3UjeVdHuRpqtWBvvP8wYrBkuLWhQGWZegXjs2E2iE1j5j
	NDvNcik4ZW3S4bqjS+XMlyr1DhaKwy3FvbLGtdJlIEcwPH8/4MDmYfpEFcAqmH/AFPvi2bk2XML
	KzwpiRGHE1skfuWqk0L0fiFBxrYbNVF0LxjscOxG80vkt+d1KgTRncmjagGmqNx5vfZsnf97G9A
	N7Nr/d72XJq1g7eZw1YyrDUFJrQ3wzfMHLraixU8R9RrVvyESG/rybDO2jfiqEbEjOgMvJUeFge
	YvcrdLVEz8YodskFNqTX1RNdMw==
X-Received: by 2002:a05:7301:19ad:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a9a082ea2mr2652242eec.19.1797695871892;
        Sat, 19 Dec 2026 07:57:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/7] iperf3: Upgrade 3.22.1 -> 3.22.2
Date: Sat, 19 Dec 2026 07:57:42 -0800
Message-ID: <20261219155746.422953-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:57:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134707
Content-Type: text/plain; charset="utf-8"

Security release: fixes an integer overflow / out-of-bounds write in the
iperf3 server (CVE-2026-148288).

Add UPSTREAM_CHECK_GITTAGREGEX so only release tags (no iperf-3.0a1,
beta or branch-like tags) are considered.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb}             | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb} (91%)

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
similarity index 91%
rename from meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
rename to meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
index 84a1bbcc09..e19f4d356c 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.2.bb
@@ -17,7 +17,9 @@ SRC_URI = "git://github.com/esnet/iperf.git;branch=3.22.x;protocol=https;tag=${P
            file://0001-configure.ac-check-for-CPP-prog.patch \
           "
 
-SRCREV = "acc0ed500fb2c421999948a72bb6a9e05af528d8"
+SRCREV = "ab79e91524349878e0aae209be436606a4676aa4"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 RDEPENDS:${PN} = "libgcc"
 
