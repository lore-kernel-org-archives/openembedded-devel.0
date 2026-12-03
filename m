Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9281.1796284330129689760
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GzhHyVcV;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso9112857a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284329; x=1796889129; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNHHoeI1yRv44xyrkoDG8vIwXXlw7Fwnk1f5RW/J8e0=;
        b=GzhHyVcVkLdWH+qU6r2p74bYhiPxS68Ih+kQG5NvsjRyuneYw4FSgWdNO8Lxp5JqZP
         hc77og63WwFSTlBNnfyka6SZZSQNtbLpOfl5aWmJgOIbOX4zWxMhtGKL8wB9o85suH8w
         j7mMNh6bvsq8serkxxjSqj5hTDcYLTMV+LOvmBH+TeDEaKBW9b87tU1yHrZSzAd4UACM
         Hx5bEN0MYehGrfvAJHU7GemS4E+TpNu0rs3Uw1ZJa64fHez3Luv8/52oacYXQKIeEO5+
         mF4QOMZFabfdAJBO1ITxwleCpqiJNfY1Yj/3GhBLgfB3zZm9Kd+2LO2GyZIGDKJ87fCi
         /WRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284329; x=1796889129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNHHoeI1yRv44xyrkoDG8vIwXXlw7Fwnk1f5RW/J8e0=;
        b=meYkPX6Jy8/5HMkkDYdsguO4eqqBKJRFbQoKAavTNeKZKgmSg7+0CZxKUq9SKZHdfk
         eXnCPIgO8G8X8gpAw68aqbubwnSSMcb91bBsHOf3qRaoK4VahxhU5m3g7/UZkG+jU/B4
         CiMIPOcUgK/NIHcSI2UfAsKl29ToR+PKbnTgZT0/w1BoduIQNas5BPxCntiXrnso36ZN
         KgrSaqFD1Ni7P+pdrWxQoTdzWnXtWosyRV1XbXEO5lr5CHFgMucVqDtMfeCpPWVJiTdM
         dZt0jSPRRBHQqOPA5Iwd90+szYje1971fCo4v6CZPJ2SIXllQ7sUwFzBrRnYVyi7f4/x
         r2ZA==
X-Gm-Message-State: APuU4Z+8DoLdIsRRqXbaeJJibhtJZm5mrOAP6WlrQ2vPxjGYql609yF6
	aoy4yG0+i7O0cL+XAoxggdKHWPvwP9WKlNyNOBQu3lP94jwSj1uviF0RWiqZPW4O
X-Gm-Gg: AZFdTZfdmy1/jioUM6Iyiwkpi2bDUiivMqe4r7evjihWY3fOq9tbwon+bJnrkmB+4QM
	Aw3bpAST5af6m8roljLADcSwQZkLRn9l0F4C7NqGt5zIuwozXkG9YAAE84TrxXBrMzsoOp2TxYX
	/txBuOsjWSKibGoapkJ61FcQMjOngiMPn3NcmMdh7dO3vHQ4O7zznK7TFlleW+JyOo20FO/S/bn
	bUEyzBY25mZk6oElXATbWFnEIXLyW3gI7u5LPOceIYr7OZ1tIO1fmIyzO/e1sRI80NVHNE0Xj84
	9p6H6HNexpfiRQUxyb2m5W7A9+wfr+hyaUB4gkxemI6hbsy8gJNpyr5aJN3V6C2YCnLz1cXe/1x
	K5dOGaysU901y0STP3iDEVk1zpe5QG13BVR/U/eFAs6qqdV6wc6Vc7MSceKKN9fRzLMxolFh5nm
	cPRi+wZpvSnnqKPRJ3o6zWLY3Vl1qG2ZDrtRuReHlypxVlwNVoBhIrYXf7SZp1H7NmaHTng1c8V
	6EjAIIsZSnyA5h7aIjMHJkyrrLha0gIKMEuV3yTq9ujvIpJO/lhmFO8S4f3aHSadOwSgoz3Q32r
	yn0lI5vNAK8J3dN/osyAEIBAWFRpTKd0m4YqiYOMA7fPtrtP8knIHgYm4ICu4Qnp3FHcv3OY3tB
	0CkFNSYqj9f2Yb5NDPAgWhSID8MFO9Jlx8suI5LpI+Nqz02qJApby57JKb1gxSvVeeyEGmsEtU3
	E7UdTg9hmVYDwyxvDj44eHxq1loOkUMJoRvqOl9wMtqPoFoqIWr5+0YnMW+/D/lcBja3WKEW8m+
	l+C3jkx3Vh9h8Wti5SHZ5C5q4JstlrrqAz6EAeqqdPTyxdTxqlcQxZpt3HbjajE4an9pHvNSipG
	EZHW
X-Received: by 2002:a17:90b:5287:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b41c8fa9c8mr41220459a91.23.1796284329536;
        Wed, 02 Dec 2026 23:52:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 05/13] liboauth2: Upgrade 2.4.0 -> 2.4.1
Date: Wed,  2 Dec 2026 23:51:53 -0800
Message-ID: <20261203075202.3404502-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133869
Content-Type: text/plain; charset="utf-8"

Security release:

- Bind a cached token verification result to the verifier that produced
  it. The cache was keyed on the token alone, so a token accepted once by
  one verifier was accepted from the shared cache by every other
  verifier regardless of its keys, issuer or audience
  (GHSA-7x8v-4x57-72gj, no CVE assigned)
- API documentation for all remaining public members

Add UPSTREAM_CHECK_GITTAGREGEX matching the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb}      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} (87%)

diff --git a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
similarity index 87%
rename from meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb
rename to meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
index b189be45e4..1a27f65a32 100644
--- a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb
+++ b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
@@ -6,7 +6,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2ee41112a44fe7014dce33e26468ba93"
 SRC_URI = " \
     git://github.com/OpenIDC/liboauth2;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "85da4346435aec77f2ff11b529f2c1e8e5033c44"
+SRCREV = "0357b81c69e4b564a27db7b92f86408cb7a50afc"
+
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "libpcre2 jansson curl openssl cjose"
 
