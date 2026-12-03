Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9388.1796284329454000357
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qz7fVVd0;
 spf=pass (domain: gmail.com, ip: 209.85.216.49, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so6071686a91.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284329; x=1796889129; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0D6uoBJPPGnhrGLGfT5QN2qjULp7n4oZR1IGKaPiKfY=;
        b=qz7fVVd0QO4oQF747doq7k5uBoK44JZaWIABU2LoSnGdjr7g6vzXXZTpSrZl+epMLF
         f30tMd9Q6QXM/FUxLoNATp/+zZ1+DxwIOShqTceEQpZjmESY4+f7LSZvQFCQNy8MHGHa
         /TAEo72AApuk6qBbPUzqJAfqZM7HDVGchVocn3nXkCvanyrd+mbGhcVrUgcXENfq6Bwq
         klX9zAL+VE219YXkxSVeGxr+nfjqaE314ltWhYpeS86/kJmG3LCSIN+C2ztoDb3cR7yG
         7dVpTOgRIUJfTMR9lmeeh3bxk8X/iS1CY3yu6C0xvc2JAXqaWRbac+zzWQ6Vi/ILbRtO
         yYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284329; x=1796889129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0D6uoBJPPGnhrGLGfT5QN2qjULp7n4oZR1IGKaPiKfY=;
        b=OZIH3rw2vzPLlgIWCDZPi8wjExn00TExnV9OExG9LrU9aJCIBwQmBQ8fGbwUupDEBb
         ftOTDOB9DUBlRkgT8139T9fqebxMCpU8hRbFmb8JUFWroIIIEOSa/+otCaQpLDAHB+b9
         BWzZrv0/5mpkWqCFA86YSjs8qp6sYhx1ppPdwt7Q/OsEuWQR1cOW5TtnGsyDjSmXIMPR
         DUdxigRNOoL5utb3/rFWkHrYuZYKPheaWobYi6XL22Shpm7VkWEOqZoN5H+5hjFp2a6K
         +B8yVQQZwp3n76ViKXJQToNLM5d6yEUn8WwVvIiywuw1pAL+rsOBmNBYT14LXmELjCz6
         sEZA==
X-Gm-Message-State: APuU4Z/fLKf2c152raZ6hYtMC/SprQNupa27y6IF7HWkqay/KCqMxliw
	ajHX9L6KVxmQhIQCvapQD5U8pTtyyclPb67VdtkzzqjmzueXr2BLbW/gFr+pk69Q
X-Gm-Gg: AZFdTZfQqIDQXO2f2BmOPfj9G4ht0tkVUYSEvmgFY3edqGbaLjpSPgVp/tFxpGdHyM4
	FNid14kUTw2U9HAG8erVSznm3QO9Zneens6s2cZz63nms93QZcRpl+8ZVP5X+t+44o676Q05/hr
	Q+wCnJxHaLhP+B7UFivm2MxKRBlmylc7eWv1D0/Ds4ZpGiM8OyFhqI1unmNZsoR7MioHFQSAfrm
	a0uHA76NBgKoLd1fe6JsOy4328+l8wkETAt6a86ja6hnC19IdwIIrTM17EOP1TSuoDbarK+OV+3
	9f1y2xwm1RmllEP/Uc99ZCcQUe5crRi4aN6RE+5jfUXkiAebMC0/yVi9H2deE6sA9/ZirCu205e
	RF2QduPmz5RAVeddympv0YO1DURIdzGYFL1OzgFBSOTUE5v5LZV2r50qNDjpKti4jS/rm0/jCir
	STIE9EwJW5avymKA4ZHbZ4pFROxChQz3zVVDg16GJA9zFNpGoGF4611e6PGuruht3sseCK4e+SH
	xPr/FiLHvf5w+rh3EQo8rr8O6bNP5wkIAzu7MXy2Y8ME7zLBzQ7V1p7c9y9LW0xejnLhjuNdXPh
	ppZG+dOZn85PUBHPepiHdyMTUQAA5YIveILchcziTPfEbSBFx0VtpwyHN2KexEjwZileKde5MU3
	UA1+ZiGntsxqLauaQnN91Rf8BcgESre0PKRkPNHaV06Y290WHH0e5Tyonqc00ybiv6w2mD23vwN
	odHovR2ALXNStG5WS8Yj+tlJpLuoOVIiLRke3NvA5YKj1SpbghFx8TKBgAf3FSdq//9uhs7b5Hf
	17NTkjVAEHVkIZ9qWcUmBj0wFrDudKKeID20RdoQ4KdThF4aXYkz3HQ9qv7KqSAaoOvgUjZP+cv
	m8ARVg==
X-Received: by 2002:a17:90b:5407:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b41cb3e5e0mr35784790a91.59.1796284328669;
        Wed, 02 Dec 2026 23:52:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 04/13] libdeflate: Upgrade 1.26 -> 1.27
Date: Wed,  2 Dec 2026 23:51:52 -0800
Message-ID: <20261203075202.3404502-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133868
Content-Type: text/plain; charset="utf-8"

- Significantly faster compression (up to ~65% at levels 5-12) and
  decompression (~20%) on x86_64 and arm64; compressed output is
  unchanged. Compressor (levels 5-9) and decompressor memory use grows
- Use C11 atomics for CPU feature detection/dispatch
- libdeflate-gzip reads input files into memory instead of mmap, creates
  files with mode 0600, restores owner before mode and strips
  setuid/setgid/sticky bits

Add UPSTREAM_CHECK_GITTAGREGEX matching the vX.Y release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libdeflate/{libdeflate_1.26.bb => libdeflate_1.27.bb}     | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-extended/libdeflate/{libdeflate_1.26.bb => libdeflate_1.27.bb} (78%)

diff --git a/meta-oe/recipes-extended/libdeflate/libdeflate_1.26.bb b/meta-oe/recipes-extended/libdeflate/libdeflate_1.27.bb
similarity index 78%
rename from meta-oe/recipes-extended/libdeflate/libdeflate_1.26.bb
rename to meta-oe/recipes-extended/libdeflate/libdeflate_1.27.bb
index bbf8eeca73..aad296b58e 100644
--- a/meta-oe/recipes-extended/libdeflate/libdeflate_1.26.bb
+++ b/meta-oe/recipes-extended/libdeflate/libdeflate_1.27.bb
@@ -8,6 +8,8 @@ DEPENDS += "gzip zlib"
 
 SRC_URI = "git://github.com/ebiggers/libdeflate.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "92e6a0db9fa848d742f9eb286c92afc60f2c3dda"
+SRCREV = "d168ceba9e89e6db03f463dfb0b05e1cf5dd2cf3"
+
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 inherit cmake pkgconfig
