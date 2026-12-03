Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11792.1796296498449994729
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uvBhCW/2;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5248453a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296498; x=1796901298; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQOujTMHnfpj99lqnecDIsC46qj8GcwUcqmNZl42DI8=;
        b=uvBhCW/2HRmLh1eCasnsdItR26sfDm1gTIPiwgw0lOzsjOns6+WQGI8JD31Z7RQnRY
         YObg1LjJhXOH9K+7bcgiRxw+yD5rm1P6G2b6TW2bYkH2bFULaoITzzVnMHeLKxwo/TlO
         rqqQN79otp95xKbF6+H6COWFHfOGbRGcY/qXdvoQ8aQ05C2O2Fwy9YPFZr2hjYf6BnT6
         m+jPNPLjebnpkPf6sXTiaa27tmLzTbmZutCZ6ZgQjwCr+Z224PsFENBH3b62rkwRSTZF
         Udvco2jMT2cfwrW/AsIqTisbkT2UMteu6Rqzv5kvOqbrF6Ijup+qUFye2+ymKllYI1t+
         cYQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296498; x=1796901298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQOujTMHnfpj99lqnecDIsC46qj8GcwUcqmNZl42DI8=;
        b=TBN2pbAOoo+WJoSxFbVWM9EvNIgpBepwgMpv7OD/MWKYjOlNUawg73qk22BYxlvoD2
         KusqDtP9nubs5pPE/lvu96iNjESwKWw3TOt6B/c10psMIbxozk6cArmLYcC4BYGqEl59
         +vQgVwn+Pr3DDQJyBEkksgjMJ0JhlF+sXaF+2VsJih0AiGqIZCJwTQT7EUS278FEb14j
         fqIyiquTYMiiXSAF/aQ2nOXDddC/XCHCKccrgcBejj1a7GPtvJ2R30NdYoYO02c0N24q
         RuxQqorFfNdyjn/1875idHBTS73YBcqWclQ3BzkbvWEHWj2FsQ0QutZm7Xht/jUVjG+l
         52bA==
X-Gm-Message-State: APuU4Z+vfLDtRDYYd47NFwsVF5rqZkCFiO56uWHzrdctUaLKKIXLqwMu
	uWzpWwwuDWJlpJad+A5zrqucr7LNBJdPgqXewfLvpNPeqUzW6Xt5ct09J4EHDjXj
X-Gm-Gg: AZFdTZfAJZCq954Whq19dXf2x9gteNu19q5WBHnJb4bOJUUopH0EpBdSjvHEvL0XV+H
	MybEmOMGlBjlYU1nHIt1cvhhILVDQvGZSz+wGezR5xJIXaDSkXaVG93ik4J6b6jDzjvTAmxNLxG
	KbcQop6Jk8zkJBDq5w9JiVcQ1MPETyFQoarp30aMKemRjXZ8O+zC5UCP4wYcFLkyeWQDVCovztJ
	QmZ8OOZx+dJ5DcF9KsmMPaw99+gMLwhB7ChL23Yj7205wJb7qv1AA8kESIOwsdHvfi4pLId26Fq
	LMS5uV/SWVqH50P7Fqli3HnblvG2hqAovzlVkiUyjvmvki1VWrldwauILdHwcx0UfXGS0AwXzDl
	S9JQakCTiFFQV9yFlskrUrEKUQkHdMyoMGhGzgO93Gjtu3ePbu6mjptA0VI8xg6PJ7Ir+ys2SG+
	j1zL+orbvXJgvH/yl5W2eKtKvCvYbVInEuSREJYYch76S5ytWGJZuG1GNMLs4viwJGUsCIu7aFC
	dHMKR07JNfcrRz5/erzrXRsCOdPJbKb7ew8YuE5YuOX9WsohoVBP72cJS81bvtStl/IhmAcyx7X
	+lN8ppgrE/ivFnAmM0RjBiRfIri7VOIv0rCm4PhdvmEDMShrcgo/LZEQSBs7c+OM26BCWSeVPmW
	FSItz7v3hcWedOtRuRsT/jA==
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr42126762a91.39.1796296497768;
        Thu, 03 Dec 2026 03:14:57 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:57 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-multimedia][blacksail][PATCH 13/95] libsrtp: upgrade 2.8.1 -> 2.8.2
Date: Fri,  4 Dec 2026 00:12:44 +1300
Message-ID: <20261203111406.4182597-13-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133903
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: check tag and MKI length before RTP unprotect
bounds (#845) and export the missing public cryptex functions in the
Windows def file (#829).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 1997359d3c5d0a475fcf8caf567e2d092948dc3d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libsrtp/{libsrtp_2.8.1.bb => libsrtp_2.8.2.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-support/libsrtp/{libsrtp_2.8.1.bb => libsrtp_2.8.2.bb} (94%)

diff --git a/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.1.bb b/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb
similarity index 94%
rename from meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.1.bb
rename to meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb
index c364e095b8..bfcc8b9022 100644
--- a/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.1.bb
+++ b/meta-multimedia/recipes-support/libsrtp/libsrtp_2.8.2.bb
@@ -9,7 +9,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2909fcf6f09ffff8430463d91c08c4e1"
 
 SRC_URI = "git://github.com/cisco/libsrtp.git;branch=2_8_x_throttle;protocol=https;tag=v${PV}"
-SRCREV = "6ff02afa8d2dc3f2e8896af391d137c1c66ff6fa"
+SRCREV = "448c27f9d976330f42f000000d6a0719b63dd073"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
