Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11956.1796996150157603792
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:35:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=KH8Vx9+P;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EA0331476
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:46 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 55EF83F7B4
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796996149; bh=+fwPZowvAHIrJwkfjO3vZmMdkdP15bFdS+y7xLGv/Ds=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=KH8Vx9+P6FsIc1f6POdBSwxEWH32lDyblOYD1ty/LyDeMlFfhg4VzzP6qn22FH/70
	 K9l/GxJmi5MvTXmlnQXckc2kbCmqsohlIiyy5s5cJa1+rz4sE+ZIBdzlsSfVg0WJAT
	 XCfyBkEc1hl8bXPruGFgLvUblCknQKoqGMqKa0gw=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 4/4] ptyxis: remove redundant dependencies
Date: Fri, 11 Dec 2026 13:35:43 +0000
Message-ID: <20261211133543.3191351-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211133543.3191351-1-ross.burton@arm.com>
References: <20261211133543.3191351-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 13:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134347
Content-Type: text/plain; charset="utf-8"

Remove now-redundant dependencies (desktop-file-utils is not needed by
meson, gtk4-native is not needed by gtk-icon-cache), hicolor-icon-theme
dependency is added by gtk-icon-cache.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-gnome/recipes-gnome/ptyxis/ptyxis_50.1.bb | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/meta-gnome/recipes-gnome/ptyxis/ptyxis_50.1.bb b/meta-gnome/=
recipes-gnome/ptyxis/ptyxis_50.1.bb
index 15a122d704..3adf8eb9b8 100644
--- a/meta-gnome/recipes-gnome/ptyxis/ptyxis_50.1.bb
+++ b/meta-gnome/recipes-gnome/ptyxis/ptyxis_50.1.bb
@@ -4,14 +4,11 @@ LICENSE =3D "GPL-3.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D8f0e2cd40e05189ec81232da84bd6=
e1a"
=20
 GTKIC_VERSION =3D "4"
-inherit gnomebase gsettings pkgconfig gtk-icon-cache gettext
+inherit gnomebase gsettings gtk-icon-cache gettext
 REQUIRED_DISTRO_FEATURES =3D "opengl"
=20
-DEPENDS =3D " \
-    desktop-file-utils-native \
-    gtk4-native \
+DEPENDS +=3D " \
     glib-2.0 \
-    gsettings-desktop-schemas \
     gtk4 \
     json-glib \
     libadwaita \
@@ -23,5 +20,3 @@ SRC_URI +=3D "file://0001-application-Define-W_EXITCODE=
-if-libc-lacks-it.patch"
 SRC_URI[archive.sha256sum] =3D "73f4b76480644b2840415859a51d20cd7487b061=
9714f8defcd38212c3ddcffe"
=20
 FILES:${PN} +=3D "${datadir}"
-
-RDEPENDS:${PN} +=3D "hicolor-icon-theme"
--=20
2.43.0

