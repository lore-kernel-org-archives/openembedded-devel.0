Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10338.1797657110161483484
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ipu2XGVO;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a4e434818so1208201eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657110; x=1798261910; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyF1I6TDUObrroVSUVdhOJ/9cavD75+mB/YVR3uAMls=;
        b=Ipu2XGVOAhD5DG6SNhJ6UsM17W2WizrGzjr5QslfDX9u0MKzvjaCqlIGUx6QooD0DL
         W2qziiBtY/ivKCmbTn+QRofyuLd5zVyOqn7/SlN7Ald6oN43gd0/pr0v4jstLe3rN/ut
         thAtd8cDTcgnsx+5X1Y5wvZoeAuqeBmTzAw2PZoSAWbB7Vg8gxqP08Dm14pjzzMkQvsr
         FaOQQlxhuCjHIp1TaVF5cNzSxc6/e6DxqXyucAN+d7A03ZaHC5kGmTfUw/XolbD8L+O6
         /hroxKBwQIXL1kmG/w19AAZWKA+WZWwPkJkscH8Q5YKpPw7EkSEPMG4ypfy6a+tLVhzo
         wtsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657110; x=1798261910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TyF1I6TDUObrroVSUVdhOJ/9cavD75+mB/YVR3uAMls=;
        b=eOZ95mQvYKe8GDby8RBP9UMmEdOCweyREkZEzR5d521Btw95a8fXX+k50RXUSD/ViS
         8oiYJTC0kAAoLvXEziofIcvsIAZPbvmXCk7uN45LkzKKtgqS3Wt+2K4ceoTl2zaiVN2A
         WSWrX+86Hn+s92OzQTDOM4utUFuPr/SVAswUUkYUWIl7lOlZlH+96lhtfKATgYClDPct
         0JgB2vkCUPsCT0FjwHcLINN0obEW5u32xB2LzVNmFh26ccbH+mjH2xa2+hfl8aw6J3ub
         amQE0rMKcqqZaRex/WCFUDVrHmzRcKIRttBsxuB1T5IaeUqv0FLK/fR1WLXsQMjOH3yp
         OK4Q==
X-Gm-Message-State: AB4q+uFVxw35nV7e1CXIOp3o07+UnKf4S304uWMNRlGHEE46pvp81JXu
	87ZQDDAuKCfPaSYfmTw4Q3NzpaTcBGDLlMnkINDPOxybSw7Y+TTAWhYDtE2ESygf/t4=
X-Gm-Gg: AZFdTZcz8k9TgDBvDNG+EQQSlbSosYHCbk3JArh+lN+QypUIDXz3zgYrrwdnxChi74g
	P+VQRS0P41RafVGDYWAwnxxkQve5pmFVp/iMA/4v9cDUt4tyrYR2zHlLJSrJWt7w1EGLDLaqcvZ
	Iib1eALGlv1tVulCU6WnGUkjZ5ZnVXCiOKlvqhoQykV2r5QCYTadl68Tge1ccsxMTdDpswfTUTZ
	fvOH+L7kQmcLSh0LV2VJlgfOxo1CkO1p72VCBV22x0Onocs2PdfV0Ogke9xq6ozRiSJyth12GkI
	/FMNpmQ7yh+LD7QethI0uLEei15A/Kr7dDzaqzY39CKQNXXvmUp/O7dRGu2W1ZQlicuenscQHiA
	m1tAOHcUT/Ct5hRPEaES3AWdi88maU+PA0L7pNR54zix8+Y4XgctPEKHMxLhcCraGJqSdkzcFoW
	8oc2eAJKzuXREx74UkaRlkZ3xuQjw8jAtJ+Z3d6mhTMAMLvGH59UfWvonG+j+rDmnenJEtQiB3G
	r/3dHER4htm1FV7lDrZUZHr2RkG3SuZzDha9OVCnXtTn4//n1XscXDmP97f+x6DGb8IOI+Rnvrf
	gH9P/NtplJI4a/5SNNPf2rL1/vRaBwEpd+NW56MUCkQ0jBl9muEH3etOxqBQQLcqLZ7f0iiaNuz
	K6F7jKGqYH8MOdKGY+h3C395ROC/sFpxcb93xZAIGqpxJg+wbWssfiLcw5zrgbxyG04t9AN0V+n
	EUTFXnrhKvsSXWA4Sf9q0FyGvBvvIq7+CEOHgUinupLYAk5IaVs6oK5FYcbzKRSBu8JQskKMBxZ
	Wasks7AGEwFEfiDdxCTuTdVrCNcN+GXyzl4JDER/rUHjFLRh18wjD4yEgy++hhkaw+VMf4E76wZ
	q833a7LRV3qbqVoclrsAWAcj5TI=
X-Received: by 2002:a05:7300:a284:b0:387:632e:ab64 with SMTP id 5a478bee46e88-38a9a300b77mr1235833eec.13.1797657109487;
        Fri, 18 Dec 2026 21:11:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/32] python3-linux-procfs: Upgrade 0.7.4 -> 0.7.5
Date: Fri, 18 Dec 2026 21:11:15 -0800
Message-ID: <20261219051144.75146-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134670
Content-Type: text/plain; charset="utf-8"

Packaging cleanups: Python 3.9 baseline, setup.py for older
distributions, SPDX license string in procfs/__init__.py, README.md,
make test target. No functional changes.

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n3-linux-procfs_0.7.4.bb => python3-linux-procfs_0.7.5.bb} | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-linux-procfs_0.7.4.bb => python3-linux-procfs_0.7.5.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb b/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.5.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb
rename to meta-python/recipes-devtools/python/python3-linux-procfs_0.7.5.bb
index 33ee224ddc..56f1147969 100644
--- a/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.4.bb
+++ b/meta-python/recipes-devtools/python/python3-linux-procfs_0.7.5.bb
@@ -5,6 +5,8 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6a6855782848d572347212f667a2d637"
 
 SRC_URI = "git://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "702d6360ce082d8328e0cfd84f6415b0c94ca6dd"
+SRCREV = "26e24d3d9188929bf3d4ac92f75f822f161f6574"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit python_setuptools_build_meta
