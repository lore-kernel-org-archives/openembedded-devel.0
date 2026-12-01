Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2359.1796090141994937458
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=r2HjG4dL;
 spf=pass (domain: konsulko.com, ip: 209.85.214.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0621eec70so80760235ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090141; x=1796694941; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awLLdASOWC29exYdDrhdHRfCxIFLnP31jvkUfC4K2lI=;
        b=r2HjG4dLvMmEc5NJgaZ6TaT4B/cuKUnuP24azRoK5soRmzixUJ0iQ87LENWI/mAHa8
         S1/eDu6O54vUM/XMj0ys2cRdKUxYDz7cn7Y9qK9ZHRm8JNhmgp2PviVT215GLDUGy/Fp
         DkADzLEddvnSlMTyK3V4Jgh+g2HO+7GE3gwj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090141; x=1796694941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awLLdASOWC29exYdDrhdHRfCxIFLnP31jvkUfC4K2lI=;
        b=ybzvty8mwDLLqq1skFHIFEQ+dHexDM/ioUDgS7PV7leB0gUP7znUegAARAyPwOVHdn
         kAh3nBrPAkFTLwBF4QkF8QwkLbSsOT+PsxL5xC5vbSA1w57am0UFHH4haBL2+1vOIGJG
         K87Mr9t/rHVLpI168F8/U2xWib+LxZ2wqoiGlVzyTLvVgMZCeBtyBVeZhhJybR2yLVuZ
         ApkB1qllCvrm+IXJFPeDNP0SIWxt/hevX8XfCbs9U5VAOTZOzhTotMyAIaBFEI4LpU0B
         mt0EIU4d2yTKU7hJ5Mgdat44dIGcuFOYo5fUUc/kSizJsbzpe8e1A/BcUr4eskFwkHH4
         wjEQ==
X-Gm-Message-State: APuU4Z+zVxRJBl2PFtASa1Zl1iLpy6UP3OSAIkSiJdje2xcaQkpkA2vA
	i9IS1IIHihMUTgmPAfKGaFmHCNIkgriZigrvmFS1MyGfvq0Ar883i37k5aBIqDkwDSpeQZ3u+vf
	rXMkV
X-Gm-Gg: AZFdTZdOjj4m3VQc+qpowDZJ9hrG9VWFy8zj44diyURSU9IdXKDmSUYbPM7crIR2w4K
	CcXTL8IIAT4V1LzfePnMcS2BiFF1iUH7JyVcQkWHgEXs4+X95MmqJIzuMUZIkEcfimy7wEs2NnA
	N9yAJ7IXu4jud7zSKewjeYDH+6PU87V0q+bADL02Ce5c2wEMi4pxz25Aj7kCuVjSZT21hPacG7v
	BBWnMP1/VBGUEVSLobdZzNGYuMjsVDEp15z3mvlW+HCK4Trr1B4PVYErrlz+AIAZGqjU8fsfhqU
	tcK+l93oxc/vpZsEuua5WIC7+ycS3X1apxiiBhqnsRU3XiNaO8gxpuSqChiHn6SqrRxSgiYOWCj
	KFCASc6Y1xth0V/TUyIO3T6r8rbu4UxKXia6/Ng8dUx8hrOLs6lbLGb2lODEsYPGDDtv1AY3Ji7
	qENJuC0UJcZ7SNrtX0WESnqVleoFEu0mZ3ybGi+F71VQPkbBN9kUGeB2NhtGv+IzAN8PrKoH8uI
	CJZjJyowjqPRifM59FFcB0AbNoxczuHRxi5WCQa7n4W6jBII6RhhIWyqykdoueumU5rBjgjWsbj
	zrbn2C+oKNBLyTbOCf9CqmF3CeSBSf6r47S7vmEVSG2YzpPxtEOoupnzd/1JwTZLdSOoYWxePjb
	MGXYS/WqU6Eo8Sv6e2nGf0HBcA4I=
X-Received: by 2002:a17:902:f684:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f056b8ea97mr349760695ad.29.1796090141375;
        Mon, 30 Nov 2026 17:55:41 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 07/26] libtest-deep-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:20 -0800
Message-ID: <20261201015526.1956497-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133626
Content-Type: text/plain; charset="utf-8"

Test::Deep::Hash and others use base, which so far only came in
indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates. The Test::Deep
modules also use overload, and Test::Deep loads Test::Builder, which
nothing in RDEPENDS pulls in either. Found by the perl-rdeps QA check
and by loading each module on qemux86-64 with only the package and its
RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb b/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
index ff0f696177..7056b22301 100644
--- a/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
+++ b/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
@@ -35,12 +35,15 @@ S = "${UNPACKDIR}/Test-Deep-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN} += " \
+    perl-module-base \
     perl-module-dynaloader \
     perl-module-exporter \
     perl-module-fcntl \
     perl-module-list-util \
+    perl-module-overload \
     perl-module-scalar-util \
     perl-module-strict \
+    perl-module-test-builder \
     perl-module-vars \
     perl-module-warnings \
 "
-- 
2.47.3

