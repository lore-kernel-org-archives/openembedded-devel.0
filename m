Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28711.1796028411654761657
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V60tLuN0;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5232064b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028411; x=1796633211; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73EHb1iSUFpxFyCUXGe/jiTLlrQ/bq8aY+R8lzsIdGU=;
        b=V60tLuN0i2rvvMMYBouHR8u4DNoKQcTgEizzBmtiQNlq+Y3mgfjFqEKSs31Y/GvotQ
         AX+0avjEYjw+rOi7Upg3uCRvivpgtXnrpWNcAzS09xXuqk2+IkYoAOZwOZdzuWxOpFkr
         /Ei954KQujclNkmljx1TpsMqXCvh0zaSMuNo6kh6aFS/MdsjHMep5PrAvFvNwVbTfrQR
         DXu17jDf3/DR4v0XUMt6Ijn3Oziv5BVtLTijc6iupwnTtmeLjCbB+ZT7njce2ZSOrltS
         oEPe8ZLAxKelzuBT3cW7GHHEHjirU2FPdLpq53gc6Ljc+swlJtZPIKDdd4c5OzKI+HQ6
         3MzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028411; x=1796633211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=73EHb1iSUFpxFyCUXGe/jiTLlrQ/bq8aY+R8lzsIdGU=;
        b=gt2s3BViptNeLltrbTBU0o0eVpeEcPhrab2NJeTBhWlZgfuKBw2VWXtdm8GsZeYoA2
         e48v9NAIw86hRl2oHVdDNQwY/V0tAgW0iuxpY0PB3b8r6tte3oxLmsrvxSxXSLop6QVs
         /z/I5RufAcfiEwY8Ifa7gb3OSxsIAcczIUiSw9Ao3iavMF86vjGvR3ojVKHZHQPS5eUM
         7BSb74QVnmHvoi6hlJzyW9rsilbBfQ6RB0psFT7w7oiu7F5YTti8EhEw/I3H18DQgPiQ
         FNatI/0Z+GNcSZ+nKhu9uZzRZ/YlZ27Xx+POYisAOOVwRlRz2xokzznsEyny3QgHPZXA
         cvSw==
X-Gm-Message-State: APuU4Z98Mc5PRjOhas1dtFeQzJuBv1EzvkCvu68oWu181g2cWMYvwxGh
	aclvMH4cwQsDq0BANe0ehxKD5DcqOgWL+eMm6v00C2lxAbnUipcbl2xWl3DfWFMm
X-Gm-Gg: AZFdTZfxPdwHd9UV0jWeX2l4ckYW0nbJi7Zt0GXRn8WAAhPNaMeAhpvTq+HzyyrKdPE
	6MpgPVnsqG+rqetI4dR0BBoXU2QYKQZYnjVr/D83NbgxU/l+e2C/b+hHrkI8HtMQZwJcKnd0tde
	OfWPWgIci/XR0QVMJ3unTiWbd5Zk7h5KuHSza+PYSp3OZ3MyRTw2UL1qSXnWuG5DdEpKxqVqJwy
	CfePfbqtwrBwjtaHR4dh9wFsjumAJmSAyWviXxV8QqqT6QqX3CeFqc6+k16lA3DFAfG/DzgRuwF
	Lx9YCaXDMoW+IdKI3mBmFuUG7Fo2z8UVbz/mLsdEjLV3QIw/hC/2UCQQpvnBQ+oCSkKTnnGp7yV
	NAbK7936ntp8O7Gx2JMN8Xm9atxe/vkSDRlcEa5Lfvb7/6qe6AO4LRRjyRmd0K1brglSfiVCAv0
	X4qY+Y8iFvufsjO1CMtK1HBKKEJoC+cfbyrobO/OZFUFjjNYVQ9SOJ6dNMrDQFk96ctpYplhTrj
	Y9R/zGBeFHT+cpVQcBK3G//8/jPStesCSC223W2VhGi5O4RA6A1ewNWynfFDJJV0k+Y8vtEH9XQ
	PsV25HlzYyFMYTXWjD68Eb9qsHPuSKP71Iutm+EWRDs5gFZoMOepMPyc9+IjUhFVqp6jsKptsKR
	5o8r/MNLECpSLoy54kcJUH9RSVUnPJIruexe5+HJ5VWXCrJhRwGz+ioP8/ZyzRJUfrmG7nnwz2B
	ykt+SCROF1S6g0w/RDVlHkLNL/IsOgUjQcy4LNSV5c+/ToQrToPPpVZTcHqci5E66HxB45ZrUbS
	QCqT0gTnOlq1STtTTvM0acPB+IehFF9nl0OF1U7Dw0ULLNpTUGgqbjCAuoXn7L0vdifM3dtdwH6
	IDlF
