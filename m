Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4808.1798097497378576092
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T12wCwee;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so2481856eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097497; x=1798702297; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C3q5uM6FpCkVGTtdlKXkUZqSa1PqQn6QlYpfms8sg/I=;
        b=T12wCwee58pX878OqI7/EW8wN06ZEKYkU9/43KJL1AxzZlBPk27izPtMiuNs6qbAR1
         5AOv6PManRiG5OvA5lNHzPoaV0s7s9qcYczEIBH/2Uh3YDX5nmi8wDlxtpKVQNpMXPzR
         tXQLsUI1k2P3XF9GYzFjARg//MCzIKtcPdE50F96bsixgAZ4vAyprsZEKKRcjHbycUHT
         cWyZ+UdQ0eOwAQ++CQOpNvlPbyCUo6Nn7edPCFoRu4hpm16a7XxuPpnpYxNERc5T34zR
         wPtGi08RDJ0Bef7RqyGgj4oBuQ9BgnydsH4rBM2cEsukflM20Pz8n0knMD6lAOhebum7
         yPeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097497; x=1798702297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C3q5uM6FpCkVGTtdlKXkUZqSa1PqQn6QlYpfms8sg/I=;
        b=mgzlFL2BDyuH7iJ2kjftAs1o9BEqbMcmz9J2XRcA78MZFDNF4IUccwbx9Wb11cZFg6
         xCJR634gMDerMz9LXrRyrbBmerXUF+TaZNdjMbZ+TrAgDYsbdMFxOIV5uSUcf+GGce2N
         EIBQunQ8d07zEsYHZdYDbSFLiKsCT5m3Id0WbnaOWeE4AHCSEy1kdLvCej70JkxZhbGy
         0FOeV1DggV7EPV5J4nAK/DsxK+H3ZoA+QdYfBSufyC12TrFXzQINi34/w47guVzRvXIo
         BNgyxoD+U9F21snqTJ/cnW4z6qZdT/SasJA+CdvnQZ5VAWy7fnth4xeqeZLZpB+9Kphk
         ppKg==
X-Gm-Message-State: AB4q+uGqRrlxLnGERssT0l1kWvfcCtF+noRkQxp9xo49caz6j4crm/Bv
	fNGRGdVGEvZRnc/RbwplYycRlbxkfLlKY2zRAKc6OSZIP15dzDEV1Wr/lKe+UKOOSintKbU8
X-Gm-Gg: AZFdTZeXMV7NWQi4X1pm29CPELXU9C8vobvd4dbebHnGsPxzlAiBCWZojWFqVs2umMg
	G/CV7VfzOtOPTkYd1ESWtiD/LZo2wC4xY6pAo+3bYwqbTQX82nrB/zMCrEPZBGDBvMJkmEifFdm
	ek55ZjeV+u2aXvElBGc/c2MVDFACZA82jklcXNdN75jBvh0PO2yhmZrdeU4r/Gw7PzAfki3mVju
	vU8uK7Z3QrAMvXqDe26imBrKRpg5Cj39IZpFY61I5CqxNCNrCCSVOv7+X+M631xUEoH1LD1mvQM
	6OMiGoqIyuhF95dUUkv8ssrJxYLjmXRNpdWnCalNt2x0SL7nQjgkwlPkngAKvYqHhRgketRmAGX
	n4LZ9C1exoNZcIe2JrQrfuQxVhn+ZppEStcCntWxjR4pP+veVAIEE5dR9vPCGHpBe2iIAg4cIY+
	t5H6YwZaVfkjCieDvbdYZFbAhbRUONGtFvtx1KdxmwfR6tJxK2l0c17750rV02XLxEWdUxRvEfY
	tC5BCe/g3hZyFTebnJ+5EST7K+ztmNH6LSn97eniwKcQi1c0si5waPNb6KxsrVMdkdwZoS40kh4
	1Ln41oRrIK5P1yTRUJq4BJEcL+uYamk5cr0I/juwR5BM38JV5wsSCScuPOwUP1X8tzq3j1DRqPu
	73pzfPkiKuMVpAV8F0YskDbzrpergTK5IYL/5ZWFuSlEGN39w9f7FJ9I0tcMI/cHWdc8mfNZWKl
	Q5Cvc8OggwhYu+oeMAwvb1weIvyw+j9sYN3LePwJ1NcO2sTUGBzDJCQjaSX0x/E1S69RJ93sVov
	w5x5tzgduVNbA9e97QhN3sTFh2nwCGP+sM6INtnZHxCvCBINNltcBic6QJviZwrpPy4eJN9rFaw
	bULVZWJwhIT1752lT/M9Bg1lWw==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr10755831eec.25.1798097496691;
        Wed, 23 Dec 2026 23:31:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.35
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 06/10] python3-pikepdf: Upgrade 10.18.5 -> 10.18.6
Date: Wed, 23 Dec 2026 23:31:18 -0800
Message-ID: <20261224073122.706846-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135003
Content-Type: text/plain; charset="utf-8"

Security fixes in pikepdf.sanitize: scripts in /Rendition actions,
actions of page navigation nodes and content of hidden template pages
were not removed. Harmless actions chained behind a removed one are now
kept.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.18.5.bb => python3-pikepdf_10.18.6.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.5.bb => python3-pikepdf_10.18.6.bb} (96%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb
similarity index 96%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb
index 21fe094465..0fb43dd826 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.5.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "748c9371412034c9b1c3f4306014c7e2b95582b724d2f8ff05a0e2c848d05681"
+SRC_URI[sha256sum] = "e7a26433b81d78918864da525d5fada8d53f3dc564cdfa0f39b3acafa42fd821"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
