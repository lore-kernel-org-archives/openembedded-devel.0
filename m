Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9274.1796284321427892907
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PrDNS3E5;
 spf=pass (domain: gmail.com, ip: 209.85.214.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04bea9a93so123657585ad.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284321; x=1796889121; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRwFAGRY4tcl9D+aj9D4OvbIkpiHlcZue2qcZ0FNvsc=;
        b=PrDNS3E5vrsVolcRgOGniK8q3okN2H9AZWl28iRs59WjdH/pW1qtn8XoV4FSWAgKpY
         9Bkr+qC9IptH4CSoxOwqPHhNNZUVR6pW8JZPrYVU3PRxtqjlF7NcUC5y2g6nkkKF03kI
         HOem15aFJ2ydAmpdpbAFOZk/e/aV4x7vGrZQ4hoUdgh51iEb8drnJBH5tTgdFOQAbsAp
         COLuFImgc0PmTmtvwHWZh+XzM9D74a7NiS1X7Ulqc6VzTuMIuM2HIoKn/bRLbLWa4Qfh
         SpmYurvekOMejyqtsixf3G+WoZz6Di/5VjsM2vBgdFDVnoEL95d0EVnhFIgq0U9Shxe1
         ogGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284321; x=1796889121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRwFAGRY4tcl9D+aj9D4OvbIkpiHlcZue2qcZ0FNvsc=;
        b=vPAqrjlQH/5KNE4cqNzCb4+MA9aH8H1rnkafKpHnLt+Fm1qW8iTpgZJc0faOKMuYZh
         Quh4NGBadU1C8Hud77fOP0fPA23XWfUcNrt0LYz4L78v4O/aOREyyxGYLKv3dgS2Tdpc
         WIX2aMoAn1Pas0Vzl2bRdjR3tDkAliKzKraJUC++vqzDEixCT38vYb/bOIiPgssoWOK7
         NC4BdfPOdS4Nx0/VCCgJOXwbn+H+gjsHmCt+e50+0VnXJ/oVHqirBsO19J+mRgOlN8Gd
         IPK5uxV1qx1sBAZ9QpfG7RqpAb5fby7u2WDFEV8kBhpS1hCG80dfaSNkiIr/SL5yL+6k
         EInQ==
X-Gm-Message-State: APuU4Z8K2By6PVPtUnknmmB7y93kqBgU/1rF2Yow7XwOd8QgY6kDZgT4
	rxKVhMJ+BsTDEwunqa9QrepxcR+IyBQwQR/7B1qviVU0HugYOR4NI71s3Av5e8Nh
X-Gm-Gg: AZFdTZc4wVbDyGXPhz3tOWuXEG353cCdphOBGzQ/kQqQJ4zOmJLkIflkDZ/jr9OI/eC
	3Y8Of5NuO88bgSqmMlEEbgm2khap589J1n9sPc5/S6o/GBjFdgpzdukfoStj83ZRMBA7uMcJEar
	MIFXVhSQ2dmC+dUQ6SKQBPbg5dhmO2mj2ynLyT7vNGjhG5hGxXXyurQjm89K2dL0fFKL0q/Jopi
	+vMN7rnTodwyV9lJGV5ADD/Pgvjxary3VKaejiNjbxn2ehzEpT4+gsC98soSq9AEN6KPM2v+lUG
	QpqWBFpOultmt59J+9k7McUeCIKayIgW1NlLaOM7BJzIqSc7pZALQJDB/RyvJt+wSI02CqxPcyJ
	TEfrWp9jNLRrQdyS6kd5O7CZDi7XNPkd14iPbX12GnOjvDpJXb1Q2gTuJGjTIoXtlsgY4yOu2ab
	lWAvxfphlDASd6Hms+J7f9BcoY9hJb3cTSFm/DmQh8p183WmaJGpGlnw3ByD7RQG57+8DUfGz5e
	LEX7Mn8rx2wy+VZOYxH742s791vqZueevpC6UCmU2oCuoFPpF1zh4b9DOkybV5gCSlVdr/pCGdi
	w9rUzc8H+Gc4IwNcFdKCZk8DoUEWqRfuUBreO1suRrZlPoaIM1ulBrYfX3rhtWDW1zi/hMX6Fjt
	zz/ojRoAghzu1eU12fNlEeTqyJCHPshglY/1+KuQsKDUTwsDygoQFPCAIaoPBkhRbR+/+l7xuGp
	mavV2FOJ0/Ufx1Cd+Y3yOuBM55fkpGJyKEf7gVABBBWhAQeosFc29/e6m9/TJZLJvhiQxZvPMqu
	rhSyxyrCIcxh0sCbpQnDbS6KAPZicNjDapW6nGoQwHS0ONBqNPmRG3jz/Xkj+UZ5Eca0D2rzE3q
	prOz
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b41c8fe3d1mr46145522a91.19.1796284320706;
        Wed, 02 Dec 2026 23:52:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 8/9] python3-qface: Add missing python3-coloredlogs dependency
Date: Wed,  2 Dec 2026 23:51:49 -0800
Message-ID: <20261203075150.3403376-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133862
Content-Type: text/plain; charset="utf-8"

The recipe already builds qface 2.0.14: the file name, SRC_URI
checksum, PKG-INFO and qface/__about__.py all agree. The 2.0.11 that
devtool reports comes from meta-qt6, which carries its own
python3-qface_2.0.11.bb (backported in 2024 for qtinterfaceframework)
at a higher layer priority than meta-python, so it wins whenever
meta-qt6 is in the layer stack.

One difference to that copy is a real bug here: coloredlogs is in
install_requires and imported by qface.contrib.logging, but was missing
from DEPS. Add it so this recipe can replace the meta-qt6 copy.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-qface_2.0.14.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-qface_2.0.14.bb b/meta-python/recipes-devtools/python/python3-qface_2.0.14.bb
index a8a4083b23..02e2fc5aba 100644
--- a/meta-python/recipes-devtools/python/python3-qface_2.0.14.bb
+++ b/meta-python/recipes-devtools/python/python3-qface_2.0.14.bb
@@ -10,6 +10,7 @@ inherit pypi setuptools3
 DEPS = "\
     python3-jinja2 \
     python3-click \
+    python3-coloredlogs \
     python3-pyyaml \
     python3-pytest \
     python3-path \
