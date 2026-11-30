Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28732.1796028437882047170
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DUkQD1V1;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5232328b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028437; x=1796633237; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrCOHZleT5zuSXR8qqxlP2j65KNdP7dpIf6DLufpF5k=;
        b=DUkQD1V1UBDssmwyUk1mvXHw9Kp8YlhalfsSdHcy9k99Jm8y6kWBUVfwWkRKsTcoqk
         dfjiKRb5E/B5/EEwNH8lya9eSShUsiaXL9lNa6OFQl6J5SM1nEOK11/K9OhCCoYx+JYf
         XufTzrCeM6Pm+1H7xvD2bRpBLvTX2pi9lnmhv9kOqcabK8fIKU0ilZlryzUpcWkCBaCw
         A23TD4YSqWW4vEVipqDDfKV2qC1TRaD9qrWQ+GJufjyGctjJKg0MtiOl5lwGEks2JZW/
         DE5yilj7bZo0iJZ7uN8WLlb5HnaiAmCLxsk+LvutnvsKeXehk7kdrHGHk/onTKWT8rIT
         BxUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028437; x=1796633237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrCOHZleT5zuSXR8qqxlP2j65KNdP7dpIf6DLufpF5k=;
        b=SKgFHS5Jx5SpXq4C5KCH8Ub5iuB4yBFVPm0w700pLL5iiCOnCtbmJb4vRbgYP/XZR0
         uO8f/5QyvpRdZUQmWjMLd/X0cqOKgTHYiMHCkvXD+7yawAGa0o+upzt/pkUpygZWSWC3
         H2BjZY7Rp8korVait9HZ6641Ewdxd16BnJjtAmyaUGkI0lSYhXuvoIizMngxqI93orNU
         wSUGF0QDdlo/Qt9L/qJiAWXrVf6FRY0tM46aLBrdl2j7EkAQpMHSSfVxjwMsQdB4HjjS
         UV7EV6ASr5/UdvG4SlUt/trxtitT4DENH9I3sdoDAUxdOp6N96EPlVxX/CetAE4fHGYH
         Xajg==
X-Gm-Message-State: APuU4Z+AvnaleGjRAH1Pzv+qZzuPclbl9qndrPZ3ma4nS8/NGzGAOMie
	TzPwORAVm5HkgvaY3kWCMQq6fR2midh1w/Bv0PG7hYSnzlmcxq5RC+om8lXZ3Ssi
X-Gm-Gg: AZFdTZdHIvMw7nFoT+ic8QJI7lw6FBIvAee6KQy1VXYG92Vxma+OyKAxnEgca2LPK6t
	icPcP7CZnk6occ5U51V7xuQk+5OBQGtnavpN7zcI1/0wYGv9yjP0HicR1RmkP/VHRV+0DG72P3y
	KCbf+xmWM7T6dFYwn/JSuIl0/Jy25naklLxeILKMmTbPXCU20E7kpdJRN4So5/6Tqb8o7Z3sTYr
	eaiiMtRiHL0iZWAMab9u9Wqv/tTEVDiwLM93+ayldlESsx6v3Kl3I0gPquisRJxY5Xvazn5Gc8B
	DdpUOvjBkYxh46nBv02Y59on3UYbePvr8zvWkUK4b1wWHrR5aeRE6MP17RDvAliGxO2I/Clk2iD
	XZGBAicCFPTB9/VOI0LdV3zfItuU4OA170Mqml6IYZyNXjPT0Lhq8cT5w5nAl4OOhCB6Mlqtg37
	xzCCJWYkE1jsaMxTQBbAJBI+uW+Zno5Zun1KOXbEyD59vuUSCiRPbxhTDKyprjlUPNdYC1J6wM8
	yqSLooXiTIR75IjR4jBen8Vntgz38rL0Mn4/8R+BR3So9zDPCob1fIemd6OpC1jnDlmQmu6R4Kc
	hhzbJIJ5x4hQuH021ZeZAhd0+YjhDRNyflAD/+TcQfRhPc+8Y/a53T/PU685C+R63FU/og5uCjX
	PwcqewHm4nQtJ6CM2LzoSh7nbvR8g2B5c0VwiHa7wxaVzIfbtv3r++R4fG6pGJ/9BWcJ8jD6I8M
	QjS/Q0/trInBGCLs5GT9ren8XqwkHiXo8gNyda8CEi8Su+yW8A79bi6YSb1gzXllJvnPj++PYav
	3vxgKJsD6xSimnzMI1wctZqLZ0x8Y9JbBellPz5uq7zKJpt849Q9tEt47Di3CL5FOLnGwfZVTfV
	vil+
X-Received: by 2002:a05:6a00:ab8b:b0:8a0:1dab:fd50 with SMTP id d2e1a72fcca58-8c87b8da580mr31321639b3a.20.1796028437154;
        Mon, 30 Nov 2026 00:47:17 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 31/72] lvgl-demo-fb: Update to latest tip on release/v9.6
Date: Mon, 30 Nov 2026 00:46:02 -0800
Message-ID: <20261130084643.1500716-32-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133468
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 0728bc4eff0f (2026-09-17) to ccc86c5afd83 (2026-11-23), 21=
 commits.

Only LVGL submodule bumps on the release/v9.6 branch; the recipe keeps
fetching lvgl at the v9.6.0 tag.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb b/meta-oe/=
recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
index c56ae6cb63..c8e92601d2 100644
--- a/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
+++ b/meta-oe/recipes-graphics/lvgl/lvgl-demo-fb_9.6.0.bb
@@ -14,7 +14,7 @@ SRC_URI =3D "\
     git://github.com/lvgl/lvgl;protocol=3Dhttps;branch=3Drelease/v9.6;tag=
=3Dv9.6.0;name=3Dlvgl;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/lvgl \
 "
=20
-SRCREV_demo =3D "0728bc4eff0ff85ef787db3f557a654c5c7c9c41"
+SRCREV_demo =3D "ccc86c5afd83797a8ab112d68471076d4877d13e"
 SRCREV_lvgl =3D "80ca777e37a2b176770726a02e07a6fb79ef0b39"
 SRCREV_FORMAT =3D "demo_lvgl"
 UPSTREAM_CHECK_COMMITS =3D "1"
