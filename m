Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25859.1798440327916313678
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GfQxjnE5;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5307006eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440327; x=1799045127; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=waglqbU2QGsRwNaWc6Nq+d/nfvaec2JSHxhodd+AGmk=;
        b=GfQxjnE5Yh2ejKbrhdGrS8ndsdYeMGoCCSxdZQ5DmoGDxXWd7m/VXSRge+GfYVmh+C
         llGl/L6wnDZsc4EjmC1I4bwq0lvPDd4E2JFduuT8A6prMjaGlAZpnENfRYPDZya20lXQ
         W9Lb8aMT8hg8JB4QMHHLhi8Xe7Q7QvgvfT2cIq69gyu/gWDFXmxwD/6NIvAO16fkrOZd
         j8O0yiep4ItSw8/4FGnjx+t6HDiYpbIUn3B2LRDpdcsnPTuAAjFinA+o/kjOieYdd3Jz
         D6eKC9Q9iVO6l8KdZOBc9YkU60Sp+jr3RUZ+U1uafWSLgjwHQ0C3O5VdwqIye4aD65Ho
         A0fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440327; x=1799045127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=waglqbU2QGsRwNaWc6Nq+d/nfvaec2JSHxhodd+AGmk=;
        b=erKQZPtc6c3HHYTEloLP3Og1xGhm32jhz7xB5FqG8MELNONthyBWKF74eghCmJ797c
         EveuKqKNMnZWvjAaI9iG3/GANKReMQqO8J+HxQAw2bbZR5+BwFvendLzCKJA8DiEsJQd
         vOFtztfl9ac5ek6zXo/Dzw9B2qbE9ZvOugOommzIC9qjmIBHhZYKPfQMFOF6UeJ9pf56
         fnUnqlHGFTHXOsUYkVwwECZ4clKa/XvXIGYIgnNeTc7gY90WlS5KAzlaQHvT1TAWPtH4
         Hfehm0OFvVPLzLFtgyE51GnDkHcSamjtHfiTZBYK+PDGD8anbIGMI8sd/DgiqDwr1uMa
         LXdw==
X-Gm-Message-State: AB4q+uFUQWnRePSeFUQMTY53nYCB2m1jTBglYLpuMCQHSmRidZ4mFGDO
	dwQDyFq4zGwYsgh8aTwjIVm6nLHbzLTkEt3KASnvpXehQiRHJTBaXlQXSngkQDWNqWo=
X-Gm-Gg: AZFdTZfVquBkbnfqbm4va5RjOepPrVL1hhy6kZK9YSjEx3aHhCN7LUNuc7QQrtBGBrI
	OwjfN6tdKnMWzBXsdgWu/1Su4D4NCkewgUi0Q7cpI5PhqWRtmZSKWK28c9OGbbpSu4XNKEK5i04
	q1iFr+qW7Rh+CyAXvYFK9IQqsUoIUwNf27nwVI0s9jFQKBO70sxbNoKG/wWBArTbTo10opwnxaR
	MUvNDRGPxGxxZrCD0fSphmmQ/3nARVngH4KLuVO/gKSCv6FKnRtNUdWYbDdohxdfDTwnFOBfHpu
	yfkKECHD77ik2M1FRPe1HC/BM5RwDADhl2OdF/mSgA9HSxLe4i5kdm6rIwp6sa1Im+KCJFGbqKz
	BG50MBJnlYanxtt64OK0Frc2BI6x7+R5wEdeItGxH4FTf7mBMxGlvU9FSzsb4vE8cYXGzQUpiE8
	kHDjsmaR30hS+43ReVAHOiCw3ToKL6edK1/zWw1umgbY+AsNmLRLxbzzbBGPTbfsnKKgFo7xgxC
	yFk3jOq5OE7B+svzP1YyxmFNbBIgBEPg4LjMDCGLI8bydUP/f0B/VjQCwfunqHVvfRr0FiuIURi
	OL+LYHLak/WX3zRNpwIk9FsfB4FDAsp63n70S9+ZTWztUDDU1DjVBvRUzbU1cZuR7vzk6c2ZJg3
	AHtqLRwz0vnr1EhQ2U3glJcqZKiEGnhwXJy9SnM92u9p7UDGtr31gzaZgKMxjKDnek21lz+rCFI
	eemLSRxZIft7YBr16uaueKyktiFwSWAOai5BrWcjM6amDa5C0Rxra7x0AnMI+5StDKiESpE1vpA
	KZB+STcedidMB5wVof1+oGzYKNETkxPSOcLJ1qLpAKdolqlL6YrF+ejXS4MxvXqWJIyqcdo415n
	ZY6qESDTOzpyRGmzEPQ9HAj31g==
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr29623611eec.17.1798440327305;
        Sun, 27 Dec 2026 22:45:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm57961661eec.16.2026.12.27.22.45.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/5] meta-python-image-ptest: Give the pillow ptest 4G of memory
Date: Sun, 27 Dec 2026 22:45:20 -0800
Message-ID: <20261228064522.1121585-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
References: <20261228064522.1121585-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135125
Content-Type: text/plain; charset="utf-8"

With WebP support enabled, the pillow ptest is killed by the OOM killer with 2G.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-core/images/meta-python-image-ptest.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-core/images/meta-python-image-ptest.bb b/meta-python/recipes-core/images/meta-python-image-ptest.bb
index 37d06bdc42..150415f41b 100644
--- a/meta-python/recipes-core/images/meta-python-image-ptest.bb
+++ b/meta-python/recipes-core/images/meta-python-image-ptest.bb
@@ -31,7 +31,7 @@ QB_MEM = "-m 1024"
 QB_MEM:virtclass-mcextend-python3-scrypt = "-m 2048"
 # Needs atleast 5G to avoid OOMs
 QB_MEM:virtclass-mcextend-python3-fastjsonschema = "-m 5120"
-QB_MEM:virtclass-mcextend-python3-pillow = "-m 2048"
+QB_MEM:virtclass-mcextend-python3-pillow = "-m 4096"
 QB_MEM:virtclass-mcextend-python3-django = "-m 3072"
 QB_MEM:virtclass-mcextend-python3-pint = "-m 2048"
 QB_MEM:virtclass-mcextend-python3-pydantic-core = "-m 2048"
