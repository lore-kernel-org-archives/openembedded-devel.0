Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8347.1796278987198187605
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 22:23:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=klwGX4Hq;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so6254894b3a.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 22:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796278987; x=1796883787; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5XRywkUoDf1oCCZ+IOBf4Ui6AljvXTgMoaaKy1nLB0=;
        b=klwGX4HqZNlv3m4OOKW15GV4E9YtNMcrKe/G0x/Y2Fox4x8RuHDvjhJ08fx3TpgTXP
         mFP66fV39JlyPAy77PS6smhnw5O0fT6+pdyPijht/WG8V5mFGKqauIsAtzJo9tTR01pb
         T972Rn2j7RDYa2ld2hEO/BD9g2keMr3AfcO0FKVseTC2V+Nky4IxCKI3ZBpFQK+JeGiD
         Trg2ujEOT+5EHMCspmASvNcqfOTTfuO9qDeiwkMjfdMdu6zx5NRyYu+JDSPQzIYYg/Oi
         jaI7cIN6n0iza1WTfMGG3SN3liRlFGm/RkRGlskFMZrvTZdF4rrlgI62Mt4mMZCgNOyW
         qXpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278987; x=1796883787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5XRywkUoDf1oCCZ+IOBf4Ui6AljvXTgMoaaKy1nLB0=;
        b=DyK/p6LWrUezJZvD1iyB+b5xz+HVqYyMJ3S03YuR4niU2m1TC0+acvp37k8UOpIbzJ
         wdQRKIJYRLyAoqD/nfqOJAV+xuumzrBXJWxzLX5lxn7jn8gOuhWBkmJ0KZhlom8tK39o
         lPt/N25TYMG4skLGOsLv1uKeRBIHZlQ74j+YquK0ENRgsBnb6XfQy1+xdfOnpO+EyfC0
         fuqoBmENP86awyExJN+VtuZnej0GWzShrMRe9WkBfrtcxgXd83OSN8g+4hWFTgk9tgRJ
         pEjLASvN+Omr/FpaySNZ0HL2UjkETj6dsEsvbJDhp0WtVxowa83XveOyUmz5F2iIIbL7
         G1xQ==
X-Gm-Message-State: APuU4Z+X1rpdu3WmABMWGd2a418qcZnr9k5eDZtZPnLe3+/4Pnmrsu1D
	YDdPpnEcnbKV3scM2x8tVqBN+3C8DGzdBSNzLSE+zoPkyOZgnn6cgiFT
X-Gm-Gg: AZFdTZcSq8fQSRYMhy6knwjZRNJJbbLS1GMCk0nRujYI3kh4Yo0c2DY3s8jSIo5doaY
	qaBXFhf1Xd2Q3xmzOQzB8CBv3k3g979idEIyGlvY3sDEER7TzDGPnR3ZJiLXSH0HSfhoggRHs17
	TQgKnEdB5brpTvXhIe1k6+fey2WLN28dfA0M3GwLJkfo4XARhypLeDAfzSrPKsicPGgj6VGMd2E
	XP0i3EpdMGJ8FL2wLaGiJ/UW+JV3/oPYvnDWxsKoKVjRsDx4zmVfSnl8eOicOzTGZhWb2LDxbP4
	1kcIAKFWM+njXTy2m6X49QbtbZlSr5MDIvYroS2ljT9CPJyPKgPjTS2B9gQAzbQTW/eYNzF9bas
	+DhmI3U4iln5DAA8U9t6KMJ0JEg/mBGmqViGOGpwqManQTCTtvAqsbiG380wH5v9Hb0l9fFCT6I
	7058XlAHIKTviOyHoOA3UXj45pZfS4dIokOzTWXpMEH3BTiMoWAXeEY1gXJKjqs857K6tc7AHiq
	cMbHF5HKShAIig6YQQasTPAh0FEi9j9/WGiCZsRaqyyPcFCtOB6GOX8FuJbq6X6oFKwf/WAuaa9
	rMOqaKHF/E/D507gJFTcBmrT+fdYNnDiFqEJjfhs+oSaF6SNqT8JaMTITAuUxSXIJFbqTM0tM9S
	vfwNMNT6n1cTcQrYL9ekS+K07k8Svhi6L2VORg8+9n3WHGCkc+iFEDVg44/R0a7K4pBpPY7Zuo5
	g9bURr0R+aebIgoUktuwxsejSnyUhmLPITFqdkwfR+wlXRC2HW6oy0RPLsMCKQot7bLBu+/qDNF
	SDQFrpnyhVyWkn5byXU2tXRr3Hf8p2atRcnhvMXAjoUI1aXnJGqbrYRbfQMMIuEF99RsVj7fH/D
	KWWKkckAzS1r5I19bN1eTiRk4A==
X-Received: by 2002:a05:6a00:2290:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8c87c38b850mr39664082b3a.32.1796278986109;
        Wed, 02 Dec 2026 22:23:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c219sm23212119b3a.18.2026.12.02.22.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:23:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: rahujosh@qti.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [PATCH] php: Fix xxhash always_inline build failure under DEBUG_BUILD
Date: Wed,  2 Dec 2026 22:23:04 -0800
Message-ID: <20261203062304.3337225-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202084753.3198169-1-rahujosh@qti.qualcomm.com>
References: <20261202084753.3198169-1-rahujosh@qti.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 06:23:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133852
Content-Type: text/plain; charset="utf-8"

Hi Rahul,

Thanks for the patch. A prior patch fixing this issue has already been
accepted:

https://patchwork.yoctoproject.org/project/oe/patch/20261201073018.4053558-1-anuj.mittal@oss.qualcomm.com/

It is in meta-openembedded master as commit 8214a11d32 ("php: fix build
of the bundled xxHash with -Og").

Thanks,
-Khem
