Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4799.1798097489290571149
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jDIpfVSO;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so3184159c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097489; x=1798702289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eQRzqBlxtjIpm9eUlIEh+X3hnt3lH9AoRMuwB7x6Q5o=;
        b=jDIpfVSO7yGG19lQq/SGWss5iBv6kjBqRSbGkwl1fYFdGTolBYqxhajyCF8F6HFxPY
         p5LERpAFTMb8UH5TaIGJrYLZwIhkeMlTzxqC5ncpYxRYpSc4zqguFzHBEEOPeQvYE05+
         Cb8QzQoUiSTgriFCTc/F201sorX5N5haMTtdwLT6k+HHWybGK0IpSzzp3tlfqyYuXYTP
         uuTbVqyvU8FiAcYKWG/ml1zUtUrsv4yToT3Ml1Zl1QE6u61iykmFu3FHwHharqXDFYx6
         U55yaBwUcnp33w99gtx5pjJandIKZpQBvmbT2O+UaqgISDHcUAONQUhBsZXVZzmx2cPm
         Xwgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097489; x=1798702289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eQRzqBlxtjIpm9eUlIEh+X3hnt3lH9AoRMuwB7x6Q5o=;
        b=B8x9OCmJ1Gsmi7gtYVfNe3E32fOs5UMgPJ7aPYbj007NrRCHeyEdNumXj5CU9Auuth
         hgyCWdBYQCiUwUnicfIyvDyKyWk00lHapLgU1FTWTLaRt/s6Ohtjt4g8yGRaITqveKv2
         UNVLjS6y4Tu9NKoOWWKHjA5Brb8+OI6QD1UG6MJEhBZeAQ2tWtYt9FfyAo2lpDFwZ9m2
         5XWxYhNqUG0nZSSw45+gZJiXvURu6GvunmwfxTN11sBrEbn9wSqxz3HOBKJn0Mqmfrol
         MRWlxjNmPr4bz9LNhLiCTIm1a5cV/2PTezAt4RGFEngsQ2CpEjoEZGEllpBqHMs4yrMt
         yrJA==
X-Gm-Message-State: AB4q+uGBXTnrhhK5ur0j9uMHebkORNmRsj/v7PbamXxWoROAk5JEGPU/
	oK8XieDGsUxBh/N3zPzePVu8FOgTJBFxat52xZiI8tj9YIppd6Mj6YwTvpyVrEIknhe8oJ2F
X-Gm-Gg: AZFdTZead4HBCmB8TM9a3VZlieFoGkrOzHUUUSzBp5sCusR982nacArOq1g6rWUhkYg
	PFUQm8yWCIK7GuWINNWyU+COGFeti08RjThSKp06A+VElRrdUwSHaoqOTGM9oV5P8pFjOogWZ1l
	T4upiEbBdJh6CCtjQQqlpBXjDWpKa5oBd0cM0+F2VKTQRJeyEpuG0TTyEJrytmAoqsrrMwPjM1k
	NZfx78DUoO7M+wrvaA+SSIu1Ga6zY+z4kv3Bp4dsDiKGSmU7CayMkejzilEVY7Fdzol1AOqKszd
	6tZmmjIrqaNJh+rmRCIEmaMmMGgDynTlM61IEcsvir2pvpDumKp6kIFp/ZEZizE7daq/nUnfeYr
	QnX8OppbxB/gL/FF9ocbE7nGCUyZ0w+bEt95YV9UITIFBTfT4APSGWgHD34k/Oo0Jygoh3OMo5b
	SyifXlOdwCoCim1JetMI1i2YSF0r0mhRljeSbVanqt5G6pENFMOXK508wdIBEnquwPBTY5vX+CH
	L231FTTDRhHBNG9HRbSpc54hB2M5hI3AeEUx0yBUMmT2kgRO3dKU2WSad5RLLgPdnk/R/qJyjXZ
	CGF45xL+lphvR3PcW5Hmj/VzE/RemTwwzPrTUYmIBo14xzgPJ1MjLyzBxx0cTCdL/VzXsgHDZ1N
	QUhHI7DCXDJKt7A+NSjHKx3rpj2GEE4cNdj+GEjw/Wq+i8RMyvqtiLW6OmJUd/gI5MHaCs007Vb
	XiCyNkh9kTpD8gIlD8W0V2tXar+1N3p4jo0XSDQa57BhSm5rd8WFSbn/eRT0Syi9UZ4k02Www0J
	O+ERTw0UuEgtU57ITPHcmLd48V5lgdgSYNZW734qx8MXLymBrgk7+kvRTUE+4qlKH3yQsErnZ+/
	A+HDUduArZU7U1VwJy6h0bZ7iVs=
X-Received: by 2002:a05:701a:6991:10b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c9b6883ef8mr7520778c88.9.1798097488427;
        Wed, 23 Dec 2026 23:31:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 02/17] gsoap: Upgrade 2.8.148 -> 2.8.149
Date: Wed, 23 Dec 2026 23:31:07 -0800
Message-ID: <20261224073122.706848-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134990
Content-Type: text/plain; charset="utf-8"

- soap_string_in keeps the initial XML tag and attributes in the
  look-aside buffer; soap_wstring_in now reuses it
- soapcpp2-generated code no longer triggers "misleading indentation"
  warnings
- Minor performance and usability improvements

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gsoap/{gsoap_2.8.148.bb => gsoap_2.8.149.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/gsoap/{gsoap_2.8.148.bb => gsoap_2.8.149.bb} (94%)

diff --git a/meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb b/meta-oe/recipes-support/gsoap/gsoap_2.8.149.bb
similarity index 94%
rename from meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb
rename to meta-oe/recipes-support/gsoap/gsoap_2.8.149.bb
index 2a9cc3d8a0..a359e2d2a7 100644
--- a/meta-oe/recipes-support/gsoap/gsoap_2.8.148.bb
+++ b/meta-oe/recipes-support/gsoap/gsoap_2.8.149.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7eaf5d4df67c0db38549ba3c714a37d6 \
 
 SRC_URI = "https://prdownloads.sourceforge.net/${BPN}2/${BPN}_${PV}.zip \
            file://0001-Provide-strtod_l-signature-on-non-glibc-linux-musl-s.patch"
-SRC_URI[sha256sum] = "c3e1ff43df91f2d3915706fa6d756013010d854a751dc80f7f91719ee1e47526"
+SRC_URI[sha256sum] = "72ed7d98d0b61a8e64705115cbe4da26d1a2d5358cc65b68f7d9ca40fb88bf0f"
 
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/${BPN}2/files/"
 UPSTREAM_CHECK_REGEX = "${BPN}_(?P<pver>\d+(\.\d+)+)\.zip"
