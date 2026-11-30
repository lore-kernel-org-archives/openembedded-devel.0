Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28541.1796028429040686889
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UOTdLBF3;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8086167b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028428; x=1796633228; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5btwhbqd8cU7AxB9a3menIIQrAB8OFyQzDVPvVGcYo=;
        b=UOTdLBF37BXPqkA8AcKenLHPyRWoRsDUwbhd3McRr/QkHfA70H1p1Cyr30TKtxC2HT
         2jeWIwpLhGwmU1UT/cPfW6EhIPntcneVRj95xYHwV0oLYxrV8dH7awJkbt2dcnsjG0IP
         7HLYe/dBd0PRXO0RlpONawQHHL1gyxUjyc5FPyUgAdYkmtBZ9RtYbkl6XIfcRYIpgNpM
         Z6pT5cAYXfdaUez3JDa3y3CRUIFbJZArYdihGlBUz7XT5+rMGZALZY9g0qWTZMFVy7I/
         HAK39N4gF8dzGuk5kiqKTAbLZmGJp+qbkiH+w1gdniBbKy/KqibvAXceEZ3c+Eln8rz6
         XZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028428; x=1796633228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5btwhbqd8cU7AxB9a3menIIQrAB8OFyQzDVPvVGcYo=;
        b=suj7KfAY02LbqXwdcElXF5USyenrhEbWJptvk9lnukt5bhIQnUgASNj7JyOjVSG/Qp
         bGh/QckfL6KT2wcnyKA6hap+fNCSV/gwq+7s85lJ4PtMTj6KQl9V7G9rRLzRh3hG/lJa
         dMuVZBhc47GTWgiSHAGw/etmexXsToJdgaTJAj6SBWyBYdZKVl5/HdcfVhqdD/FC5E0D
         4K1UTpkw1cIUmKmUk8nXbrMD6B/abNJo0hltM8t7zVv1cIDCPIkWtNJAI+16dFIAb6gk
         3D1ZZvLF2N53fg7MsvoJ6gTm7yR8wXY1GzjvAPNW5SIA/CZerS16++zjNqqOZpr0Ps/+
         vd1Q==
X-Gm-Message-State: APuU4Z/L0yHfvovh2IdbumM2YBGMWouuOEdMCX++DOpNKlbhlGm+T/W+
	o6Y4wtK8+NjLu68hn6Ehxr1XOflY3vG49msmR3pTDQZmODQ03b9XKRaCdGOan33x
X-Gm-Gg: AZFdTZft80lwHu5+OoQvaEKrrP7oK8b7wDSPzy2Hh1wFufQdZn/zAUmys6xDorKMT8z
	//r9eOk6NeSkAwevB13G0TvqEjEeAkhkopZpcJLBlJyUj4Pn784pPlvttoYKlF11C4Lwx3AAHTa
	5WsApPJ6DnV6gqiA1bNs7d8L2+29CRp4CxRTC/pIk9pJvHWWrQaddg+raHm0Uuxm0r7oS20sFzr
	kuXHGfYbL2L7PGZmgaoFLKaj5hDu7qbGF8eOxis1UZfmxX2/SXemBNyXhBBLg++Qz0fXlk/pk6s
	j+RUHL99HcyOUtrEHm38y2Uv4NxjZzxYmgMjMxf4RLseAoOiwqj6f5+s31sGQWbcjtqMlC+RUjb
	uEusgkcGCMOmDRTFmYNgcs/ZZFdgW1HZdSYOxJMUEQIxvspOdyoJE8Nt1za6Xr7LMMaNwi7ZobF
	2C8Xtlwpx50PZxukg9QCTw0lfjX5ojtKRh6ABlJ9izoAMhH9j45Zt2CtgO7Yc1hSAtjdPYSP9u1
	9mgP5Rhtom8KQ2ztRxRzOG7n1XR/ssbVMGQ4D8Kf5TstWN7NtsY7TOQQQHLvvJ7Hfsj9Hd4qllt
	X9C4RlrpjN9cxtzV507UqMGLzFWECH0OnqOjAAQz/XUZ0j4yempJGR43rvdergVu5RMxupF5gBI
	XEePxE/cOy+oVdGK0iIJwUMZbsAgFo94ZJg/1XzRZ73LpkKpg4DC6jCTHqlM/JuQzfWxKpDRmeO
	ino/MNmCZ2Of73GB1unYS8zBpg1rq+A2WPHWJ/FbZoArb1dq5PA0sGpQkze1Qjd8yWpFLhW+0hV
	EKIegZ48peq1ZmFGL7jzLGp0aVJjamUW1iLWLKx/IhG1+daZ4N11bxxErMrYo3k4ucQoHsGDRYU
	SY2T
X-Received: by 2002:a05:6a20:9f86:b0:400:12de:2928 with SMTP id adf61e73a8af0-4014da61800mr36077219637.58.1796028428341;
        Mon, 30 Nov 2026 00:47:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 22/72] lemon: upgrade 3.53.4 -> 3.54.1
Date: Mon, 30 Nov 2026 00:45:53 -0800
Message-ID: <20261130084643.1500716-23-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133459
Content-Type: text/plain; charset="utf-8"

Follow sqlite3 3.54.1 in oe-core; lemon is built from the sqlite
sources. The release is on the branch-3.54 branch.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../lemon/{lemon_3.53.4.bb =3D> lemon_3.54.1.bb}                | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-devtools/lemon/{lemon_3.53.4.bb =3D> lemon_3.54.1.b=
b} (90%)

diff --git a/meta-oe/recipes-devtools/lemon/lemon_3.53.4.bb b/meta-oe/recip=
es-devtools/lemon/lemon_3.54.1.bb
similarity index 90%
rename from meta-oe/recipes-devtools/lemon/lemon_3.53.4.bb
rename to meta-oe/recipes-devtools/lemon/lemon_3.54.1.bb
index 6906462283..2ef081de69 100644
--- a/meta-oe/recipes-devtools/lemon/lemon_3.53.4.bb
+++ b/meta-oe/recipes-devtools/lemon/lemon_3.54.1.bb
@@ -5,10 +5,10 @@ SECTION =3D "devel"
=20
 LIC_FILES_CHKSUM =3D "file://tool/lemon.c;endline=3D8;md5=3Dc7551a78fa3fde=
cd96d1ad6761d205ee"
=20
-SRC_URI =3D "git://github.com/sqlite/sqlite;protocol=3Dhttps;branch=3Dbran=
ch-3.53"
+SRC_URI =3D "git://github.com/sqlite/sqlite;protocol=3Dhttps;branch=3Dbran=
ch-3.54"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^version-(?P<pver>\d+(\.\d+)+)$"
=20
-SRCREV =3D "b09c88c14082339b66c7b7158d609a771e64ca69"
+SRCREV =3D "57520227c95396ce39ba6ecaac8d475b78dd3964"
=20
=20
 do_compile() {
