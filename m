Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36152.1796056361252014854
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YyCHemWh;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so15922384eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056361; x=1796661161; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvDb7chHjt2NzZEe6kY8EEMoC5+FIbXHO2ZnZU/NqKU=;
        b=YyCHemWhejoKbkJucFwapWL5eI43IYvTkgXx6LGoiJMFxKYhxSLJi2vhy3V1tACM/A
         QIcdTx2xoj7yflje0KQJ1Ksh3Q4GCRstib/QWglp3H+oO/+TdwjW+pAgF3SquEQyBG4u
         Tjg8qc+63iNFJEvNZdt1f/HttHiC616it3bPccLvXrlHFA5DREamoAywHn43zbwLXXyL
         cWapqgH5ZUG2Gy7nMJ5pHQfkD773oEuoboruXyKXzepfChx3ZmWHt6KHwaH6xLZ//DA7
         xpJ5tWTkNmVVHRb/geCAFWooxBTg3Vwqj5V0/Vhn3dGGrhdsl7318bWIZSEGh/HnT3Wy
         +cXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056361; x=1796661161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvDb7chHjt2NzZEe6kY8EEMoC5+FIbXHO2ZnZU/NqKU=;
        b=D650s2jR9teUxev+PGi8oQhpYPJVzkbxpMXfAevyk6Rc4nkXA1A+hhn2lytpo8SB12
         W1t0BVRWv5Eb3QKePYojFesuuLB0zS5zOHV5r/Kspq0q5v3GpnkoHgAjQEpNA3AbQGct
         0uwV3Yrx+lxC5MDnieqi3l2szKZFwNP0YS6aLNM7GBqGlc084jGf/pLQch36Q8s/ErIY
         fx7MEVo+u0KYyPczGz2Gwdevoo6jVr40hAhRPN+4BigQcMAuC4sz46yoRWpToht+AI/Z
         AH3NLL94q/Ob7KzCBKirnsNRArUBuQt1PRBVW9hWAUQBhffTgwvebIq24OG9VT5QQb43
         xvag==
X-Gm-Message-State: APuU4Z+sOL/qYs1Yty19qvz9r/kHG67zJbeki6/mng8amFWRl/0Gfuvp
	kNATOIwKLD/t4JoYPdUziRQ3we2CNJAiteK2IBB7tx3XTqyOeQ48SeMAad+XLsY3
X-Gm-Gg: AZFdTZd8tXxEvuQbhdevm9my/uKYMLMoltPF+RM5MxQdhYrnlpYHs8oXHzDHuJEQ7zF
	ikAuk3tAqUzCES0ilMWI5MlwanEiFCI1+Xbtw4bQEe8Zvkhbid8hN8lqH0r5I91yIl6Tpv9nQ5s
	wO1LaNgoK+9ZD3wd3XlLnPUEbnxsHhCID3dwinf1KIKSWxM7NIQ1xNftmfExoJ8KMLPtK1KltnJ
	VOwlI7BpigpE03a+E6Ogsl5kKxqd1eBUonRQdggvj/uNa29Ax7HieDnEZI63QXqE1O6Se/hwLg9
	MqVpEXP/NkIVNabhJfxtOj+2LVg4rggwLx3wAA7S3iHCOnQAhSdAlnq8C/ZIlZeCkTfYTw65ANG
	vnsXqmE+rB+jI0zgDKkAw7fQiNoNus1zy/oL8+HArO9dx1/ejJLx0D8W+nZK7FQVUvTXTQ6ENLH
	Ri/DEzVlK3gk9M1C6OyRu5alFr5CUjKrYNmvyDibAVnyoEs4JdfOXTq7aaRZgdsHHzgj744Z3WS
	Ukvb2Sxc9VFd/t+/CR4suL59r/VNvoH5XiZyHrU/eZkANnb1o3QQW72qXM8OLYCwjzCbO5AlKB5
	y/TGnxNC9RXgTk48SMNUVkYYXqduuhwMvo9++FZH8LywcBxPVVLenW4KJjKVorpRLckMxNZnvjK
	cZO+u3ljf8f80W/bexwZyu6u1u+Li8+HJ/ydEa+lAx34g4unBCLv1x6XG4xmhZxHkxznVw6wEtd
	H8BLKqEbIwCmKZj/g0WSbycgrYkAHKGQJC/AOtNhTGXZw7oX/6rbrNzoe5eGMCdFHLgyIuD0LHo
	R43ogHWKcY7LiPFwZ+Abd6Rqkz0pVKv677b0mPC7cyWKGlfJgw01XB+JaL/bT/YdaKSHyN1v9hz
	FYpu
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr38957784eec.4.1796056360339;
        Mon, 30 Nov 2026 08:32:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100921455eec.23.2026.11.30.08.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 4/4] gnome-commander: Upgrade 2.2.3 -> 2.2.4
Date: Mon, 30 Nov 2026 08:32:33 -0800
Message-ID: <20261130163233.1629471-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
References: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133567
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Fixes a "Too many open files" crash caused by a memory leak (#464).
- Fixes broken window icons on X11 sessions (#462).
- Makes screen reader strings for file list selection translatable
  (#447).

Cargo.lock only changes gnome-commander's own version, so
gnome-commander-crates.inc stays as it is.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{gnome-commander_2.2.3.bb =3D> gnome-commander_2.2.4.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gnome-commander/{gnome-commander_2.2.3.bb =
=3D> gnome-commander_2.2.4.bb} (93%)

diff --git a/meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.3=
.bb b/meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.4.bb
similarity index 93%
rename from meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.3.=
bb
rename to meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.4.bb
index b679e2e029..f80eb5bee4 100644
--- a/meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.3.bb
+++ b/meta-gnome/recipes-gnome/gnome-commander/gnome-commander_2.2.4.bb
@@ -21,7 +21,7 @@ REQUIRED_DISTRO_FEATURES =3D "opengl gobject-introspectio=
n-data"
=20
 GIR_MESON_OPTION =3D ""
=20
-SRC_URI[archive.sha256sum] =3D "2b2d091bec52345dab27d72b04828f89a134f946bc=
0a9cbdb3a2b0d055a5e032"
+SRC_URI[archive.sha256sum] =3D "8264f0fe6a4b1d574cf97f2c518f12f5015c44928d=
6b11b05fe0d0c657a16cd8"
 SRC_URI +=3D "file://0001-meson-Support-cross-compilation-via-a-rust_targe=
t-cr.patch"
=20
 require ${BPN}-crates.inc
