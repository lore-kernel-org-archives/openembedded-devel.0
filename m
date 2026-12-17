Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.228.1797524652184741858
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:24:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=OgUsdfxr;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E1A0C143D
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:24:08 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 394FC3F628
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797524651; bh=7vmtiKTQFStIqFvMn7QyJxGBD0Y19zXBgV83/nPYs+4=;
	h=From:To:Subject:Date:From;
	b=OgUsdfxrNPHVFi/MApRXiR1Syt4xXX8xX6261sO/m83I6WSIqjFZtpUGIQiiQzyPJ
	 hu3K92ftWuITED29XLZe1EIVaXucHcn4xJCD5NNoniXOKMCiceHVhD6AdSrkBosHLE
	 xJRTKPYX3ilXf+dYSr/MoEQ3TqhTmR7akDQQRbdU=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH] libsdl3: inherit dlopen-rdepends
Date: Thu, 17 Dec 2026 16:24:07 +0000
Message-ID: <20261217162407.1407754-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:24:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134614
Content-Type: text/plain; charset="utf-8"

libSDL3 uses the UAPI .note.dlopen[1] hints since 3.4.22[2], so inherit
the new dlopen-rdepends class to generate the requires dependencies.

We need to skip some of the dependencies in libSDL3, egl-es-pvr loads
the PowerVR driver and storage-steam loads Steam libraries, neither of
which we package directly.

[1] https://uapi-group.org/specifications/specs/elf_dlopen_metadata/
[2] https://github.com/libsdl-org/SDL/commit/0a6b80717ccaa86a8eb61a70c1d7=
d71c728febc6

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb  | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb       | 4 +++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb b/m=
eta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
index aca72a73c2..47a656dcd4 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
@@ -16,6 +16,6 @@ EXTRA_OECMAKE +=3D "-DSDLIMAGE_JXL=3DON"
 PACKAGECONFIG ?=3D ""
 PACKAGECONFIG[av1] =3D "-DSDLIMAGE_AVIF=3DON,-DSDLIMAGE_AVIF=3DOFF,libav=
if"
=20
-inherit cmake pkgconfig
+inherit cmake pkgconfig dlopen-rdepends
=20
 FILES:${PN} +=3D "${datadir}/licenses"
diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb b/me=
ta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
index b039f00ee5..ba4968efcd 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
@@ -9,7 +9,7 @@ SRCREV =3D "53390b72d605efddbd7385e6fcfcef592e9d82c0"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "^release-(?P<pver>\d+(\.\d+)+)$"
=20
-inherit cmake pkgconfig
+inherit cmake pkgconfig dlopen-rdepends
=20
 PACKAGECONFIG ?=3D "flac wave vorbis"
 PACKAGECONFIG[opus] =3D "-DSDLMIXER_OPUS=3DON -DSDLMIXER_OPUS_SHARED=3DO=
N, -DSDLMIXER_OPUS=3DOFF,opusfile"
diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb b/meta-oe=
/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
index 709b5dba2b..3417f5c3e9 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
@@ -22,7 +22,7 @@ S =3D "${UNPACKDIR}/SDL3-${PV}"
=20
 SRC_URI[sha256sum] =3D "60311d7eb782ba4db8dcf29c01c25e04071973a464a31dd9=
6016dcdbe3ec9427"
=20
-inherit cmake lib_package binconfig-disabled pkgconfig upstream-version-=
is-even
+inherit cmake lib_package binconfig-disabled pkgconfig upstream-version-=
is-even dlopen-rdepends
=20
 CVE_PRODUCT =3D "simple_directmedia_layer sdl"
=20
@@ -75,3 +75,5 @@ CFLAGS:append:class-native =3D " -DNO_SHARED_MEMORY"
 FILES:${PN} +=3D "${datadir}/licenses/SDL3/LICENSE.txt"
=20
 BBCLASSEXTEND =3D "native nativesdk"
+
+DLOPEN_DEPENDS_IGNORE_FEATURES =3D "egl-es-pvr storage-steam"
--=20
2.43.0

