Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11830.1796296576237600362
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zYSXDUks;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb2893531bso7685698a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296576; x=1796901376; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTWXOSKs7+q1xoxYBvQTXweYAHFj+F3MdLgCWNpKSbU=;
        b=zYSXDUksOOoQa9LqlNS93uX7bb0mKLX6Gv7DaZisVIsXhI6/qK1g93uLoMOPK0aPW9
         dLfu96ZzjXLVRa3obSzYTTHQGAECDdDkPkczLIxSjB6mYsuj53dTY2a6qI1YjoF+iu0p
         Dn9a9NI/l36w6Pvhys0mOP3USQOESvEPN0KDIapHM79akQL0dh4sb2G1kWMoyp7xSitB
         hw2KDybR9kZStObjadQ3JTmH5Xz3Y/1ZOGG1j86qTu2gUJh5tpumxUUBGWp/Ng/s9mC6
         NjxvbUuv99QZbzvY9U80zllXLSdMPHkH0O+UdpyUV/Z4TeVOj9POs2LSQAWBO/PvhiNK
         GKEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296576; x=1796901376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tTWXOSKs7+q1xoxYBvQTXweYAHFj+F3MdLgCWNpKSbU=;
        b=dVJ5zjBG2rjVZeLP5WMaauWdGwpXvEP60hf5WjWosoaTeAtYvfAfYammQD1Y0REm1t
         a/lGQqCDqckG/ZyYrF7Q1IDAtqWcjwMF8X09KLpDq1s2lJKiFjtRz5/cVCLSlPSv2WBI
         ID7OlmRjeb7j7GcS9j6Nwjmse3Sul/5zX3oqnEmerfcvCdhZBBvV4QFWoVwWs0EJscR4
         agF9TBoT/FARS7LZl3ZxAKVMWVkjpG01RkNN579/cyFNipmtzZOipmLt3fyWKsdMIzsp
         mcZI4nOxmpYFbj573+u2j3GgOps5uEQPNJNzPP9qJy3jjofNkXpNOHRi8RSAeq4HK4l2
         47xg==
X-Gm-Message-State: APuU4Z8ia5Yog1o7T92fZCgDLlxOdKYpAYJLL8FIT8cwTk7WfxJb6Vey
	tvNQbpaW7cl7gna3O4f7WHCxRDD/s8zGVx68CwCZjQihxZ9FwQkRJz6RhKdhQt6y
X-Gm-Gg: AZFdTZeRIq4GMKC9yOBxrIrGeZji3n2EFPSJOkVZLWweJnr3TNHccwT1VCr2gW6zub0
	8d+meCF7G98BgOMx1WUK4FQNboGAMC95S6I/5LyRIdnudpvLAmmso+1BbRTQ7idFs3VvqddiEVp
	5tn3kQ8xjgKgXphLH5dTNX+z3oMLx5klNmd23CJT7A7VYRou5y+lP3cZCY8+ibdHyVMW2QAfqix
	XJRu7hwtd1tJmY9sRSy2S0J8H7NbDDrIsFhDl+65jDPs7INKNrRKBnpzos3VgjFUaoRrYc1sfhz
	ivm/77SBMACQjUwFuPT1Z9nniKKELJvPNtsHJYQQYHY4rnW3H0LKtrfjCukws1oaaGLH8mdQcU7
	9/ohpi4Y54ZFW/rQpbp/YJ6sSM4lE01dk9j1IUl/oikH5660zXWVQIX1B+SXFUSfJhbicv7kK0f
	Ow2HDR4iDlVHqk6Lbqk+B6bn0Edl9OT3wNtNdF+5Or/hgZYikD8r25Q4NzKgdutbI1FAfsa20eR
	pUZz3KK1G32z1CYJV7kBoPiTAlxNjRcPdx3F78L7qPYCjAahn5cZ4cLkD+O8LhTPzh8eDGWPydm
	Lna8VJD25xgrWuw1XvknU2ImkKiFfDHETgnxbZriYxVlB4QVFTA2X6pHdrjBYIfQ3oF4WwX985x
	I8ObGYDxwkSV9/eCaiC5xdg==
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b41c9324bcmr40117655a91.39.1796296575666;
        Thu, 03 Dec 2026 03:16:15 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 38/95] pngcheck: upgrade 3.0.2 -> 3.0.3
Date: Fri,  4 Dec 2026 00:13:09 +1300
Message-ID: <20261203111406.4182597-38-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133928
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The 3.0.3 source tarball is only published on libpng.org (SourceForge
has a win32 zip only), fetch it from there and check for updates there.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit dfe2ae3806ea5beece8a5d3dde028073a8851183)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../pngcheck/{pngcheck_3.0.2.bb => pngcheck_3.0.3.bb}     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-support/pngcheck/{pngcheck_3.0.2.bb => pngcheck_3.0.3.bb} (70%)

diff --git a/meta-oe/recipes-support/pngcheck/pngcheck_3.0.2.bb b/meta-oe/recipes-support/pngcheck/pngcheck_3.0.3.bb
similarity index 70%
rename from meta-oe/recipes-support/pngcheck/pngcheck_3.0.2.bb
rename to meta-oe/recipes-support/pngcheck/pngcheck_3.0.3.bb
index 69eeb204f8..9542c6b1a8 100644
--- a/meta-oe/recipes-support/pngcheck/pngcheck_3.0.2.bb
+++ b/meta-oe/recipes-support/pngcheck/pngcheck_3.0.3.bb
@@ -4,16 +4,16 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://gpl/COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 DEPENDS = "zlib libpng"
 
-SRC_URI = "${SOURCEFORGE_MIRROR}/project/png-mng/${BPN}/${PV}/${BPN}-${PV}.tar.gz \
+SRC_URI = "http://www.libpng.org/pub/png/src/${BPN}-${PV}.tar.gz \
            file://10-pngsplit-format-strings.patch \
            file://0001-png-fix-IDAT-windowsize-Fix-format-string-errors-in-.patch \
            file://0001-make-Respect-variables-from-environement.patch \
            "
 
-SRC_URI[sha256sum] = "0d7e262f24116fddf2847a8ceb5c92d9f5f26efb42e9fff63ec2bb7676131ca7"
+SRC_URI[sha256sum] = "c36a4491634af751f7798ea421321642f9590faa032eccb0dd5fb4533609dee6"
 
-UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/png-mng/files/pngcheck/"
-UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_URI = "http://www.libpng.org/pub/png/apps/pngcheck.html"
+UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
 
 CFLAGS += "-DUSE_ZLIB"
 