X-Received: by 2002:a05:6a20:3ca3:b0:3dd:9483:48cf with SMTP id adf61e73a8af0-401493a66a7mr39762148637.6.1796028410986;
        Mon, 30 Nov 2026 00:46:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 04/72] ttf-droid: Remove the recipe
Date: Mon, 30 Nov 2026 00:45:35 -0800
Message-ID: <20261130084643.1500716-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133441
Content-Type: text/plain; charset="utf-8"

The Droid fonts were taken from a pinned commit of the Android
platform_frameworks_base repository, which Android no longer ships the
fonts from; they were replaced by Noto. Nothing uses them except
packagegroup-meta-oe, and the upstream check could not work against the
2600 Android tags. Remove the recipe, its packagegroup entries and its
SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS entry.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/conf/layer.conf                       |  1 -
 .../packagegroups/packagegroup-meta-oe.bb     |  5 ----
 .../ttf-fonts/ttf-droid_git.bb                | 30 -------------------
 3 files changed, 36 deletions(-)
 delete mode 100644 meta-oe/recipes-graphics/ttf-fonts/ttf-droid_git.bb

diff --git a/meta-oe/conf/layer.conf b/meta-oe/conf/layer.conf
index 8318d3dbf0..2736db37cb 100644
--- a/meta-oe/conf/layer.conf
+++ b/meta-oe/conf/layer.conf
@@ -93,7 +93,6 @@ SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS +=3D " \
   ttf-abyssinica->fontconfig \
   ttf-arphic-uming->fontconfig \
   ttf-dejavu->fontconfig \
-  ttf-droid->fontconfig \
   ttf-gentium->fontconfig \
   ttf-google-fira->fontconfig \
   ttf-hunkyfonts->fontconfig \
diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/m=
eta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 97eae33dfb..d2f7440a90 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -543,11 +543,6 @@ RDEPENDS:packagegroup-meta-oe-graphics =3D "\
     ttf-dejavu-sans-mono \
     ttf-dejavu-serif \
     ttf-dejavu-serif-condensed \
-    ttf-droid-sans \
-    ttf-droid-sans-fallback \
-    ttf-droid-sans-japanese \
-    ttf-droid-sans-mono \
-    ttf-droid-serif \
     ttf-gentium \
     ttf-hunky-sans \
     ttf-hunky-serif \
diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-droid_git.bb b/meta-oe/=
recipes-graphics/ttf-fonts/ttf-droid_git.bb
deleted file mode 100644
index 06ab2a7921..0000000000
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-droid_git.bb
+++ /dev/null
@@ -1,30 +0,0 @@
-require ttf.inc
-
-SUMMARY =3D "Droid fonts - TTF Edition"
-HOMEPAGE =3D "http://www.droidfonts.com/"
-LICENSE =3D "Apache-2.0"
-LIC_FILES_CHKSUM =3D "file://README.txt;md5=3D83544262a86f1f1ec761e75897df=
92bc"
-SRCREV =3D "21e6e2de1f0062f949fcc52d0b4559dfa3246e0e"
-PV =3D "0.1+git"
-
-SRC_URI =3D "git://github.com/android/platform_frameworks_base.git;branch=
=3Dmaster;protocol=3Dhttps"
-
-S =3D "${UNPACKDIR}/${BP}/data/fonts"
-
-do_install:append() {
-    for f in Ahem.ttf MTLc3m.ttf DroidSansArabic.ttf DroidSansThai.ttf \
-             Clockopia.ttf MTLmr3m.ttf DroidSansHebrew.ttf \
-             DroidSansFallbackLegacy.ttf; do
-        rm -f ${D}${datadir}/fonts/truetype/$f
-    done
-}
-
-PACKAGES =3D "ttf-droid-sans ttf-droid-sans-mono \
-            ttf-droid-sans-fallback ttf-droid-sans-japanese ttf-droid-seri=
f"
-FONT_PACKAGES =3D "ttf-droid-sans ttf-droid-sans-mono ttf-droid-sans-fallb=
ack ttf-droid-sans-japanese ttf-droid-serif"
-
-FILES:ttf-droid-sans =3D "${datadir}/fonts/truetype/DroidSans.ttf ${datadi=
r}/fonts/truetype/DroidSans-Bold.ttf"
-FILES:ttf-droid-sans-mono =3D "${datadir}/fonts/truetype/DroidSansMono.ttf"
-FILES:ttf-droid-sans-fallback =3D "${datadir}/fonts/truetype/DroidSansFall=
back.ttf"
-FILES:ttf-droid-sans-japanese =3D "${datadir}/fonts/truetype/DroidSansJapa=
nese.ttf"
-FILES:ttf-droid-serif =3D "${datadir}/fonts/truetype/DroidSerif*.ttf"
