Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34429.1798721620549830148
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uY2ZJdcg;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso17743908eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721620; x=1799326420; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RmjXYJbnhDlq2BzK6qStQRW0ELKuqCrke6mGuWYvg4o=;
        b=uY2ZJdcgK2KweoHMPX2TX01/rXBLRtsET2N9KD0kTQCtQrNEL7StCeOXb3pSEpRWRF
         t+F7gk07gfeidnegWn+hDk5MpaXUV0y9RWhkdKCh/7iXO1PBS60vqXH5jU7ynrbErdQj
         GpyNcyNQxL+iB2BoxL90Rikkd8cIKW3XyAFvmiEtliUssxh5Tk7IoHAevF6FLgAqIK8C
         DteEPOtQlQk/qReaxheiPikv07+zYjkLksi7m6b3r2o/9MeMzsn5f6kwkUbkWnm24+vB
         nkIwDMc1N00x4mhZYiJa8NSe7F6lnJ3MN6jiJCgvq9jx9WUL/wUIjpuMwPO61hWxdckk
         H6hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721620; x=1799326420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RmjXYJbnhDlq2BzK6qStQRW0ELKuqCrke6mGuWYvg4o=;
        b=xzDSjaZeEj49nelV3OiplOF2gkAOJ/MwXFfs7xJVdvYrrTHJNnrPthey7pVPKED9Z/
         LsEBc4080VnCNMiIfkDQJFHskcujRG1KxH4SMyV7MNCU6DDCjP0fFbUP5Cz9s/zki5Cn
         2QmGabhpJX578TEAxq1nJKMpR/hBpo4zaRQOqSKQW7H+K6eoTmgQxjKdvl9J/ZvnHGjd
         OoTdKO4M54I2RoIxVMd4QsFbOvoRSh7Ivf1tmmccsvwyRSGh9TxXFFbig2/BFV1oWbKW
         TSYe6mSA99BoJAA3rllcrFTzocKnlVaI0VEirH+OIRMtAwoCW7Ni3Ep0hZeiDL9LBJin
         EBTg==
X-Gm-Message-State: AB4q+uGcDaDrOp9LsV7kBpYnFVsS34u9wVjrKzqpZIjhtL61/8OsXaRC
	kExpD1I20zoB/Ylbg9BjpnFtfqa2xibqO2FbRxF6IimZurCeOic5ib0opXTTDL6ZVBU=
X-Gm-Gg: AZFdTZddFmDJDAGBGlCW/zer9ZUUxMgwI5KXIIZRGnL4jWoKljKYAT+a1xEoksByvOR
	N5Hx4VCIqyIXmfxEJG8pMCYq5VvuIaKw9N/0TQ1L7Tddm253V+OlRxqicGVu6787H4JxzAJDFX8
	MLGFTtC96yjRkDUcX4yfCOcHLKmAS08FQwJ3u5rtmDFzMz+JJBRc9VyUUKyLXCkQ9GS3KjIF5Ua
	3l2ffELaky1aXm69qghOYF7YPS2YtU8B6in5JeOTqNiAiY4UOYK7fzy47TSicyJQBCvtpd6X7z9
	XPhJDDrass7rSb3N+dozpDR6VDr4PW23mkFFGq6r80m9h0Np8GO+n5eETlZ1aZENY9kp2A+33Kl
	NViakm3e5KnytvVJA3YC1Jvau/UvDWlHk+voIPCX41Lp1ZwoakS0a7gvg96AEcuCKnPrDFF5ESd
	pFX9t60vfuyqX0g7R584GfPK5nVHT3XGJ3sUwbBO7pcBGbZjk6sDJGe4igxUJDwAi1alb/9u3EB
	GH738MuooNhZkvzRs6dxJx02IzFV1MJ8tOg/iHCTQPIve7br7VXxYC84vlNCpvs50q28kQUs4Qa
	Hctad7GucGBPCLT42WjNE+XJr2SXQD186jBsOJ8S7vTVQvXx+sMOyXO6pEnZhW+/TSFJ06x4TBY
	NzRTWW4xHMvmjiU7HzPHT/eGq9MNX6qXbgbvqaeFvUdR0VVf7GZuQv0d4ntDl6jSDEg8Svj/HeQ
	tnly/vifD/orr83B3Am/B1DMWXcVlwyVUF5JhPYhfuc7S/okxDHbd+SXB4W7uwAkPhTIH3zGm9m
	AnXI4MAmFskeDaCb49ynProm57yhXxs4UQcfMd2VuUjn7ASz+9KL6PmDGwGvk6qiCNh9L2v75A8
	afHfpHANclBlqyPIKMc9PCWNOw==
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr44335021eec.0.1798721619913;
        Thu, 31 Dec 2026 04:53:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.38
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 02/13] python3-cbor2: Upgrade 6.3.0 -> 6.4.0
Date: Thu, 31 Dec 2026 04:53:25 -0800
Message-ID: <20261231125336.167904-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135223
Content-Type: text/plain; charset="utf-8"

Notable changes:

- New value_sharing decoder parameter, which rejects shared references
  when disabled, to prevent expansion attacks (GHSA-99m7-8jhv-5j97).
- Fixes quadratic decoding time for decimal fractions and bigfloats
  (GHSA-rhh2-gg8m-rp6j). Integers beyond Python's string conversion limit
  there raise CBORDecodeError.
- Fixes shared sets, and empty sets encoded as references to a tuple.
- Faster encoder and decoder. Python 3.10 is no longer supported.

The crates did not change.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-cbor2_6.3.0.bb => python3-cbor2_6.4.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cbor2_6.3.0.bb => python3-cbor2_6.4.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-cbor2_6.3.0.bb b/meta-python/recipes-devtools/python/python3-cbor2_6.4.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-cbor2_6.3.0.bb
rename to meta-python/recipes-devtools/python/python3-cbor2_6.4.0.bb
index 73c9e92f42..1ec124f986 100644
--- a/meta-python/recipes-devtools/python/python3-cbor2_6.3.0.bb
+++ b/meta-python/recipes-devtools/python/python3-cbor2_6.4.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=a79e64179819c7ce293372c059f1dbd8"
 DEPENDS += "python3-setuptools-scm-native"
 
-SRC_URI[sha256sum] = "fd4d6b3533e966eec3fb33ce0f17e925fc09b512500ab7770867ebec7d7d5dc1"
+SRC_URI[sha256sum] = "40201870aff8f1e75cff17d5ea28c3aad48bc2c593ccbb1efb2870d7951af919"
 
 inherit pypi python_setuptools3_rust cargo-update-recipe-crates ptest-python-pytest
 
