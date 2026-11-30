Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28556.1796028449231420927
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O6lxAYKO;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4843653b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028448; x=1796633248; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BCjRSUzoNPLuAQbhCoyafkpfBthU5Pphyj/nvTd5/c=;
        b=O6lxAYKObQrlgTY+GkUVmx+I3pYck2aPn+UDcYg3HpHwswaRQpf1ORcwJvTVC4KbFA
         UaBIZzPGMUpppU8Fi+QaJEwS26rS8I+PzlydhFJseka19vu/q/DMG2AEDzilX5iMn6dD
         MEi7+WMn3DJZjPai4guy7TE+e0slBncdszFgktXv51KwrvGWDv3hgCWCOTW6H+4YO+3n
         PW7utryXRZ0eh9fpHEe3HjEKQF4h4V3rW/YVY+HviMXw36bf5PjmNX3pdLcX+HkTGJvv
         6LqeIxlGimvt5Pyt6FmZP10tO6KVrLOox7rLlQobOUVsu5UbFJcXun2ekO+/pnTgGJfR
         UgJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028448; x=1796633248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4BCjRSUzoNPLuAQbhCoyafkpfBthU5Pphyj/nvTd5/c=;
        b=QVDPCRie27iuAMJNVHM2zCI4Va3gJ8UBw9QG2EzE7r/UFdZ6JHmijAymuKkRqNMYbb
         AeM8XZWEj38zClzU9Pegcv3tcdTtgHkGScvrqxY0hdTUJHZqPaHO3753Qs40txV82snS
         dSEgGBp3ALkJJ6sh4XFw0RvYD344/FFLYS4WySUMR2yrzXs2/7HQxsrFNDGjE9TfKRSB
         GrQcEK7W17MKZU/muL0Oiq79kduYoNitCWn4WQVJS30baz44AIn5u4lHLKfXrCIzj1sc
         POupWh5mdurWOltBQxhm4U0rnpiia+O9TvvUlO7+LiYSXV6e91fcDVanwyOtOsRhu2VC
         8Rcg==
X-Gm-Message-State: APuU4Z8nG7NmdpAkWUdp2Gt9rKxgTvs5AgzGR9EcmsfVWUhzWa8LdWBk
	d4yp5KpQ3ofhDyVsJm45IW8YyX0vRZUNEbOsmrBZwSIlJMmMbkNPYYY4BEwEF7Dd
X-Gm-Gg: AZFdTZerJQHYUwnItQE0JdEWslQYxTDNl90fbn/NAe4WRnKABjfDrELh0NRWE2Ro3bT
	5qsZbn6tfCaQ39M20DwzrLYC//EkSJOELKcJPn6rrCjnxV4uAAbCA4eO563NAwubGRVPTsBQ1CU
	WalepBLdw9Dc83TVz2xlCxtm7I2v+wiPMm4zLBZg4q7Pcrtg3La2YFp5KCuoC8B94S9gMdN6jlA
	9zQI0VE2AOkjVL6AE2RC5gZ30f6GeJWLMYtvNSeHUj/okGDVwySCMEg0s4ClQjwZJ+FgyX2LnAv
	+OQupjNK7NPM5UcCX05/8/momcTnloPR9p2rPNTiP/lnV9e023GllmOftKCHnomiX+HDVnDfp4e
	bBuqfS68XiiO0uSbiYJITHGBfGBHfdoFTEe+Z8xgPZissJZfMjmo/7R3fclAHB8Go/MY33qi7X+
	3ww4aYkLysaN27YeohJ8+U3ChzbjJWA/zRP2nYb1/2ciHS0aA7zBVpxaOy6W9GcipuBtWLEl3zk
	YB8PqjIx9ow3GmbywECMlNfH8mt9OErnEhQBOg3wu2HzrVY5ZAC3NLz5tvGaAt2IgzaN5WkMERX
	hve1VosZuEWEp67FDxvYJ0KPNNLsUTfg2WGoHDtsyFZrNyD8Rl4rQ+aeIHbVrSvOHlxvv8oYovt
	oWb92mjHcCKHIq8KQ+tPP1ddtwff6CcnnSPWlqv7Qc07od/3YSAtB45Vkxip1dLGnkqMVWOvKOz
	CcFiLGLJJwEEs3M+k2QE1d/oNGhlJibRS4NHzukBvbHwXkWgU+Z2G+dRwxF17hGNuLxO/zXFFgp
	Ff136s9KoSDeare/3Igctg9PjFXA0r64O2GGzQ4RjwE5P2JiInmH21Pk6FFzMbuhyASqNDkBn1F
	zlY1
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr33269280637.35.1796028448528;
        Mon, 30 Nov 2026 00:47:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 41/72] ttf-google-fira: Update to latest tip on main
