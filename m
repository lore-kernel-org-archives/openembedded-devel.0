Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32576.1797073476504224746
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E+STw6x4;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3866a784546so2323400eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073476; x=1797678276; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7FQ+KTRe8FYSK1E+NCNt5NjXOLcffoY3OZetEY4iXE=;
        b=E+STw6x4EP6IuErjBQJXOUUBscjGFcmjrKIRtrlDlIcCCxiH2wUlzoGNbn4Q8tXz33
         MIZU1GqgHmmTFI793E4CYlEBaXwhCmFMcB9p+rZbOfkIe5YtvwuNe/Jo89KJ4ZRlptWE
         2rngV/HjLgwIiEAVJdihSUMwktUsKkgS5ih2QU+YW57I+1vm7in+0B0EoBHeQGhbrpIC
         UETL08KuNTw+aOwm1rlLrGZaeFC+klAioAMLTXXv7ntCKM59W2KcDiGowIKYN2w+sQI2
         vDBWbTSqeMycbLYEVYtmCOTGMclyBOY3pDi6qX8FHT96CCbUGelEJdXFuW69EwS5VytV
         gy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073476; x=1797678276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7FQ+KTRe8FYSK1E+NCNt5NjXOLcffoY3OZetEY4iXE=;
        b=u1VKhW1K4lh40KpXOuIu62R4PYCHJs/TVnc2QciV16by8joom8SiwNRvI0IokX+XO2
         oHDW6Z+0meUk/MwKiPfrS8mV7/7EKpWVYo0BrEMSEj7zSr1bE7ulR9dRIMkIu7PbKyPp
         dahb2x5hT64ksvauJit+5Qf+Mf4fjNr3Ko9gLbyUS8ZpyAIcW+Co1S54byYOY2eaFmiR
         PnKj6+GS+/mV1FSznyMyDPfbF+RkMOiYXniL55leE+bwJW5SHSD+b2X7zGhbMFX7vnEh
         aR02TSw8TBr3j1cQwprqasEVBgSruaizVngaVi093l2xHnSYkB/IlfmqiGS0lYDoY80P
         h8lg==
X-Gm-Message-State: AB4q+uHF43WJ66TIrfm59h0SwcWR09kp9LxCyxNtgqnYSv9oVhgwf2D1
	aJuBnSqi5EI8x7GMwG29uR3sz5hmLUK9+5jKcqcPAiegKXQvhNiVC4TSlUAqS91OrYg=
X-Gm-Gg: AZFdTZdsEaJl5dWqivTUh6OdfZNWVdK0FiduiboNnl1Q/bpRA1l+mBPSrYc3fp1Gdom
	PzKAO85gAlmSZKzMO2g6jYVDw9oflgdnu9tT4shwJ4Hmr7YeEsWYmwOBDAO7xU3CKJY467iZ2Cy
	at8PPWds9E29Sllf46SQO6u8nP02QcKIwsuQeVghBrbRES3M8Jtvr+Y+1JoZJu3b3VnXh80P3Pq
	TXGeldh6DlkYCEtRcK+lDAT0irvvvMpy3/wPfk1qOT3Nb7TFSDujFJdnlGuJ4EwrS7oFMBKrurt
	yRCK991Sv84suxH+iMDHPlq8XGmI1xocMayq5huO9HVvqNeZkE+mGfC4Ffmyo3yxJh3/21Q2uIn
	Q5LEH6HkPsPeeRDp46pETNKxD1VCvF4PPME55tLl2b2GN11/PSl6AFhF4KZV2bTGywqHo474k4Y
	OMf6PNlJPNb5LEpuKO27tumHEip0Ncytyvi+GGZsD/087cWHiMWCuKSaxNfp/5ZHFd7EYtYqOv/
	iCVisGnnuiLWVPrlEaasHcGTL3HFM8rnjyuvvHkTXwJC+mLjGgqn0XP6P0lTWeZ3+9nmVIUzLkW
	fo+JlhXjeG2IkJbPR+IQoYC3QSXO3KctbsfM2mmAB+ZEB1ft3OzQGgQ1uDToHtz8d6mxrwKgI7F
	Iuih+t2tcrsJsjd28ZMcD0jQbVn382z+wL/xDGmV5yLGgHD3jHvI9/1bOz/GtF06LLgVmm1362w
	OCQfGfnWo7w540dn1xmQM6r0dP5+jPAuNltbW6i1x2OXZUmi4Nq/6vZiTHGe1l6ZlW0ZiO7KZYg
	pnOjRNiB57BlbvtQWqzJtyRrHBokudfgO1WwtlswQlJSGiwv9PcAVt0WNiy1he1f/odmCOdqYvW
	uALrMQcynNNeonLJyiguR58oVASOvfRQwD8szkXDxTmvoUk=
X-Received: by 2002:a05:7300:7c02:b0:383:600a:4577 with SMTP id 5a478bee46e88-389f6386300mr1649523eec.23.1797073475633;
        Sat, 12 Dec 2026 03:04:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 03/16] python3-fastapi: Upgrade 0.166.0 -> 0.167.0
Date: Sat, 12 Dec 2026 03:04:18 -0800
Message-ID: <20261212110431.3650968-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134368
Content-Type: text/plain; charset="utf-8"

- support Annotated dependencies in dependencies= lists
- requires typing-extensions >= 4.13.0

The new events/github tutorial test imports httpx2, so add python3-httpx2
to the ptest RDEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.166.0.bb => python3-fastapi_0.167.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.166.0.bb => python3-fastapi_0.167.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb
index f029bab27f..87f312e21d 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.166.0.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.167.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "187beb3fa5a749e0644fe90fd4b4cd9f0569e67dc04901b04da9a941a19c2db7"
+SRC_URI[sha256sum] = "824ab1a0aaed21e2bfea98c9e4b77e673d5d75a26e7e2d61c599319b822cd432"
 
 SRC_URI += "file://run-ptest"
 
@@ -33,6 +33,7 @@ RDEPENDS:${PN}-ptest += "\
                         git \
                         python3-coverage \
                         python3-httpx \
+                        python3-httpx2 \
                         python3-opentelemetry-sdk \
                         python3-orjson \
                         python3-dirty-equals \
