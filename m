Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11954.1796996148810521373
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:35:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=JYfL2raQ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9133115A1
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:45 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id EF1583F7B4
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796996148; bh=CUJeObiLKJyZzGfqXLnukL9EdpolVhpzvv/3vA1iWJc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=JYfL2raQqdnM+6NyrYj60B/sMhE2dkO/ioyy7wt82inlymyFJwrS05LT6sALMKOpY
	 zGC3UX4WUIeDKnVZJoKkWeKoNUJEWsFDW4JEpOf8VfecVazQsZzNcNaEA9193LXOfU
	 R58zNfBWiqOJxZxovKeAh8nfJcCj1QaqxEnNtNpw=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 2/4] zenity: review dependencies
Date: Fri, 11 Dec 2026 13:35:41 +0000
Message-ID: <20261211133543.3191351-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211133543.3191351-1-ross.burton@arm.com>
References: <20261211133543.3191351-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 13:35:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134345
Content-Type: text/plain; charset="utf-8"

Refresh DEPENDS: zenity actually only needs GTK4 and libadwaita:
- desktop-file-utils-native is no longer needed with latest meson.
- hicolor-icon-theme is provided by the gtk-icon-cache class if we don't
  overwrite DEPENDS.
- help2man-native isn't ran in cross builds, so disable the manpage to
  remove the need to provide it.
- gtk4-native would have been provided by gtk-icon-cache if this recipe
  didn't overwrite DEPENDS, but now the class depends on a different
  recipe.
- Remove pkgconfig inherit, gnomebase does this.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-gnome/recipes-gnome/zenity/zenity_4.2.2.bb | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/meta-gnome/recipes-gnome/zenity/zenity_4.2.2.bb b/meta-gnome=
/recipes-gnome/zenity/zenity_4.2.2.bb
index 573c36ae05..b5e2bc0963 100644
--- a/meta-gnome/recipes-gnome/zenity/zenity_4.2.2.bb
+++ b/meta-gnome/recipes-gnome/zenity/zenity_4.2.2.bb
@@ -3,16 +3,9 @@ SECTION =3D "x11/gnome"
 LICENSE =3D "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D4fbd65380cdd255951079008b3645=
16c"
=20
-inherit gnomebase pkgconfig itstool gtk-icon-cache features_check gettex=
t
+inherit gnomebase itstool gtk-icon-cache features_check gettext
=20
-DEPENDS =3D " \
-    desktop-file-utils-native \
-    help2man-native \
-    hicolor-icon-theme \
-    gtk4 \
-    gtk4-native \
-    libadwaita \
-"
+DEPENDS +=3D "gtk4 libadwaita"
=20
 ANY_OF_DISTRO_FEATURES =3D "${GTK3DISTROFEATURES}"
 REQUIRED_DISTRO_FEATURES =3D "opengl"
@@ -20,7 +13,9 @@ GTKIC_VERSION =3D "4"
=20
 SRC_URI[archive.sha256sum] =3D "019186a996096ef4fc356e21577b5673f5baa3a2=
9ac8e3d608b753371c18018d"
=20
+EXTRA_OEMESON =3D "-Dmanpage=3Dfalse"
+
 PACKAGECONFIG ?=3D "webkitgtk"
 PACKAGECONFIG[webkitgtk] =3D "-Dwebkitgtk=3Dtrue,-Dwebkitgtk=3Dfalse,web=
kitgtk"
=20
-FILES:${PN}-doc =3D "${datadir}/man ${datadir}/help"
+FILES:${PN}-doc =3D "${datadir}/help"
--=20
2.43.0

