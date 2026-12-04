Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2057.1796344054470106282
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iXdfh/oU;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f07a960666so4147215ad.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344054; x=1796948854; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ZsXC5NCGqe1TD3Hozxic3fqk9PnQiTBy2tyGP+mgVo=;
        b=iXdfh/oUM5X3nQdd5jMArSxowefxobNFexAINLorYUSiabadODQeTg0ABJuv+fONAa
         B7i2cXEIOAGKC3SMaNx4WjKaJzlr1H0+6pjkZcYIR41XtBirA99GLMbZelSxeNOwIlD6
         IpsmOmwPU3P3R9pJvJ4B2Oi75oQPYcD66Mnqaz1WxVb0sxvnxzznBvBxHQI1PeTbWIs9
         0qR9jHq3c3DT3SQrUEJHbKTAGQ4J1Wn56P+JRVyYWZ+qJD4Udl2APLM00wa4eaTftSS4
         rAcM04k7vocexGZmBF7mrvWC1cF8cctMXEz34iwy0ceI2nvnoyrMufu4iauA6zxsMdyG
         iB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344054; x=1796948854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ZsXC5NCGqe1TD3Hozxic3fqk9PnQiTBy2tyGP+mgVo=;
        b=dtiS5sHKmkS3xmmEE0gNIqLSCaMG0QksAenoZ/Gk/axGBbdvxbc6Lhrrj0WO2RXBv7
         4sXmMvxVzFSwDZxbrr0JplZGy3Wo+FNkmdT/PLOSI+rTnnyDecfRC/RxgOELC/RdfXmo
         QiEL7qPRTW8m3B3UO7eZYNQcE33JyEDtO5wkFPXD2OyW00K/yU2+3ERNSltupOcRJ1qQ
         X6AS5n9bdljjJqZeQIIiktNfptwdadQt+KZ+kPUM5v2aD2Dt1Mppa0Rs0gjHLIYnypW0
         O7Y0qi0Nm8hTkOa7/uklBcD2s24DkkMgrBYcDUpHuYO/BPs3Wsy9LCZP/Z4rt06zLqS/
         DmMw==
X-Gm-Message-State: APuU4Z92Luftj3Efa0P+prlIzCq3uFJ+b9tkvBbTOq6vbQGSOheEAdMU
	1pJYFWqHn2BWhlJqaZRXKErtm1ksV51HuPx45WsxWCs7sh4KL9vKAaXhiOuDJN4O
X-Gm-Gg: AZFdTZdZ+5os5N8N4R3Y/nUGRXRgC/gSuV3XTFhERzB9GdBWv7/p9iEbTUqRfhsQOf1
	I8eWOn2ZN9v9ixKwUHdGoKS3lHlj2NihCJd6EEn9h5nSETKncI/6rDplaeEMfpgoSMiyWRTZx06
	j12FsORPxiiWDaT00aQdDKr87J2XOjIC6+vLkhmiEJ/4+mzk5hlsYkQ9v29Gy+JEQK+wekGFgi9
	zlkGtLB41RQVoeRlQA1NWt7PvIvxn4nA88Qu7JG/1Seyjlsr5AmEcX/p0sQiHjdxLpgpxRoeCAV
	pUnXFPPfFx35kezVmHr97nCZv8UdKX8U4ZeoqlWC36teIcq535J3saBawZnJdbDlVctbvngCYrn
	6PtweTd4GAIdizqGJdcb1qX10+LyKypbAmrRt9BDjnPewNb81mE+ynFfC2FgN4KjVm3M0hTNo5I
	7wPt/NRANBOkiBNEnsBAuzNKFRcObPQoL+QdgO1oiOsZO30j2rv+D2S+9zUd3PKoOwlGnZ3UEKg
	jmVxZL7SGRV9S81zcgev+ox75ssLXEiuNHpL3bhc513xXUSLtXF/iFhKaRNYajkYlZLnBIGNLfn
	aYQUDSK9fAtG8oFs+qUT8yG3G0PfMtcqWOwT9aQNSPnU8qR/NKdz+IMCZU1xYvZ2oio+UuwGfue
	9ZGGcBsxtQEAfmn/oMhAHmHZTNcMmmz4EmEO+Kd2SVX8=
X-Received: by 2002:a17:90b:5844:b0:3ab:2737:3395 with SMTP id 98e67ed59e1d1-3b5e0694b67mr181729a91.42.1796344053741;
        Thu, 03 Dec 2026 16:27:33 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:33 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 2/7] python3-paramiko: upgrade 5.0.0 -> 5.0.1
Date: Fri,  4 Dec 2026 13:27:18 +1300
Message-ID: <20261204002723.1372667-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133991
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/paramiko/paramiko/compare/5.0.0...5.0.1

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-paramiko_5.0.0.bb => python3-paramiko_5.0.1.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-paramiko_5.0.0.bb => python3-paramiko_5.0.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-paramiko_5.0.0.bb b/meta-python/recipes-devtools/python/python3-paramiko_5.0.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-paramiko_5.0.0.bb
rename to meta-python/recipes-devtools/python/python3-paramiko_5.0.1.bb
index 7936d8e9a6..f81e1f7b41 100644
--- a/meta-python/recipes-devtools/python/python3-paramiko_5.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-paramiko_5.0.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/paramiko/paramiko/"
 LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fd0120fc2e9f841c73ac707a30389af5"
 
-SRC_URI[sha256sum] = "36763b5b95c2a0dcfdf1abc48e48156ee425b21efe2f0e787c2dd5a95c0e5e79"
+SRC_URI[sha256sum] = "5c2d9e6293a221f8bb39a65de198a8ce3350390cbd4578a559c1bc016c1d7f2d"
 
 
 inherit pypi python_setuptools_build_meta
