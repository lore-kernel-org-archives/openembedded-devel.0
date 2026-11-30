Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28558.1796028452940337165
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VdlCvf8B;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a070781f63so4753695b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028452; x=1796633252; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeyLYuAKmGtGr79GW8sa39uiiGX3vYyYLTlvGdtBypc=;
        b=VdlCvf8B/OTaYC8buF48A6bpEYrRczdfscv2yd+16ra7v2gcE5+fnBL94GY57Ubd2Z
         4nW3aXLchJ5j6lRqryPdxX0jAJSN8SZXPYeWvaMaTIwN1lPuopaGCI+1WtbxC33kxiDj
         pBZkOIReyh3xWcdOqmX005/UkLWmAhwaMQZZcaYJZ955PsJYYt89BXt+Q33ovOUhKQcX
         1xBQZRIjSYltjvFvTDXLAlPXmmmz3GM1CkutX7V7RcByMIEog7vnpLRUgatqOnEorflL
         sNDmgevKKtQe8/DOerIxVF9PQwv6qTXG03ZvmvnZuJGXZv6pjf8w5R2zxBfID5Cj9rMK
         v6VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028452; x=1796633252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeyLYuAKmGtGr79GW8sa39uiiGX3vYyYLTlvGdtBypc=;
        b=q0XMTV5Ubg6t2Cq8Dc/a0NLhQWAOtcG3b+RT9tSRulKNu6KfCaGtq1kDB6PelMOcTR
         Dl8hOC8P5BrU/oqQu/X/xNrSS/NhdaSHsSGUmeD+kZJZHOUj+cqB/Z43ligmTpQZrFxI
         //9P893kkpKs5lck20gJrgDARR204B67CsXUgDOqKe9xiKk43dfyJc+gpnqsEKPW1xQi
         yAFs4kCtWK9HMk3BSZxaEPCDl8l2esBbZTrlGmcCnxWV+ACuk5ZQCSshY4PqGa2J1TOP
         jRs7tdTpXravtnSb5WpuV4bt2Mq+Mw2jb+kg844nQHHwlalsryVwyW1d4NkE32l3zAE6
         cXUg==
X-Gm-Message-State: APuU4Z+IAwdUa/5RzjAc4xHKdTLJVhxF8PxGBzJGxQN4jx81Cy1CJZhE
	eSDkJF1G2jGcX2Y/8RQFTZ2TA+Mg7Ya7BR+puJm0+j5hz0YG4Jg4CyoYE2323tmy
X-Gm-Gg: AZFdTZcXAENRvpVxImLKWBi5CkNoSxecFi/spLfdHeDQ2sLxaCSQwIKJ22FdC2G9UHx
	gRI3EcuXFSDuKEcZPAcW3oz0quM3VGgTZvkuoJHFqMeBgcCHfGq1G5jNJ9tfDH+wuDXohfBLRCL
	8YD2tr6P9YNPYl+XVFQDVlZKw/JfDreri9Boyy3rwYEExL3zLlBa7uperBGjYGnSe6Tnx/Wq58L
	LDzN2sF32XE1dbUYl+OFaikFfyp9TueqSsAIGQzkbWbokdplwbCyHJEWJIle7SBLx4WeuEbp+g4
	E3uS6OKv31AS9lbdf4R4fmVje62yuUY4rSTC0md5Bgr6HV6bYvKdcg1S/TjY8HPjHUoHcknaSun
	qkWiprm5arxMLr0olORXpI+gRpvYh97nLTeqM2k45z4I8UQ/tGl13ezsMyWGri3rGhfCSA2DaIT
	jfx5H1NiOCUw0HQg8D6TTbrYxwzKaxH3IaWE658p5BQVBh0MiYQBdsib79kabGsA9wMs1Ag0O4Y
	QSs7+aA/7CUlYpDOmR3jweK+ywSMhvUsMiTqIbaYRkc47U731tH27IFBeI2lQ6KELf2r0OdNogB
	LxyS1FMmnvHAanq+N7oSwPpdVnKAtPdNIH1Sk6QyejBtbf1oRlKw7sp/HewSRFXeBx6aQxH0Q1W
	Lza9V8r/BZtkNt1svaVi6vUEvQR8dBrDr4FGtuY1mspLatnr2ggwl8YRNodcS4Z/2zL+n1azSo/
	My2P0NVP94NBHzkH5eLX9AopSC2vKklziN6se7WZh729gSTnYUIONXQVU/vQwoZnEqGk98ek/7B
	vitJX+NZWyfjI367nJ8s/Q8TZ7+nRdrl8JygVQsK2jyz1z+SJ1IaMvgsdBOi18UEFiWCTGJaARk
	mwFC
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33618091b3a.10.1796028452285;
        Mon, 30 Nov 2026 00:47:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 45/72] fastfetch: Upgrade 2.71.0 -> 2.72.0
Date: Mon, 30 Nov 2026 00:46:16 -0800
Message-ID: <20261130084643.1500716-46-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133482
Content-Type: text/plain; charset="utf-8"

- Opt-in NVMe drive health in the PhysicalDisk module (udisks2 on Linux),
  with new {health}, {percent-used}, {available-spare} and
  {critical-warning} format arguments.
- Unprivileged DMI memory slot detection on Linux through the udev DMI
  database, falling back to SMBIOS as root.
- DragonFly BSD support is deprecated.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fastfetch/{fastfetch_2.71.0.bb =3D> fastfetch_2.72.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.71.0.bb =3D> fastfet=
ch_2.72.0.bb} (98%)

diff --git a/meta-oe/recipes-support/fastfetch/fastfetch_2.71.0.bb b/meta-o=
e/recipes-support/fastfetch/fastfetch_2.72.0.bb
similarity index 98%
rename from meta-oe/recipes-support/fastfetch/fastfetch_2.71.0.bb
rename to meta-oe/recipes-support/fastfetch/fastfetch_2.72.0.bb
index 359736e7c0..63cbf479d1 100644
--- a/meta-oe/recipes-support/fastfetch/fastfetch_2.71.0.bb
+++ b/meta-oe/recipes-support/fastfetch/fastfetch_2.72.0.bb
@@ -15,7 +15,7 @@ SRC_URI =3D "git://github.com/fastfetch-cli/fastfetch.git=
;protocol=3Dhttps;branch=3Dma
            file://0002-users-Map-endutxent-to-endutent-when-utmpx.h-is-una=
v.patch \
            file://0003-CMake-links-libxcb-and-libX11-explicitly-when-not-u=
s.patch \
            "
-SRCREV =3D "8c9d9c0449dd515e0088c4a60a38d2dc40c5ccd0"
+SRCREV =3D "27b8f8bb21f19241b7b68f79af49f35ad61f4edc"
=20
 inherit cmake pkgconfig
=20
