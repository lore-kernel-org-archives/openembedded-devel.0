Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.73818.1797250935764548798
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:22:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=sbvxlWZs;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A1CE143D
	for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 04:22:12 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 724DB3F86F
	for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 04:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797250934; bh=s4IGvA48dbeKubMjEnHDyRXB7/g7GwOxtYCKMlu4zV0=;
	h=From:To:Subject:Date:From;
	b=sbvxlWZswB3GFMVQtsw7jZZ0c6mfm5QgmQbS7JQ22+9+v7qiVjDTeJMwL8u37DG0D
	 PwoShFsJlhQtnu/LbzarJ43AhzIWy6xgWqJlPCtIbuz9bZrS2SoRS1fOtQmzz4u0TJ
	 jxeVzPfCrt0eQq12KTt7ws5fOdTR+i8PKswzDsbo=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 1/2] gnome-remote-desktop: recipe spring-clean, fix build
Date: Mon, 14 Dec 2026 12:22:06 +0000
Message-ID: <20261214122207.315308-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 12:22:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134427
Content-Type: text/plain; charset="utf-8"

Move the recipe to dynamic-recipes/meta-tpm, as this needs the tpm layer
specifically.

Refresh dependencies: some where missing, and some were in the general
DEPENDS when they are actually specific to backends.

Add a patch to fix build paths in the generated sources, and restore the
default debug packaging style.

Inherit manpages so asciidoc-native is only needed if we're generating
docs.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../gnome-remote-desktop/files/enums.patch    | 31 +++++++++++++++++++
 .../gnome-remote-desktop_51.0.bb              | 15 +++++----
 2 files changed, 38 insertions(+), 8 deletions(-)
 create mode 100644 meta-gnome/dynamic-recipes/meta-tpm/recipes-gnome/gno=
me-remote-desktop/files/enums.patch
 rename meta-gnome/dynamic-recipes/{meta-security =3D> meta-tpm}/recipes-=
gnome/gnome-remote-desktop/gnome-remote-desktop_51.0.bb (75%)

diff --git a/meta-gnome/dynamic-recipes/meta-tpm/recipes-gnome/gnome-remo=
te-desktop/files/enums.patch b/meta-gnome/dynamic-recipes/meta-tpm/recipe=
s-gnome/gnome-remote-desktop/files/enums.patch
new file mode 100644
index 0000000000..3ae60f1f20
--- /dev/null
+++ b/meta-gnome/dynamic-recipes/meta-tpm/recipes-gnome/gnome-remote-desk=
top/files/enums.patch
@@ -0,0 +1,31 @@
+From 3f33fd6d1cc8d59aa5f02e0895d4d3fdf90ae12d Mon Sep 17 00:00:00 2001
+From: Ross Burton <ross@burtonini.com>
+Date: Mon, 14 Dec 2026 11:03:20 +0000
+Subject: [PATCH] grd-enum-types.c.in: use basename instead of filename
+
+Using @filename@ puts the full build path into the generated source, whi=
ch results in unreproducible builds. Use @basename@ instead.
+
+Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/gnome-remote-=
desktop/-/merge_requests/476/]
+Signed-off-by: Ross Burton <ross.burton@arm.com>
+---
+ src/grd-enum-types.c.in | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/grd-enum-types.c.in b/src/grd-enum-types.c.in
+index 9e2cf0e52..64d516e9b 100644
+--- a/src/grd-enum-types.c.in
++++ b/src/grd-enum-types.c.in
+@@ -6,8 +6,8 @@
+=20
+ /*** BEGIN file-production ***/
+=20
+-/* enumerations from "@filename@" */
+-#include "@filename@"
++/* enumerations from "@basename@" */
++#include "@basename@"
+=20
+ /*** END file-production ***/
+=20
+--=20
+GitLab
+
diff --git a/meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome=
-remote-desktop/gnome-remote-desktop_51.0.bb b/meta-gnome/dynamic-recipes=
/meta-tpm/recipes-gnome/gnome-remote-desktop/gnome-remote-desktop_51.0.bb
similarity index 75%
rename from meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome-=
remote-desktop/gnome-remote-desktop_51.0.bb
rename to meta-gnome/dynamic-recipes/meta-tpm/recipes-gnome/gnome-remote-=
desktop/gnome-remote-desktop_51.0.bb
index a786124c75..fbd95d9ff5 100644
--- a/meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome-remote=
-desktop/gnome-remote-desktop_51.0.bb
+++ b/meta-gnome/dynamic-recipes/meta-tpm/recipes-gnome/gnome-remote-desk=
top/gnome-remote-desktop_51.0.bb
@@ -4,14 +4,15 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5=
fce4486a80fdaf4a4263"
=20
 GNOMEBASEBUILDCLASS =3D "meson"
=20
-inherit gnomebase pkgconfig gettext gsettings features_check useradd
+inherit gnomebase gettext gsettings features_check manpages useradd
=20
-REQUIRED_DISTRO_FEATURES =3D "opengl polkit"
+REQUIRED_DISTRO_FEATURES =3D "opengl ${@bb.utils.contains('PACKAGECONFIG=
', 'rdp', 'polkit vulkan', '', d)}"
+
+SRC_URI +=3D "file://enums.patch"
=20
 SRC_URI[archive.sha256sum] =3D "c7954b34da5766288ea19b56026421c9c1fe2c23=
ef379e57ec209dc0cf13df2b"
=20
 DEPENDS =3D " \
-    asciidoc-native \
     libdrm \
     libei \
     libepoxy \
@@ -19,11 +20,9 @@ DEPENDS =3D " \
     glib-2.0 \
     krb5 \
     pipewire \
-    polkit \
     libnotify \
-    libopus \
     libsecret \
-    nv-codec-headers \
+    libxkbcommon \
     tpm2-tss \
 "
=20
@@ -32,8 +31,9 @@ PACKAGECONFIG ??=3D " \
     ${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)} \
 "
=20
+PACKAGECONFIG[rdp] =3D "-Drdp=3Dtrue,-Drdp=3Dfalse,shaderc-native nv-cod=
ec-headers fdk-aac freerdp3 fuse3 libva libopus polkit"
 PACKAGECONFIG[vnc] =3D "-Dvnc=3Dtrue,-Dvnc=3Dfalse,libvncserver"
-PACKAGECONFIG[rdp] =3D "-Drdp=3Dtrue,-Drdp=3Dfalse,freerdp3 fuse3 libxkb=
common shaderc-native"
+PACKAGECONFIG[manpages] =3D "-Dman=3Dtrue,-Dman=3Dfalse,asciidoc-native"
 PACKAGECONFIG[systemd] =3D "-Dsystemd=3Dtrue,-Dsystemd=3Dfalse,systemd"
=20
 EXTRA_OEMESON =3D "-Dtests=3Dfalse"
@@ -53,5 +53,4 @@ USERADD_PARAM:${PN} =3D " \
 	gnome-remote-desktop \
 "
=20
-PACKAGE_DEBUG_SPLIT_STYLE =3D "debug-without-src"
 FILES:${PN} +=3D "${systemd_user_unitdir} ${systemd_system_unitdir} ${da=
tadir} ${libdir}/sysusers.d ${libdir}/tmpfiles.d"
--=20
2.43.0

