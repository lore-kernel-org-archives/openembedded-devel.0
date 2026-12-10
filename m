Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13824.1796875486505619962
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DoQDZj/u;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so2468645eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875486; x=1797480286; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7mhHdHBdubAbuuXk+QX2P+JYh7ioMgjYHyIAIuNXrM=;
        b=DoQDZj/u0AO6ygwAcLQu0lECfqtcwtcUAdF+bWKvEFqIY2rCAqx7UM+royTJVOUkpi
         FL6UVhW4BP2ZDRfoB5Oa7pxzg4ZhwrDAFqb2iAOn/AfodqZBtleLtUAHkzLqSzH4M71j
         9+bVGdaLBuo5c4l/jYspZaRsYR2MjuaVFBnqo/lXVxV2Xu0g0rkhFX61Sgifjvu1fFFn
         k942TEzojLbGuj6zlQ2pIJPrv78kYCXX9IhrBSq1H9+7rgs23KsbSidgezcJzfH1c9pp
         nCO4ckXss9Pe8LNa9rJwe7NZro32yRFAjHsA2Cu8O2ayytVwXNKOtqw+I5gc6bWeanho
         kYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875486; x=1797480286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7mhHdHBdubAbuuXk+QX2P+JYh7ioMgjYHyIAIuNXrM=;
        b=0MeXymPl56kA+zrhIRW4XNwS9SgfJj4blwFTktjOEMcLxKJwmx5HF3ATlRxXJ6vq1L
         N92xr4xnXVB2Dt9ThxnZ2NuNbxJrnbiSChLFiq2nf9RJ2fcLIhnPT+MLLan0MXRURE/2
         6rKTvJn/JykmNH1BC/Z4xNbPPe7puY0lmB8NcO4pRnGulnlcQp/YKGZ4klw7RrxO2fbl
         dbTjz8LJztUoc0iA3CBjuzl01L2hv9hlpxbu1WhSMUxsO6XPf+MM6Jta8y3c48UeJNtb
         SH9XVu4byCuaWywdQ/2siVVtTIewQxSRfeATQkgpTn1vdwTnG1XRarrlc3FQZYBAnM1s
         PaRA==
X-Gm-Message-State: AB4q+uH9Ydj5cLPcWIEoosaS1KE/khK1a3YYy1MluE4okH4okWHD136w
	8czPc0UCFEdDPtvlJVQnxhdO05wOJrBiHD2ex5tWNGApvLXXMr5vFxjoRn9IPKl2yBe6Eg==
X-Gm-Gg: AZFdTZdMDy7nlaTToKUr3frYg3b9rX33MTnwaxQvxxj/rouoCgOJQAHHNvGtMctXEBz
	q5MHotaUP1ctw2Ft1tPHxRDSPMLzyjcIfvChscTIUadbAmxGqUCxutHqhyNbvakEU+YLqJdYmyF
	eXqmDL7wJ7E/sW6VoPDc2Bz6spkyDVJLgnJwvu8mGgD01zwu/jF7MYFmiPAojz0k4tRu2zAmFHt
	+eAmP7n+xDgJNyk/KKy469D39di3wfQYx6cIlgKA4d+thPisZrSEPM4NBckYJWVVlY/naPMhUsT
	lYptF9jcglkCZMRdcigKvp2kaTYtFV8wKhKEb3DcKAWyGv0PbCm2zWCJgmqzgw47uy7UivqVZXO
	8BVVVZG6jQrZjKB1n+/mI8NkA3oBcCAspDSTUTevYLqSVX0ZC8Tf3beWRdPxLNwjtlA9ZOdeTN1
	aQGY9inetZV1EZ7tq/668tyIMtDjXNViA6RhQzO+1YOtWyw25SyRj9CGttblZFhorBHCXBhGfO/
	tdV8r/rGo20yyghXR9BC7NGIurDVOt1rTqpdQ+jbnWzHk3s7BfxdaVdPY2n4Y5wNsRfqoHvXz5L
	dMDbvcf0nCLlwzMo75ag4anXC98fravtUh+mhYDN5bVnK4bQkKZvz9p4El09P+ZNDWL5jVrjirm
	FghMjFTOuBDUei5PkUOb+1V3fBQcm+TRHytkwIFStpiK1GuOr5gntXhne1G1O+DwZ97qEyI7M+Q
	7VzWPMKa5ogWAeaqmVTGcasyTeU4/SymL14LOyqZzBHHPKwpJrn32eLxmP2ycpznu2tNB+Q90Gl
	JZrM8oaFYp8Kmf5ZXQ1qPMACwB+f5kA8+jg7OMT+tnXsyknoOU+fHaQAI0+FkUG1qkwm3J3exGm
	eOG3
X-Received: by 2002:a05:693c:860a:20b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-389bc354803mr4798935eec.15.1796875485736;
        Wed, 09 Dec 2026 20:04:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 9/9] valkey: Upgrade 9.2.1 -> 9.2.2
Date: Wed,  9 Dec 2026 20:04:34 -0800
Message-ID: <20261210040434.1701628-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134280
Content-Type: text/plain; charset="utf-8"

Security release, fixes CVE-2026-125939, CVE-2026-125940, CVE-2026-125941,
CVE-2026-125943, CVE-2026-125944, CVE-2026-125945, CVE-2026-125946 and
CVE-2026-125947 (use-after-free in RESTORE and the script debugger, heap
overflows in the argument splitter and the debugger print command, Sentinel
password disclosure and configuration injection, HSETEX integer overflow).

Also fixes replica/AOF divergence with SET ... GET IFEQ/IFNE, replica
crashes with repl-diskless-load swapdb during slot migration, and a crash
during forkless save after SWAPDB.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../valkey/{valkey_9.2.1.bb => valkey_9.2.2.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/valkey/{valkey_9.2.1.bb => valkey_9.2.2.bb} (98%)

diff --git a/meta-oe/recipes-extended/valkey/valkey_9.2.1.bb b/meta-oe/recipes-extended/valkey/valkey_9.2.2.bb
similarity index 98%
rename from meta-oe/recipes-extended/valkey/valkey_9.2.1.bb
rename to meta-oe/recipes-extended/valkey/valkey_9.2.2.bb
index 50f5dbf8c8..1ec06e1258 100644
--- a/meta-oe/recipes-extended/valkey/valkey_9.2.1.bb
+++ b/meta-oe/recipes-extended/valkey/valkey_9.2.2.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/valkey-io/valkey.git;branch=${@oe.utils.trim_version
            file://0001-src-Do-not-reset-FINAL_LIBS.patch \
            file://GNU_SOURCE-7.patch \
            "
-SRCREV = "d1a551720f5feb1a2ff5b9a7b5e22520ae77eeef"
+SRCREV = "c949477343c6fcdd984530d905f8b73f35951da8"
 
 RPROVIDES:${PN} = "virtual-redis"
 
