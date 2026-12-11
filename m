Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11955.1796996149558340086
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:35:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=UrTHaBnc;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 438591476
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:46 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A2EDB3F7B4
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796996149; bh=nZ8WxBcjDwLQTPElMxmkh9dB688p1oeSC+qOYHHuSNU=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=UrTHaBnc1C29U2IN3EL5FfO8UAY2q6tRDKeZ9o2lkqi0WtcMYBpVDTjotSoVVJhKz
	 N2dDZGBw1nRCYzqhf79K7WA8hbM3cy3Gwa5zVR1mj72J6+AZEqKoWq3Ddm5EqK4ySw
	 hf8YUBPytr8hZox3DlLi6za9odBdIW1WNRx7AYuc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 3/4] gnome-console: clean up recipe
Date: Fri, 11 Dec 2026 13:35:42 +0000
Message-ID: <20261211133543.3191351-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211133543.3191351-1-ross.burton@arm.com>
References: <20261211133543.3191351-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 13:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134346
Content-Type: text/plain; charset="utf-8"

Remove now-redundant dependencies (desktop-file-utils is not needed by
meson, gtk4-native is not needed by gtk-icon-cache).

Extend DEPENDS so that the class dependencies (hicolor-icon-theme) are
not overwritten.

Remove tests and devel PACKAGECONFIGs, these are not of any use.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../recipes-gnome/gnome-console/gnome-console_51.0.bb | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/meta-gnome/recipes-gnome/gnome-console/gnome-console_51.0.bb=
 b/meta-gnome/recipes-gnome/gnome-console/gnome-console_51.0.bb
index d76feff13f..4c2ccd9506 100644
--- a/meta-gnome/recipes-gnome/gnome-console/gnome-console_51.0.bb
+++ b/meta-gnome/recipes-gnome/gnome-console/gnome-console_51.0.bb
@@ -3,15 +3,12 @@ LICENSE =3D "GPL-3.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D8f0e2cd40e05189ec81232da84bd6=
e1a"
=20
 GTKIC_VERSION =3D "4"
-inherit gnomebase gsettings pkgconfig gtk-icon-cache
+inherit gnomebase gsettings gtk-icon-cache
 REQUIRED_DISTRO_FEATURES =3D "opengl"
=20
-DEPENDS =3D " \
-    desktop-file-utils-native \
-    gtk4-native \
+DEPENDS +=3D " \
     glib-2.0 \
     gsettings-desktop-schemas \
-    hicolor-icon-theme \
     libadwaita \
     libgtop \
     pcre2 \
@@ -20,8 +17,6 @@ DEPENDS =3D " \
=20
 SRC_URI[archive.sha256sum] =3D "f40d13903b1f067f0c02e0812f78df8ec25d8cd1=
29794e7e46bd56ca0c156f2f"
=20
-PACKAGECONFIG ?=3D ""
-PACKAGECONFIG[tests] =3D "-Dtests=3Dtrue,-Dtests=3Dfalse"
-PACKAGECONFIG[devel] =3D "-Ddevel=3Dtrue,-Ddevel=3Dfalse"
+EXTRA_OEMESON =3D "-Dtests=3Dfalse"
=20
 FILES:${PN} +=3D "${datadir}"
--=20
2.43.0

