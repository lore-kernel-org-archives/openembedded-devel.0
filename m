Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4796.1798097486796969041
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qH1U6J01;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1668654c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097486; x=1798702286; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Ig0GLPUPkWn8VyynBTFW9JLbOxiy54vSd96067TOPI=;
        b=qH1U6J010E0LAm4C6weZjvZ7ld9cmkI9DV5kWF614AAtcxMyCB+o6ci/IjMXvPRpeT
         9VcigPpn6ON9AZO6MXkncwA7J6Z7Mw+A+/n93BS9NhQDQEb4qRNJaDA0tq4FxPcz4Z8B
         TC6fr2UnHpNGvGl/A2rbRCt7mdJX7h+Bzk0XBuYgvFdoq55TdmmhhQNtpjTJVw7AZJaN
         NMDUk/vli9wVY7e5W8Xp3pO2Wzm6BusCN5v7y1g2xdVfkhkv3qWNg4nBC43HeeXn9N1f
         SPULalwbQ2zB3XGTeC2fYDyitSR6kdUDSoIUjS7V8p0zZK8DkNW5Opjv2ljAK5NG6hbC
         TBPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097486; x=1798702286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0Ig0GLPUPkWn8VyynBTFW9JLbOxiy54vSd96067TOPI=;
        b=nc1Lzw9QJVlV4jgFAWwLIR8sv6Ihu5H3hLfgO4WkWiavGsgB/eFPhjxyrCiKiNLmnu
         5Ys0qSgGaA+iFCfbJkMNo8VG6tR/b1+BvKMEguJhgdem5qLDtU7xCLFEk4VrEwtilJDT
         di5VdsRB9Qe87KZzMjIca+NwHGzoEH2GHHwYmFF+kajCf9ZcwR0OhxLrPkLptQ1T7A/a
         O6d7OcLGmO6IIB0deiZSBonvMVcaP9JHgFFUltb7iIzeF4pklGsSroy3KchffTDD7MiT
         5ckP2x661LISYU0a9nGMcnaVlOCjj/eM472VEVPGyNceZ87Rd4UwIqtgws3UyfFB7g/C
         EfaA==
X-Gm-Message-State: AB4q+uHXB9cK1U1YVBRpqrv/kW54sQaRgibtNVvs7s2QmeXA2iIIKMgi
	4vyXaLad3/QoovcgaISk1taG1wSETdmG2CMKLzUlI6nqXvhlsRJO/c2bO1A5t+dWa/2AaQiv
X-Gm-Gg: AZFdTZf4ftmxy4iglPdC+qg1P2oswbsLtCU/5LHQI7YMD0Cq7vifPsWO/MqhAu2ziix
	hrfmV4VqeNDftLa6j++GNO2173tEpLAxmobJR1AONo20GyBfFKDORUIjV+Tr8fT1hoYLxCNfoox
	RFZ5CL9QF+LHIflUQwgZmurl+urwVVkKZmAaenERpjiaeAzHvSM8MpPOwI5R0ZXXoM+bvKkFPuF
	Yb2zYP+JmWVTkBJ5xmR0y3dm0KNoxNunGoPImchxviN/8KMQJMHOywnKuwXBhC12UJR3TDqoL+3
	Z7WhvKguJAfsshUl/M6vnDCOITUAJVPd8IgiqLxHVQ0qmgYR+KXTb9isqMQdyyzOL7EWG1X92OG
	4WnaCN8thCX+x6RhBqjQx+R/JZns+ogT0SLo26Qn5G1pPp0mLJ+rjDFdcw+15nBdr7JOkuM7Trk
	oXP0V5X73aZ1mhaBKMgLC/qO+JWuXMQrO2SRu9aaFxHqH7dZw3K0fahTeQMA4QeXyQ94pkjkhBT
	eWA8uXzL2aWOlhgQzR+OkQOWuAzVC956te6i7+RPLke3DX3KMJgP/El7Hin0XC1MLC4mbc/1YCk
	XEnIhU20pGsuBh6YAxF2R94GT94kfXarfVByXIp+F3rCK33qUsLIZqdhAnwrOfC1tOkHDxrNcVu
	wKzAqH597bt9J6KYsCXUvrmcYR9Y3eeRT5dIsFHTonZVeOd9Z1xOezuYQBE1wCgP3tZ6AApaYuP
	VsSsxNnWjTLfpiRdrwHVZZFgYcTt+4DkvexPile919MWbeaQLA+KnIBLYtUWhaA/yKv+7T5zeGw
	4H5qwk3CDhJV3qu5ugmnbwXYhpDcgosBu/nmCfKWtUhqI6K4k6PI2qytAeb2nS0/pI//kTVXFZp
	hsu1gMu8KKixTiWwH+DeV3UmdrMCVSU83F/W40u1tXuUOaY=
X-Received: by 2002:a05:701a:69a0:20b0:1b3:8814:8383 with SMTP id a92af1059eb24-1c9b76f8faamr6871568c88.9.1798097486155;
        Wed, 23 Dec 2026 23:31:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 01/17] exiftool: Upgrade 13.69 -> 13.70
Date: Wed, 23 Dec 2026 23:31:06 -0800
Message-ID: <20261224073122.706848-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134986
Content-Type: text/plain; charset="utf-8"

- Write support for jbrd-JXL images, including deleting the jbrd box
  while keeping EXIF, XMP and ICC metadata
- PanasonicRaw FocusDistance renamed to FocusPosition
- Now requires Perl 5.005 or later

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.69.bb => exiftool_13.70.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.69.bb => exiftool_13.70.bb} (94%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.69.bb b/meta-oe/recipes-devtools/perl/exiftool_13.70.bb
similarity index 94%
rename from meta-oe/recipes-devtools/perl/exiftool_13.69.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.70.bb
index b95e899037..4272bf10cc 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.69.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.70.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "1d9781837a899e285f3ee4a44929e0bfda5d1abf"
+SRCREV = "a990b69be950be44677e70a216420584e1d13685"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 
 RDEPENDS:${PN} = " \
