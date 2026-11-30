Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28536.1796028422670986035
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dCykoszX;
 spf=pass (domain: gmail.com, ip: 209.85.210.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3959163b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028422; x=1796633222; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxMIf5jF6bnOvE3PA7S7y+EdWsejIrA1pWnv5yLZpk0=;
        b=dCykoszXq+Xc/odNpmT14fFfyMpa1og6sNcN0skksy1xu5hroyDRYuVojD+gYyILko
         rhrfo9NRhg9AbfxKLY1E+MCZ05evEDS64/IOgPSVGeIzo5vgz4EyPRgfkkhRrJ+9VsYV
         ZE/TJyo3RER46JWPFVoKuAafdbEisnu66oC4ffvulXIixfm6uJVZr/67DSoCVnBSbLLS
         oPuBJaSOkdFn2MSsyCQ+OuX1pVo/V49M0wD13ocfvlh0ZzAg6WcXBiqIKs2k0U7Ispi9
         QIYdUHVZwgOkHLKG/pkIl3tGRq+FUX9CO31CyRRIOBY5aUt9iltGMtbRb1IugYd4Gc10
         9EOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028422; x=1796633222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxMIf5jF6bnOvE3PA7S7y+EdWsejIrA1pWnv5yLZpk0=;
        b=OS6VpCPU+2ZqAgNIBcmo2bYRSSzO0vUZkCK0QTY9ucrNJrTnDl+Xih0aw54r/c8DqB
         im1FI16mV2ClsLGL4LkXIIqzhGuDM+4guGWaDsy6GlC0B5j9NNfELScVTtC13Ox0DUOw
         4SGjCRfh1nZxp0r/nbEcJU1etPO5YG0avTAZpqDwxYcLgCvdUy1UKXuMksvWMgJTgf/o
         dHrIKAr99c0XoHaQVatCQ51uumEDiM2TAvIGPV64ZIvggJCYwTpMEgdbd2Cwe17DwqUs
         fIIoTd1lAQ3xdypy8tclE0VUDuFSSoI5IxcBZQke6AJoF0ywEXITQOGtSbxvzUrfw/20
         5Qlg==
X-Gm-Message-State: APuU4Z+NX5vGMJGlsqMJsfvat3iPrrvCJBUGSynIMbiXE8m4RQWBGHW+
	abxnZVYJIfKUp1k4HuP+dzRXvwEcjzC0lmVxpioIzAeJN3jc96wzZ3FXtKZEflOq
X-Gm-Gg: AZFdTZcvaHW3Md2nY2mmuXTW1vxVwrQB6FdhUFkkggenrPYCgx51Ci+xDz/PkrtzBay
	JubfKaHvc3wb8Ye9oxlLZ6aIb5cMygrl0JqXR6uP6a987/QtPxWW+B+k1OHxeywtKl2mVh1BZA0
	zUw0PFJMSWABOOPjIhp7awEWAvAmIfcWtxuX1z1JvqO0PGO+Fngu5kCnTqM3JuCT0/49qj33XSi
	x//vyn5Xt5O88bEc+8763TP6wYuDVDIlFVVlBHyiLHmYuERQYzNnTy/X78s1mVd7lYOz2cPGrMv
	z1Fru4iSe0IFM51APEzd0H4WJxWujvsosIqtqB0rCyblb8oFp/G/2edEAkOk+19Y1YhmlUGKlJL
	EDMJVzJx2BNpzzD4qZt/LkxuA4DW+NQeRwFMQDBsV8NiPXTGw3ZWk7A4OvlBZB/YUvAxMsTmW3U
	QrPHE/1YWO4i48kd6TBu4AEDcrHciGQGiEsJpfUMQGkI3gAY1BGkFhndiUyjhB9y2T+SJ4eMCOr
	l3yOOQ/sqbrUkY4KoPLYLVCaxwvsa9mrg0Azif1Zg1M4bXvX/DTSFyvCm9frOZK8jyjRbOeX7Wn
	ofsSUoRzVf1dTYLZWOLdASMPNNUynMF7l2qA/DTik5OFLJWMHeMCWACez76RQkQMWKqob5tYnI6
	uBVuKLelVQWrqP0AQ6S2V+y3cEj4cEpAz8uUT7+30thfdm30jSyAr6C1Xrwe8nEikif/qPoHOfn
	H8rQpX3S+/WK3QDLtm/Ia8sbsMtxeFjojYTpgCGcr58kU/czp1nTktK4Y4xMEj8FqN7RC6AlQi0
	If8qZyzokV6SVZOun9U7ryTJ19Mnq6YI8Bi5aXcHZY7xBKfbPsKEf/ZOWrUh26KnjiAzkFS+goS
	9sY+
X-Received: by 2002:a05:6a20:3ca2:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-4014a17aa7emr39831492637.7.1796028422015;
        Mon, 30 Nov 2026 00:47:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 15/72] libtsm: upgrade 4.8.0 -> 4.8.1
Date: Mon, 30 Nov 2026 00:45:46 -0800
Message-ID: <20261130084643.1500716-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133452
Content-Type: text/plain; charset="utf-8"

- Fix missing NULL checks, a missing SHL_EXPORT and an out-of-bounds
  read.
- vte: XTQMODKEYS is no longer interpreted as SGR 4 underline, and mouse
  tracking, motion and encoding modes are kept independent.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libtsm/{libtsm_4.8.0.bb =3D> libtsm_4.8.1.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/libtsm/{libtsm_4.8.0.bb =3D> libtsm_4.8.1.=
bb} (95%)

diff --git a/meta-oe/recipes-graphics/libtsm/libtsm_4.8.0.bb b/meta-oe/reci=
pes-graphics/libtsm/libtsm_4.8.1.bb
similarity index 95%
rename from meta-oe/recipes-graphics/libtsm/libtsm_4.8.0.bb
rename to meta-oe/recipes-graphics/libtsm/libtsm_4.8.1.bb
index 66f1a11a2b..d858e3657c 100644
--- a/meta-oe/recipes-graphics/libtsm/libtsm_4.8.0.bb
+++ b/meta-oe/recipes-graphics/libtsm/libtsm_4.8.1.bb
@@ -22,7 +22,7 @@ LIC_FILES_CHKSUM =3D "\
 DEPENDS =3D "xkeyboard-config"
=20
 SRC_URI =3D "git://github.com/kmscon/libtsm;protocol=3Dhttps;branch=3Dmain=
;tag=3Dv${PV}"
-SRCREV =3D "ef2365d0f9f1a370d721a82470d69c3646fe97f0"
+SRCREV =3D "88f335f02f8706054e3ac073f9e8629b079338ab"
=20
 inherit meson pkgconfig
=20
