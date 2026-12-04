Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3756.1796409180293757711
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:33:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NYuD2D/N;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1aefd1bf74aso809457c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409180; x=1797013980; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQM1HzUNwcolaKK4rQXnxHfuGr+4TVQbRrbE2SpIOw8=;
        b=NYuD2D/N9t2BjxlQTJCmv6TPpZtpxJaqeZY6nuHRjw+j9TwDKN/KzPTBrHbFP63wBy
         I+ETvjCpUsnquWZjDjRtjJY0Hqp4EGDnCdIvfMKuE7GwjYzPiG1OF6iJb3r1UkhLOXKY
         +RIED0C4HoQ25Mf381JVlR4g6JGAZGhcEIw1QySShJ0F//qRSLDjU+VJGbXzB4Tz7DKe
         AgLQexfGCK+ZU2xcNQi8x5V2rdt0mEy6tHzNBpw92kQHiF81Ynjb5/96Yo38F+DXDL8u
         FiLCBBz7akGxjbh8VuU0o8MPp8nRKvIwN9fOOBUC7gKfrHZB/0iW8dy/fhcaHo1dRwRw
         JoLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409180; x=1797013980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQM1HzUNwcolaKK4rQXnxHfuGr+4TVQbRrbE2SpIOw8=;
        b=DxmUhOdkMwwfzK2V/ntRH5MTOO8Q94gk5lZienVkg5jPoHjviv/NLzeN6RI4rKddXM
         EEnqKgnzim+oBEMdIMh5/hW0UiQw/SZdOuzoQUytrEMAnbIsTNPAhFPF7x1pHPjvqlPh
         MYMF46sIp6gFSXkjmJ6gZOkgBx+a8Y6UmXqmFrFgfp6qNjxDUgOsHIS2/X4QKidj6Yli
         /F2yvDZ3fwxJ90PivwSSD5KK0H8p0YRuHIsr/B/MktnpnSANlMPnKWlDS44qKfzrrE3U
         BQ4WmkF/HeDY0VhhKoK0wcjqn3KE/nyy78ddXwGBnRO9wSGha3u8naVKSANsqtKyyc1D
         TOfg==
X-Gm-Message-State: APuU4Z+9eEZaw1uQ/Vid1O/tbChBOMcpTsitma/g1a0Z9JwnqMsREeyr
	dd45Wb+op2TnswZ7dD2HVhBn/DFeiSUrBFxJyujq6LqeG0a2wrqfAUDOfSLJqSy8
X-Gm-Gg: AZFdTZdsqDmUPt7H6+g2/quGycZwmbNYiC8EfHLk0xn0tD3AqsVSP1Q8FhRH58bbWjp
	jGgIXGubBtkAgV61ge80y0fiX5nN5YLXlV0jRi4M4hZnaF5kwj3d9WUo9MiU6EneRJL21LOKlGg
	eNTBEOcSo9HeoCGxLagVTliak+pGn/NCiKjWkolwE75jWUTwumnNA6iZoBL7xDqBS7pl96LP7Ah
	oloDqghankYVk74kskkyse7fkjoYTblukSpJAKdXO7fq1MAA5n/r2Ia5rfHW3YYVIHW5AbuUY2A
	EePlgt3Fn+f3X/O9gyd9jjrVLKLUzTSPj+gFH67Iadn+ya0SBau9Mg8M/T2oPXlD5YtD4rwTbXx
	vq+LWUffmj566F088ZPGuYg9BhSevFnwmRzvqoLHTKciq/NvhiswcbA5xLgMF1l/8uUd1leoWbW
	V/qMMwB58RbGGI9dG8zdPeCOCCwiN+mxqeAWZ/LfpnhEFFsFq2iy/ArGF825zk4FNQX/YWutbel
	kNL+sjtr0F6fWAOA8uU08Zf43qFusRHizaQsZzrNdFPbngNfumes11/YJz5IFnZS4NhAL2J0yST
	HBOhlD6LP9O+xJfzeF8MYR/ObJ+RdYI7B5pFVUEBDWI0OHdAZbMzYgb/soHx5YYNaBzvKHa48eW
	mUUlxhpmjkzjVK1hocSk18itSZj7nqy2cAEMd99qSAfJFHyAm1f1AbX+jiEQs0FLmSB9Y6TUiVp
	g4mUnAa6QvC9tmVMJaRB5QDebcN4e8cMmlYBHTfPG3CmIMsSnZmJgTjXGXWiUM4cAWvCdplc8cu
	zwIYXRrXgx28K67ueI/RJrFbdVEvj/IrlP0rEt6tSO1M00Zy+VV7HGmFa0RukTc7Epb7wbVXuP2
	imyXlWneycmTOmaCcK9sp4L07w==
X-Received: by 2002:a05:701b:2089:10b0:181:6b8:31f1 with SMTP id a92af1059eb24-1b5ced83aadmr5066813c88.10.1796409179685;
        Fri, 04 Dec 2026 10:32:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 14/18] python3-pika: Upgrade 1.5.0 -> 1.5.1
Date: Fri,  4 Dec 2026 10:32:42 -0800
Message-ID: <20261204183246.546189-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134080
Content-Type: text/plain; charset="utf-8"

Publishers now block in basic_publish() when 256 KiB of publishes have
not reached the transport. Inbound frames larger than frame_max close
the connection and received headers may nest at most 32 levels. Fixes
a signal handler deadlock on the poller wakeup mutex.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pika_1.5.0.bb => python3-pika_1.5.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pika_1.5.0.bb => python3-pika_1.5.1.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-pika_1.5.0.bb b/meta-python/recipes-devtools/python/python3-pika_1.5.1.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-pika_1.5.0.bb
rename to meta-python/recipes-devtools/python/python3-pika_1.5.1.bb
index 940fa1de7a..2a7be04150 100644
--- a/meta-python/recipes-devtools/python/python3-pika_1.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pika_1.5.1.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=678ec81495ba50edf81e84e4f1aa69f3"
 
 # The PyPI package omits some files for testing like tests/__init__.py
 # so use the GitHub source instead.
-SRCREV = "b26d4a5541a002dd6c1a9643b8db452977843dd7"
+SRCREV = "ade5ce8928ebd4972835530a1a432947fbc5015f"
 SRC_URI = "\
     git://github.com/pika/pika;branch=main;protocol=https;tag=${PV} \
     file://run-ptest \