Date: Mon, 30 Nov 2026 00:46:12 -0800
Message-ID: <20261130084643.1500716-42-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133478
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 701bd391b1a4 (2022-05-23) to 5026800714d0 (2026-11-26), 11=
966 commits.

Only metadata changes (METADATA.pb, descriptions, upstream_info.md)
under the Fira directories; the fonts are unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ttf-fonts/ttf-google-fira.bb              | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb b/meta-o=
e/recipes-graphics/ttf-fonts/ttf-google-fira.bb
index 67e16ebec1..0c72438f3b 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
@@ -11,17 +11,17 @@ LIC_FILES_CHKSUM =3D " \
=20
 SRCREV_FORMAT =3D "firamono_firacode_firasans_firasanscondensed_firasansex=
tracondensed"
=20
-SRCREV_firamono =3D "701bd391b1a4b3238de193a8523009ecef1be42c"
-SRCREV_firacode =3D "701bd391b1a4b3238de193a8523009ecef1be42c"
-SRCREV_firasans =3D "701bd391b1a4b3238de193a8523009ecef1be42c"
-SRCREV_firasanscondensed =3D "701bd391b1a4b3238de193a8523009ecef1be42c"
-SRCREV_firasansextracondensed =3D "701bd391b1a4b3238de193a8523009ecef1be42=
c"
+SRCREV_firamono =3D "5026800714d07231937d92eb4cceabf06e05d74e"
+SRCREV_firacode =3D "5026800714d07231937d92eb4cceabf06e05d74e"
+SRCREV_firasans =3D "5026800714d07231937d92eb4cceabf06e05d74e"
+SRCREV_firasanscondensed =3D "5026800714d07231937d92eb4cceabf06e05d74e"
+SRCREV_firasansextracondensed =3D "5026800714d07231937d92eb4cceabf06e05d74=
e"
=20
-SRC_URI =3D "git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dm=
ain;subpath=3Dofl/firamono;name=3Dfiramono \
-           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;subpath=3Dofl/firacode;name=3Dfiracode \
-           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;subpath=3Dofl/firasans;name=3Dfirasans \
-           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;subpath=3Dofl/firasanscondensed;name=3Dfirasanscondensed \
-           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;subpath=3Dofl/firasansextracondensed;name=3Dfirasansextracondensed"
+SRC_URI =3D "git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dm=
ain;lfs=3D0;subpath=3Dofl/firamono;name=3Dfiramono \
+           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;lfs=3D0;subpath=3Dofl/firacode;name=3Dfiracode \
+           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;lfs=3D0;subpath=3Dofl/firasans;name=3Dfirasans \
+           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;lfs=3D0;subpath=3Dofl/firasanscondensed;name=3Dfirasanscondensed \
+           git://github.com/google/fonts.git;protocol=3Dhttps;branch=3Dmai=
n;lfs=3D0;subpath=3Dofl/firasansextracondensed;name=3Dfirasansextracondense=
d"
=20
 S =3D "${UNPACKDIR}"
=20
