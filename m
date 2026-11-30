Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28562.1796028458658838289
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wO/e2Swd;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7404999b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028458; x=1796633258; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWQWCpGmV/ATdrHSNUq5u+MKyX/ZaI7OAqbRwoWweVQ=;
        b=wO/e2Swd+M52oWiWZIuXjlYktB9tBlmQu4w6FdkS5dbsNNGDsL8OWLDG+L4EyCCUUi
         erupyNlJGC2H6QP5TzqZOz9jXrKc2g/CO6Z01Jzw9lkK3UdkEcX5onBXanQrSwMUbVeR
         dNhCeXYYOXbUIfU9q3xo+d4yGR179xI4F3FJ63+5/Mt5pa/pP+1E5HWiuKFEiAe+pDKG
         zYypam/QNSUv4W+nOIw1h75lpx/F6m6BGIpfTxCaA2tspeIAkTB7ynNAWVsA33I8S/Et
         Zkwq1h8JmdTM4287SFoYksE8z48juvrkMTGyCaV33W8t6PvnCude038MjileGZdRYNev
         8exg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028458; x=1796633258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWQWCpGmV/ATdrHSNUq5u+MKyX/ZaI7OAqbRwoWweVQ=;
        b=uSewzvN40VXfc8IGszom5Gr/WK3KnaKmt8CGtYKyrr5QIkeUHdON8UXXWCi6AdJPro
         DZT1yofRHUZeFGrY3Yg4bj+dfF9oo9kVGOHRYoXAwrAMW0i9uH1DZHVh8WEeKUnFjcyy
         W6kQQGjVN1+q8P3yvKwCkW2zKuVpP63+PEogTub6I7Nj36rgHyGJ27MNyEhEFugI+tEv
         hoHNeBgLIIfC+T7MwhB5Gs3B3VDiWBdrH77r8gtmYuQ+SuEkZqNnYC/aE1dykR0Z78ew
         5bvmfTHThITpYVc/v+guRujtNMyza/OZ6FLaBv+uXiSdvPbR1+STRaEKSIxYHMt9PNkF
         CQzQ==
X-Gm-Message-State: APuU4Z8r3lS5ZGM0A6IEMjMaG8zvihEpU1hga1wPyrlWbxa8dhp+p6AV
	sTBXugodUnzXXHBy6PrbzJi/DIdRujCs2+Nfk6m2b6WnOSNyh5EaXtBgUoG/8XYC
X-Gm-Gg: AZFdTZe8QyrTcp0CZcXQ3iAwjfgLNoB37Wc2JkT+anZ6kbwU569i7QMIVOkrz/naT4n
	EiayJS/97NI579AgWvGe8k/AHCeprq8Cr+2Pt/tN7DMCoiN9XOHAwY+cPed7fOJEP4sGaCZyjPv
	M1cbocdK+wwEWX94vngrXa2zy1JNHD5quW242wUvEjjFHroQ4V5eiG7YUSTwFUd8snxWRYnVTbQ
	FBf+vV07nUVKSH23kH59TzKjrHcixKy4XE6P7rzTF/81B71dwMnORxWkUCUh2OhBZhA37eqcIrF
	b8dsA9VpT6HYBvEy+giQTtA4tx3mwc+8IBW/ahPWmibluZljVClDOaEHsUzPrJ1fXEPCMm3BHNj
	a3SvPI2FUP3LZ0Ba92Ygib3UPDTi/P0otWyQmN197yvBNzhnu0fH0c1axkrHFoURmsJzKy0KeIJ
	d7SQZT0z75Mz0d3RMAt5zAX8aRAnNkXduuNyC+1NtejtcGSoAF66X8/fvcWZybrq9WTCWzhF6aD
	jalKS1JNOlR7xpVRTL9afUmiTvVV5qTLlYjZ9kuGzCY0q5YA92aAQ8bb6LUPbyxHevEjMeDPZnJ
	+U6rbzuMhzbAOnMGX65QleF7EBnTaS0qaw0ah5KNwEQPWPzTmVFE3mfTndn7baepwGj0fBO3Bfb
	3T2hE+9w/yftK9dDYnt55FYdqfQtTPPw5Z4kI4nWUw3yl1/Yci05G5iXuHK2jemSq2qvJQuuMJM
	WfwvLpmjryGmPhn6cjuWzJNStaFIO4kNrbrgUJ6QkWn42rduXp8XE49CPLkJY/bgYcCyp65DuEY
	g/CZJcN/bDrQI3cfOQKMt+oYXtbiIST1NHYO1hQfHM6eOQ2HGzmE9v2n1iuy5WCJYW6PB/AvPyP
	kcgs
X-Received: by 2002:a05:6a00:f8e:b0:893:8a6:3801 with SMTP id d2e1a72fcca58-8c87bdb76cbmr30945539b3a.24.1796028457995;
        Mon, 30 Nov 2026 00:47:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 51/72] include-what-you-use: Upgrade 0.26 -> 0.27
Date: Mon, 30 Nov 2026 00:46:22 -0800
Message-ID: <20261130084643.1500716-52-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133488
Content-Type: text/plain; charset="utf-8"

The release for Clang 23, which matches oe-core's LLVM 23; it is on the
clang_23 branch.

- Better printing of forward declarations and analysis of template
  types, and fixes for several crashes on valid input.
- Mapping generators for Clang builtin and intrinsics headers, and <c*>
  headers preferred for C library symbols in C++ mode.
- fix_includes gains --always_first_include.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...lude-what-you-use_0.26.bb =3D> include-what-you-use_0.27.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-devtools/include-what-you-use/{include-what-you-use=
_0.26.bb =3D> include-what-you-use_0.27.bb} (89%)

diff --git a/meta-oe/recipes-devtools/include-what-you-use/include-what-you=
-use_0.26.bb b/meta-oe/recipes-devtools/include-what-you-use/include-what-y=
ou-use_0.27.bb
similarity index 89%
rename from meta-oe/recipes-devtools/include-what-you-use/include-what-you-=
use_0.26.bb
rename to meta-oe/recipes-devtools/include-what-you-use/include-what-you-us=
e_0.27.bb
index dbcebabfeb..61e2332990 100644
--- a/meta-oe/recipes-devtools/include-what-you-use/include-what-you-use_0.=
26.bb
+++ b/meta-oe/recipes-devtools/include-what-you-use/include-what-you-use_0.=
27.bb
@@ -10,8 +10,8 @@ LIC_FILES_CHKSUM =3D "file://LICENSE.TXT;md5=3D3bb66a1453=
4286912cd6f26649b5c60a \
=20
 DEPENDS =3D "clang"
=20
-SRCREV =3D "01a091d16b3dedb808db21f32ed3e761737a3691"
-SRC_URI =3D "git://github.com/include-what-you-use/include-what-you-use.gi=
t;protocol=3Dhttps;branch=3Dclang_22;tag=3D${PV}"
+SRCREV =3D "c9cbc836a1af631610266c53cf1671b1671a0fdc"
+SRC_URI =3D "git://github.com/include-what-you-use/include-what-you-use.gi=
t;protocol=3Dhttps;branch=3Dclang_23;tag=3D${PV}"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+\.\d+)$"
=20
 inherit cmake python3native
