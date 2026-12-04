Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2321.1796366305750454817
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:38:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iH4Ysu9L;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so786311eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 22:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366305; x=1796971105; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1lwhQWSm8avTGD2Rkhnba2ZXRhwTEWBjqG4Ki2C4xu8=;
        b=iH4Ysu9LPf3Al3fCs/YhL8fwxoPp6UnAPEHdQONuSyjRlwwemcNDo5C6VHItUAOxNW
         FDtou0T4cBZGgIRbHhnvpc4TWrKXnGoGIR2LoGZnIzjb30z1vgOfuhHr3Fw6viWBnO5z
         7fu63VcOY3Badp83hGzooq5bVz68Ce60ivS5x0Mf3ZswdiUmVVlxu1WHlGKmjf6Ps9yH
         6qD5BK5bYNhwoyueygTaIYnLwMpFNc8x4vgy+UZZQF34JxNJqaN99IrdRZBNUt7D77YY
         yG1sSHPqSNw6mY7P2gBIu5j6zisx59aGWNt1f7kNhv+s96Coa78tRX0uJk4t31brXUcq
         cgFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366305; x=1796971105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1lwhQWSm8avTGD2Rkhnba2ZXRhwTEWBjqG4Ki2C4xu8=;
        b=bU3250yAiwUQebg2u0lnuPJGBkftxRY+S35AHUPCwB56H0ztIEL4rR3gMyM9PHR2dA
         S012yAXNo+6833MaL5lDxMa5fYKX8ckKMyh4IEcqeQ46cQNhsgmL6IaX4txZzi1mQcSY
         IEcRf3T9xn1tZTQ1zBDp9k8AHChn9UbzmMVxTznEh0D/T28VpQM0+CDrJ9W6VBXFHcFm
         tHN5irwlJSpIeIorSqRvEE6yHBztWh2Ar68T0u22A6tUUE/ntG0Rz1wqjb7otWGzWdjv
         SYC0D1ki6tum0du3STTErWVI3PHifhvhW2Y7kRyPDscG1ee+eChGnEmyY4lHV0P+uedn
         JeVQ==
X-Gm-Message-State: APuU4Z/j7ZY5suuLNFMYN5pmUuI+V6oI3evSs55PtgYx+UeI8gf6euUt
	M3aQ6k5uD3jM4dF28PtXBfJZyOCeEr/ACXxuXvLux7fpH/VdR6loMuVeRIsVdLXe
X-Gm-Gg: AZFdTZfePYBkPUhdWSPY/fXh7QkybNEhngHLdzPRvVCYC7l4gc21S7l8ykZFS832aAq
	SBPJtKM0XGlPnLkYJPpiMBAQIbcTqkz99xZHjLfMSHlwrPPyVFNOAOy0Ahk85lhBmvA0xQagUz6
	p869Dpxmvsi6EN8ix9xSV/KvL2vYg0Xa7KtmOhb8vlaBLORIo5/NXh+oTREXlqy+txymdXznz0m
	SS2c9sVEzJfH38ftmhYIcp1rpigE2mzUF4/8n8qeHBiRtrbGjYhCTnePteK+JkczgySRpqgCQL8
	tQPS4LDr4abF66Yu2mG08FyWIYSz5KJP68gf5+ZIVq+qDfsJ9uY21Efrnozy5w3VSyeLXFaK/Gg
	ESu6pZuNsyBAbZC6d3Um9zMmE3wrOWALCVRnAvnwev3bvTbf+YDiHHL2Rm/pQRHDNoCw15AJIM6
	BWCa3kWzjzkB4XEnnPWbhR0MX/27Q3e4recgg7TQz/PtxBMieaopMtN9zRswxjWg4Kowo0wHZYy
	3shXIFyzi8/zCI+HbJcFWz/gfk2XeMoIkZQc+OWs0I7QyBkm+x3SQsceqO3MquaWGQ3Rs0AB/DJ
	7Lbv1au3q0JKTjYNDIlzhmc4BxAPo1ap8htc94jvZrDWd11xN6piMGfHtUJB+PBy0doHdmCD/lq
	6TNsyjHrR8Et6L83JcazX1awvTbLsrftCYlCChDyFu8ZQUhyGqA1SehvWHO0AQAzUkLZhENeLIJ
	4wVYxnrpGCv4yfjy2CgziQAlSm4Q7lg4SrrZabnEIch8XqXGN5v09VOJw1sYMCimP0Ura/A+4HV
	Ca2LrwY30bL1CrPrE0YMnhzrIRZ4A/cO8RVv1obDAWnqoWKy17HhKONBr9g/4xDEokh1cQOYQSD
	5OwW
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1195156eec.0.1796366304955;
        Thu, 03 Dec 2026 22:38:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm4311158eec.20.2026.12.03.22.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/3] librelp: Add python3-datetime to the ptest dependencies
Date: Thu,  3 Dec 2026 22:38:19 -0800
Message-ID: <20261204063821.2452951-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063821.2452951-1-khem.raj@oss.qualcomm.com>
References: <20261204063821.2452951-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:38:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134004
Content-Type: text/plain; charset="utf-8"

tests/dummyserver.py imports datetime, which python3-core does not
provide, so send-dummyserver-no-waitstate-errmsg.sh failed in the
qemux86-64 musl ptest image with

  ModuleNotFoundError: Standard library module 'datetime' was not found

before the dummy server could start. The other modules the Python test
helpers import (errno, os, socket, sys, time) are already installed.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb b/meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb
index 3ee31be3ec..9002cc2579 100644
--- a/meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb
+++ b/meta-oe/recipes-extended/rsyslog/librelp_1.15.0.bb
@@ -84,7 +84,7 @@ do_install_ptest() {
 
 RDEPENDS:${PN}-ptest += "\
   make bash coreutils libgcc util-linux gawk grep \
-  python3-core python3-io \
+  python3-core python3-datetime python3-io \
 "
 RRECOMMENDS:${PN}-ptest += "${@bb.utils.filter('PACKAGECONFIG', 'valgrind', d)}"
 
