Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17784.1797503795444874812
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vkAOVR9u;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso873886eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503795; x=1798108595; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWj7Ix7IRiK5uDlLc9sJrKGyyJ+0FWZq78+3q/dHiu0=;
        b=vkAOVR9uiywKrZ2Qn2r7kmhcHnbQq1yD4Yiav6NrVHpjGjuJvGbD5jmX3ThyB4d9eL
         SkU13JrBjAFk/vbv/k6BdmHbkVjVlz5TN0T5IySFR61k2yVeyg92IAbB7vBxtSehyG+F
         T5MfEJwU0EoHRtrOj30ObWGlPi3wytn00j3eGGx1e+MhGedaKXQg81VSL0CbC7o32l0/
         4p+mjHZt3+4x1TBjXXhijJWeEcFdz777xr/YBv8X8iXF1S1yn+W0mKOdjQFzocLgvjAm
         23OZsxUlTc5ZSwE609tYO11qsRJjOzhoYwVH6b5YTEpG+32gMdojKFeFFylrWHwBwG/a
         hpvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503795; x=1798108595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWj7Ix7IRiK5uDlLc9sJrKGyyJ+0FWZq78+3q/dHiu0=;
        b=ClzWnvv9V96iZqj+a4FaNbSJjWmy0qLp6pq95bY58jT32AcZfcYFGVigMuDf71mEep
         DXLpmuHWrZZrSVChP4Az3onmr/siHIvMBoiQ0vTx+YUBfItqPEdlhdM55EEKoDhQw/zA
         jtV4sboal1fzGyXcpGzpezM0/TOD9VJBJU14p/LK2dmoJKrFIdVOWQgTFgmdT0XoxmL1
         hv+cu8b+RT3WbqwgA/vj/mZvjutvYouprr0OZz+eGUOCMBckFyMwfcPxFfblWQyHEtJ+
         sTYlSqgYdoqhjNEBew5yYIvUBvVO/p/uB7+xg/6xlTzs53D82jsO1DBdUBXDfdJBGJ7s
         6sRw==
X-Gm-Message-State: AB4q+uHqhDFjnQAEG2/84G7bR2x1ZQs3Go5cSg59DWjnS87HyXpqGdiz
	sbFACPO/E95r0SIUcFG2/aKJP+2b8XU+PyteFhV/73Z5FZ9chsoSmASoUQQ9s+yF2iQ=
X-Gm-Gg: AZFdTZfXmBCU661QWoxjcluxfJSwBVmVUhTUPrAfJQXu/t8iSYyNR0mGNxpU4MbuBnv
	wXGJsuzmZc2ZKL8NqeeRh2Ogof7GVpvOjSaK+INDWAuvvZnIW4pk2Yjh+qtzVcLsACbYMeIrb2h
	sRv/vFu8AOvz/MQVbm4/IJAuhxJ/PdEoDoUTrKsW8n4/ObVa4IO6wZtOEWJR+zOuBZtl2zzBumY
	Nenjx/s2kQOnJjSr0eh4tM/IGuCDlJlW2Qr4QOTyRjhVC3mV+HeXLXc+vUYpXXt6HJ3JScYEllD
	fjA32qurHPUT8CdKpjBVn/oFlgRiimapIJnMHYWDexQRz4IzkueaAj9KRw4ogYll/tLiXXvh2R8
	1NqSRP7zrEAeAyKdXvkllAonLIG3Ok6G1E7Nwyu9jghPDPRNbomS3vH7YIfAWC4lZTQZVTcZv9M
	wkmGuAsJpEcPVm/OA2HQfwhBFQGCZp3JGFVGLhTPhn8UJ8GGAFKg+hhUAMRAIbyt2PXwWO+Ibh8
	OcIIdHZHry+CZew8eXiT3kHpl7e2+UWkDoSO3WeTymmTX3rTujB/P+dh5fdZ9EFibj9/Zhv3hQx
	Kh2757QoDRhyDFyKBssB8bNJWHiPI6oYu5EV+Njl/Bjh89Mo8Eb2s2T2c3Fj6eBG057Qbyx/O37
	RAOKwSfSgMD8rXZr3D7hpUkWuZmHecp+C4FNnXNCPPnK83yLt1CN6tXuzSlpY01RmCcZN19fp4V
	eXq+feGn/6I8MQiBcFy8UFP4RIrT4aEqEKV2HhEtvFwfRKh5zTW3WywlxbTaNW/usFrMW93R8Um
	v9iCuLcofyZ/+3H3gMzG0mRtg7uvDiVFKy2a41+YY8vNnua5Nt+CgyAFHD48keW6UdYfWVe+R0I
	D2OXie0Z8ULvt2qRcMRwogwpPg==
X-Received: by 2002:a05:7300:8c14:b0:387:4726:abb3 with SMTP id 5a478bee46e88-38a72650391mr1677411eec.29.1797503794670;
        Thu, 17 Dec 2026 02:36:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 20/30] python3-tqdm: Upgrade 4.70.1 -> 4.70.2
Date: Thu, 17 Dec 2026 02:36:00 -0800
Message-ID: <20261217103610.603544-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134586
Content-Type: text/plain; charset="utf-8"

envwrap fixes (positional overrides, TQDM_DISABLE=None) and
contrib.logging skips non-console handlers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tqdm_4.70.1.bb => python3-tqdm_4.70.2.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tqdm_4.70.1.bb => python3-tqdm_4.70.2.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-tqdm_4.70.1.bb b/meta-python/recipes-devtools/python/python3-tqdm_4.70.2.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-tqdm_4.70.1.bb
rename to meta-python/recipes-devtools/python/python3-tqdm_4.70.2.bb
index 1f1cb72850..9f7440ec80 100644
--- a/meta-python/recipes-devtools/python/python3-tqdm_4.70.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tqdm_4.70.2.bb
@@ -5,7 +5,7 @@ SECTION = "devel/python"
 LICENSE = "MIT AND MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENCE;md5=9a9bed097dea538bf341c8623c8f8852"
 
-SRC_URI[sha256sum] = "cefd0eca11b2a37a3aee776544d4f4ae913f02688135b5556b8788dfa474afc4"
+SRC_URI[sha256sum] = "ade66c02b42aad5b97ae4ac56d6a3811e1bba404be081ae325e95d510f39079c"
 
 CVE_PRODUCT = "tqdm"
 
