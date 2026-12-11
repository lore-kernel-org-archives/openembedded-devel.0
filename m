Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12062.1796996148176426666
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:35:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ljNd50/6;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DBD521476
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:44 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4791A3F7B4
	for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 05:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796996147; bh=MD0bxaAU+KP+dnoLkYB/t+lrzDWjl3l8ClS02nADjZc=;
	h=From:To:Subject:Date:From;
	b=ljNd50/6VQPDvnn/h5gWuiwRy5q870MB1ev4GMdPxnHJcCg/o/PKbGugR2SmXPMHP
	 tK/uo0e5xgc7nmf5DzIvI3dBsiiLC191X74woJhoWkl4lGAxlXfUMVRUpPI6u3wii7
	 tkPSXnUSelN3e4hI9ZU7kW1VLGE8M/ZR4Pr0n+OU=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 1/4] gnome-remote-desktop: remove 'tests' PACKAGECONFIG
Date: Fri, 11 Dec 2026 13:35:40 +0000
Message-ID: <20261211133543.3191351-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 13:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134344
Content-Type: text/plain; charset="utf-8"

The tests have a PACKAGECONFIG that implies the option can be enabled,
but they have non-trivial native requirements (pipewire, wireplumber,
dbus) which are not relevant in cross builds, and the tests are never
actually installed. Thus, there's no point to them, so just disable the
tests explictly.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../gnome-remote-desktop/gnome-remote-desktop_51.0.bb          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome=
-remote-desktop/gnome-remote-desktop_51.0.bb b/meta-gnome/dynamic-recipes=
/meta-security/recipes-gnome/gnome-remote-desktop/gnome-remote-desktop_51=
.0.bb
index cf6132fa97..a786124c75 100644
--- a/meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome-remote=
-desktop/gnome-remote-desktop_51.0.bb
+++ b/meta-gnome/dynamic-recipes/meta-security/recipes-gnome/gnome-remote=
-desktop/gnome-remote-desktop_51.0.bb
@@ -32,11 +32,12 @@ PACKAGECONFIG ??=3D " \
     ${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)} \
 "
=20
-PACKAGECONFIG[tests] =3D "-Dtests=3Dtrue,-Dtests=3Dfalse,pipewire-native=
 wireplumber-native dbus-native"
 PACKAGECONFIG[vnc] =3D "-Dvnc=3Dtrue,-Dvnc=3Dfalse,libvncserver"
 PACKAGECONFIG[rdp] =3D "-Drdp=3Dtrue,-Drdp=3Dfalse,freerdp3 fuse3 libxkb=
common shaderc-native"
 PACKAGECONFIG[systemd] =3D "-Dsystemd=3Dtrue,-Dsystemd=3Dfalse,systemd"
=20
+EXTRA_OEMESON =3D "-Dtests=3Dfalse"
+
 do_install:append() {
 	install -d ${D}${sysconfdir}/tmpfiles.d
 	echo "d ${localstatedir}/lib/gnome-remote-desktop 700 gnome-remote-desk=
top gnome-remote-desktop - -" > ${D}${sysconfdir}/tmpfiles.d/gnome-remote=
-desktop.conf
--=20
2.43.0

