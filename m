Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28560.1796028454867102500
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ReQZ/fiV;
 spf=pass (domain: gmail.com, ip: 209.85.210.177, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5232514b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028454; x=1796633254; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eF7fWAllmo4Ic6tf0Wxh2pcGy/dyxCFWcGisaq704/c=;
        b=ReQZ/fiVUsdh72KWvdpVtfzgdRXu3QTVri7QSegFuoPbXiSokNV7t2msotq7h1APnR
         CtLRiSeAbZH1tIoXFjrZ917+vrBsfkSpp2IvPjHM5FxwwtGRUQYIPa+Wr4mapya84XDO
         SxC0K41svtrwV6JJMCK+VXu0TTDdP+wT1ea1NewQfUaHnJaH6jQ1V6wnHrqTTNJMceeM
         a4mtBxPyJxKCqaUYpgUBNJTLpabE9Mkf9/nHAIflvHUhp2I4kH6YBrclYVltuLsDjHRP
         IcnYISsPT/Gj2F5DEi18ieq3Fa42oQkiI8MK642bv4eAInfVYvfOeIDWqAWLIBTQDiuj
         oJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028454; x=1796633254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eF7fWAllmo4Ic6tf0Wxh2pcGy/dyxCFWcGisaq704/c=;
        b=mLIrBTGS24e438+3zkcSciPwYxSp6r70lkXO+yc9QPGB9NvV8Wz/w7EeHLlOOUDiFJ
         VAcppCizbR8x/UzoEBZB2iIiPqHZq79+9u2zAkIMVfyBxmcGg8XKpkzGWupNOkCrloX0
         KJaTfdve0ns/hrKT5bm2FTVp41o2oaPoCIdE7uKY0zdFDWWFLn/EbRdkRdLt6uzBgfnr
         NUDv8B2/yr0KRNcioyDmdeHXoigwM+rj7rcWAbaoODej8Xy+Rfx1rr2GOEfEBdV8T/eL
         YjQYWS6t2f1LVvxwCQjEpYqoQ/5GqNG0r1uKHMp69ZgS5dbuorUvjW1dnF5embSYAaSP
         hBog==
X-Gm-Message-State: APuU4Z/2f3qUnwFtA7YooGOFCn092onWkFZAlJmmpNKhyvxncDpazrsW
	tS9uQYJiCQJIt/yLV8Tf280Yn3rU8FUzHme8jk4R4p/495TrBa4omi+6cUceUfNU
X-Gm-Gg: AZFdTZcbBG9bcth7qsT6SxKts19ZYE5XKKKt9sQghEyu8RHg0/sQ8zAs6U1L/hpxnpI
	n5YbhDwB5ac6XVqcENR3c6YiYUAs7gE9yDmHrv4W/SvDgRYxzNqrbO+jD8vaDYcYvJq22H4eTuj
	7AMLNUDXPROmCJ8st6Ro9KAKfg4F2ffYK65hTiUiYoG5OrK+fSSn3dzsV+QZNgY72lcF4CS5pvS
	imDHvpoiAHE8ZURKac2xiT32xRu58pj+9nJ2axOXyJzJbakUbEagxx00Ty7aAKSST8G0nt+F+op
	GwAhb/41pMdVIGJVD/4Zu3v80BSls/iEELXjvh6XeqyHMbvdmwDmJtuFxSlOUOy/h4hb9eGUkYl
	+AacrGkVacd1JVJ7Mx/+y5emnFRXoXD+lwqoBoxteikXZuTVON7gJ3MI1B6OY9wL849qh5EIWgZ
	NTSrKSIeCpaFz6mai4X3sAlT48/AfYmVlRmOND/8VWrAxd0aWxs+HBX6LzNCxYO6wPDKJR9wPmN
	6pRlROZjzTr1Q/MTs3AEfVpueeqgqeKm2zOdM5dCPtZQK6jDv6QionvMFIaKX9IXQuc7+kGk+P+
	CQ6k+wWGKCEcY3t6umBVSVxDI+TNeL/2pHTeEBDq0F9RtKGNwIsJq5cuEOx8PQ0KmI9Uy27s2Yw
	BqyaCxwpzRAOC2UnJ0u280stWl+Mm/iE5pdm4bRoHb5djWVetjji06mceXPoiPTgcYdHuT+VfRb
	0u2kmYKuE57/e9WgZYNuVUJclcX79mtDgo+NCqK0LtYaBIPnL72HzqH4V2J0hHe0LHNMgd8X+IZ
	TmN6VyYyMl0ZPSHC8ho5VHpWxpl5QAwQ9npgVWT7eGSRnAxIYNgmVctWJmsuM5sJfWFjDvYnSJE
	HBBW
X-Received: by 2002:a05:6a00:1911:b0:881:158b:ea8c with SMTP id d2e1a72fcca58-8c87bfa7787mr33492683b3a.26.1796028454051;
        Mon, 30 Nov 2026 00:47:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 47/72] magic-enum: Upgrade 0.9.8 -> 0.10.0
