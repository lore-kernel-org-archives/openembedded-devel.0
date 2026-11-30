Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28739.1796028452055542657
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lV1TEu4I;
 spf=pass (domain: gmail.com, ip: 209.85.210.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3959316b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028451; x=1796633251; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FdINJteRiGa5IJJdsEaKuKCrW0vybNXUTsloi9hBkJQ=;
        b=lV1TEu4Iy3gF+F1Z8PiytiwsLcdaTKVkJMI1rzcwyjcsMc5pdNn2OfWSlhHYs577z0
         QQGJnr0ttEvxrtk/UoconRrgt+rXbuL/tdLpvn1SMYx0OOnOxiYv1PhzVCFkErcSoFvS
         8rAKdtEVyp6skQ7COMpeNDAKrQqNPPzunu55XqAyYBxFKrrfgoV4iDCxj1pLuHlECmQd
         RsEUwiKWldbW3ScZXRZsjgdvAxKRyzLZ/tQQuS06bldEZfW1lYma7HtUR/FSEkpNICL7
         bsLqX2L8AGuGgvqf2rWieTe4PWJn46YYHjvW8phAjC2aEdyLtLR5vJbsItFcWjCrPW/J
         Vypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028451; x=1796633251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FdINJteRiGa5IJJdsEaKuKCrW0vybNXUTsloi9hBkJQ=;
        b=vlBnrfSeGf64+GTAEkDP8nljlVn/CwuNWUyNBkt6u8H11Uo6LGrUscjTEnXKoG75k9
         lNs2Hky1cTf9bTtJYPCbgEcxh6IL4cf2moIbz7VZQt8lopTmPMMhygT0vL4hqlsrmMXo
         nNbL3TqyQ/wsCUbOkvpx8X+OrMK1HK9btzk4UuPW/bX9Icw+yduv+VhG37DSYW2KW2Ri
         2sQmhM6EX9pa2BojEKmEkoFyvYtd8bkGblMx6Rd6vFUZVPryHr7ZG6uj34ptXBXV3xir
         ObNIQiF2USrG8VxfPuGXvWlvr26T2rxv6Xgc+GGfgOj4oFfK/zckHNW8cr+EibixXfCY
         +R2w==
X-Gm-Message-State: APuU4Z9Sk78fmimzUnaIWa3Yj0/6zi+BMh0xx+5b0FWeVug8IPD7pO95
	Hvn+JA+2uuRGU/EWZdvFx41GMxoTtfpoMH9rNu8JTsdIu2J7oBbIgeIOdLWMAhaS
X-Gm-Gg: AZFdTZdEuOt5qLcTqof2m8wfD4cWxFEJWNn+SpW0aUXyrzv0DimfkFQBwsWbUarCClK
	9PFQKrkpTU2Ysu2Gby0sMFB4l89UUxhfDK+bHYL3Z+mGgtLeECIauOnaHLpINQ558frOhSVd3QN
	wUNsRxsXiPJKQHK0WBvFqwSEQ0Tdpc+HpM1NW4duEaR5kQ141EcIxpwqMOkjxFQ5Rf7Qq/GEZor
	SzskJrVCwrvrDt4Tb6IUs3xCI9LPPfg+JqN3Q9x3Fj/dBLI2bV02a9CNv3dFqpV3IwzGSMV7vrL
	G6afEwExFJF+sFHtwNSD/owvGN5TiIRab2qODoh2q/bGlhTC06VKmIemT1w0ORITeCzNk4d7a51
	8t40Q1FwUa/XCWybdekFjMv9J0H2z0HnBNTaMgE6fKuFXyHrc3vmnZ4yYcqtmatV54geDZYxO2+
	ohXMsHDnAHMMO9ZupdBU6G4P/ZCjXHacoCO8wzMxtNYNfucocB82pXOM9JnrDbgh3C5rzuqN8Cm
	/R75besfWOXnyWMrY9M+pPj9wR/ahpDJoXBQEfoVgkeEqWUskP/B56mep0x3WN1fTbXkcuCFT3T
	796Xhjn6hLY+Sc2/zWSIKV6dh7gXziI4/26BKelVf42xm0XoRuN4QQJbtLM3ND+kG98uERxTh+h
	YcyhWVkDrOgM+ZLkrePcFysv1FsOSHr0rC7EExF/v9+1c2C4DNv6xpuHNRZ82J9bn3MGZ3S+Eku
	orLNMxuo1+9BU1jsVTGe4Ot75UWlk0O42XQ/+Tk7aMhdnP/urUdkXsyquEp78YcVmMv2b5zkjm2
	XLVik7tMbf6de+mC8L8fYuykApN2xbAnMo1nM7vg/Y0i8uO1y0unfCMb8A/knVZcgsCOqS7TOMa
	Bg8d
X-Received: by 2002:a05:6a00:18a0:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8c87cc45db1mr29937676b3a.40.1796028451365;
        Mon, 30 Nov 2026 00:47:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 44/72] ttf-sazanami: Upgrade to 20061016
Date: Mon, 30 Nov 2026 00:46:15 -0800
Message-ID: <20261130084643.1500716-45-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133481
Content-Type: text/plain; charset="utf-8"

The final Sazanami snapshot, which also ships the license notes of the
fonts it is derived from under doc/. The README that carries the
redistribution terms is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{ttf-sazanami_20040629.bb =3D> ttf-sazanami_20061016.bb}  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-sazanami_20040629.bb =3D> t=
tf-sazanami_20061016.bb} (86%)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb b/=
meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20061016.bb
similarity index 86%
rename from meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb
rename to meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20061016.bb
index fe0ade3d82..ce5768eeba 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20061016.bb
@@ -10,8 +10,8 @@ LIC_FILES_CHKSUM =3D "file://README;md5=3D97d739900be6e85=
2830f55aa3c07d4a0"
 RPROVIDES:ttf-sazanami-gothic =3D "virtual-japanese-font"
 RPROVIDES:ttf-sazanami-mincho =3D "virtual-japanese-font"
=20
-SRC_URI =3D "https://src.fedoraproject.org/repo/pkgs/sazanami-fonts/sazana=
mi-20040629.tar.bz2/ceef10579a75c92483171f3bd7f77df2/sazanami-20040629.tar.=
bz2"
-S =3D "${UNPACKDIR}/sazanami-20040629"
+SRC_URI =3D "https://src.fedoraproject.org/repo/pkgs/sazanami-fonts/sazana=
mi-${PV}.tar.bz2/b312f77829011547b19fc16956dc6f12/sazanami-${PV}.tar.bz2"
+S =3D "${UNPACKDIR}/sazanami-${PV}"
=20
 PACKAGES =3D "ttf-sazanami-gothic ttf-sazanami-mincho"
 FONT_PACKAGES =3D "ttf-sazanami-gothic ttf-sazanami-mincho"
@@ -30,4 +30,4 @@ do_install:append() {
     install -m 0644 ${S}/README ${D}${datadir}/doc/ttf-sazanami-mincho
 }
=20
-SRC_URI[sha256sum] =3D "3467ce2f70a9a3fbbf8d4d97355a2f334a6351baa672225140=
3637a8cbebf6b7"
+SRC_URI[sha256sum] =3D "31d738456b2b2ffd5ebe6eb97623db179f54db25ade4bc168b=
92cd86ae75994c"
