Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.73819.1797250935825777412
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:22:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=qXvteXZC;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B15D41476
	for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 04:22:12 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 16F7C3F86F
	for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 04:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797250935; bh=J0u6JgTs9xw5uVwpzmStYh/TJH7+DgVY1AjRH5N4wLA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=qXvteXZCxF3/FPgWZPyxZFXsvhKSbOrR96oEzrdjhVX7SeCBnQ0sH86rlgbw0nb45
	 gA4cqw6jDfPnMGpIExygYQw0k+wE1LcvjFX4JgpcZ4X9qdvbk/LhIICIfrGF5vPnU8
	 men8JiSL0ZcZbBk1l6EUeq9ienSsKsGtjp9hZTGI=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 2/2] libvncserver: clean up PACKAGECONFIG
Date: Mon, 14 Dec 2026 12:22:07 +0000
Message-ID: <20261214122207.315308-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214122207.315308-1-ross.burton@arm.com>
References: <20261214122207.315308-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 12:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134428
Content-Type: text/plain; charset="utf-8"

- ffmpeg and sdl are only used to build an example client that isn't
  installed, so we don't need PACKAGECONFIGs for those.
- Threading should always be enabled
- Remove explicit runtime dependencies, the dependencies are automaticall=
y
  generated.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../libvncserver/libvncserver_0.9.15.bb                | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb=
 b/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
index ff7327c6cf..3a34db81c5 100644
--- a/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
+++ b/meta-oe/recipes-graphics/libvncserver/libvncserver_0.9.15.bb
@@ -5,7 +5,6 @@ PRIORITY =3D "optional"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D361b6b837cad26c6900a926b62aad=
a5f"
=20
-# ffmpeg support is not currently compatible with ffmpeg 5.0
 PACKAGECONFIG ??=3D " \
     24bpp \
     filetransfer \
@@ -14,28 +13,23 @@ PACKAGECONFIG ??=3D " \
     jpeg \
     lzo \
     png \
-    pthread \
     ${@bb.utils.contains('DISTRO_FEATURES','systemd','systemd','',d)} \
     ${@bb.utils.contains('DISTRO_FEATURES', 'ipv6', 'ipv6', '',d)} \
-    sdl \
     websockets \
     zlib \
 "
=20
 PACKAGECONFIG[24bpp] =3D "-DWITH_24BPP=3DON,-DWITH_24BPP=3DOFF,"
 PACKAGECONFIG[filetransfer] =3D "-DWITH_TIGHTVNC_FILETRANSFER=3DON,-DWIT=
H_TIGHTVNC_FILETRANSFER=3DOFF,"
-PACKAGECONFIG[ffmpeg] =3D "-DWITH_FFMPEG=3DON,-DWITH_FFMPEG=3DOFF,ffmpeg=
,ffmpeg"
-PACKAGECONFIG[gcrypt] =3D "-DWITH_GCRYPT=3DON,-DWITH_GCRYPT=3DOFF,libgcr=
ypt,libgcrypt"
+PACKAGECONFIG[gcrypt] =3D "-DWITH_GCRYPT=3DON,-DWITH_GCRYPT=3DOFF,libgcr=
ypt"
 PACKAGECONFIG[gnutls] =3D "-DWITH_GNUTLS=3DON,-DWITH_GNUTLS=3DOFF,gnutls=
"
 PACKAGECONFIG[jpeg] =3D "-DWITH_JPEG=3DON,-DWITH_JPEG=3DOFF,jpeg"
 PACKAGECONFIG[ipv6] =3D "-DWITH_IPv6=3DON,-DWITH_IPv6=3DOFF,"
 PACKAGECONFIG[lzo] =3D "-DWITH_LZO=3DON,-DWITH_LZO=3DOFF,lzo"
 PACKAGECONFIG[openssl] =3D "-DWITH_OPENSSL=3DON,-DWITH_OPENSSL=3DOFF,ope=
nssl"
-PACKAGECONFIG[png] =3D "-DWITH_PNG=3DON,-DWITH_PNG=3DOFF,libpng,libpng"
-PACKAGECONFIG[pthread] =3D "-DWITH_THREADS=3DON,-DWITH_THREADS=3DOFF,"
+PACKAGECONFIG[png] =3D "-DWITH_PNG=3DON,-DWITH_PNG=3DOFF,libpng"
 PACKAGECONFIG[systemd] =3D "-DWITH_SYSTEMD=3DON,-DWITH_SYSTEMD=3DOFF,sys=
temd"
 PACKAGECONFIG[sasl] =3D "-DWITH_SASL=3DON,-DWITH_SASL=3DOFF,cyrus-sasl"
-PACKAGECONFIG[sdl] =3D "-DWITH_SDL=3DON,-DWITH_SDL=3DOFF,virtual/libsdl2=
"
 PACKAGECONFIG[websockets] =3D "-DWITH_WEBSOCKETS=3DON,-DWITH_WEBSOCKETS=3D=
OFF,"
 PACKAGECONFIG[zlib] =3D "-DWITH_ZLIB=3DON,-DWITH_ZLIB=3DOFF,zlib"
=20
--=20
2.43.0