Date: Mon, 30 Nov 2026 00:46:18 -0800
Message-ID: <20261130084643.1500716-48-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133484
Content-Type: text/plain; charset="utf-8"

Breaking changes (see doc/migration.md upstream):
- Requires C++17, GCC 9, Clang 9 and CMake 3.22.
- Enums with ADL operator| and operator& returning the enum are
  reflected as flags automatically (MAGIC_ENUM_NO_AUTO_IS_FLAGS opts out),
  and flags include a named zero.
- C++26 standard reflection is used when available.
- Integer lookups reject values outside the underlying type.
- magic_enum.hpp no longer provides the bitwise operators; include
  magic_enum_bitwise_operators.hpp.

Adds an optional C++20 module target. The install now also puts LICENSE
in ${datadir}/magic_enum next to package.xml; ship it in ${PN}-dev.

License-Update: copyright years updated to 2019 - 2026

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../magic-enum/{magic-enum_0.9.8.bb =3D> magic-enum_0.10.0.bb} | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-extended/magic-enum/{magic-enum_0.9.8.bb =3D> magic=
-enum_0.10.0.bb} (87%)

diff --git a/meta-oe/recipes-extended/magic-enum/magic-enum_0.9.8.bb b/meta=
-oe/recipes-extended/magic-enum/magic-enum_0.10.0.bb
similarity index 87%
rename from meta-oe/recipes-extended/magic-enum/magic-enum_0.9.8.bb
rename to meta-oe/recipes-extended/magic-enum/magic-enum_0.10.0.bb
index fa608bdffb..bcd4064c05 100644
--- a/meta-oe/recipes-extended/magic-enum/magic-enum_0.9.8.bb
+++ b/meta-oe/recipes-extended/magic-enum/magic-enum_0.10.0.bb
@@ -9,14 +9,14 @@ BUGTRACKER =3D "https://github.com/Neargye/magic_enum/iss=
ues"
 HOMEPAGE =3D "https://github.com/Neargye/magic_enum"
=20
 LICENSE =3D "MIT"
-LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D7e7717cf723eb72f57e80fdb651cb31=
8"
+LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D4469d371e1d5d751c951131f736253c=
3"
=20
 SRC_URI =3D " \
     git://github.com/Neargye/magic_enum.git;protocol=3Dhttps;branch=3Dmast=
er \
     file://run-ptest \
 "
=20
-SRCREV =3D "1384769c66bd16ec9bb1353f45fe8ec8ccc12dbd"
+SRCREV =3D "8b69251a96d755dc9364fdf31c0f4056efdad365"
=20
 inherit cmake ptest
=20
@@ -31,6 +31,7 @@ do_install_ptest () {
=20
 # Add catkin and colcon (ROS build system) support
 FILES:${PN}-dev +=3D "\
+    ${datadir}/magic_enum/LICENSE \
     ${datadir}/magic_enum/package.xml \
 "
=20
