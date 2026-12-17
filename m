Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2043.1797528862043352068
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 09:34:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ASnpiO3J;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED3CF1476
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:18 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 557913F628
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797528861; bh=aA8o/lqQsRKCWGTb9Ff27eMAr92egGd7AXKsB4ploT4=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ASnpiO3JAlZ/kpPedxqZG0MLb2A+QKhvroF622sd4wcr6OvdNx/LJd4xaiyCKKeSm
	 z5nzcKUEzvskpghAgXG5un/4GdQLjJdY+99ibutaUWh62ZGVr/zl7Z0v/RFKReudDg
	 hx5LTsQYG6RZtBgIHSmhwGIucQ2SL97uKu8erJuw=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 2/3] ndpi: recipe cleanup
Date: Thu, 17 Dec 2026 17:34:18 +0000
Message-ID: <20261217173419.4129503-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217173419.4129503-1-ross.burton@arm.com>
References: <20261217173419.4129503-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 17:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134624
Content-Type: text/plain; charset="utf-8"

Drop the RDEPENDS, this is added automatically.

License-Update: correct license, as the source files clearly say LGPLv3
or later.

No need to set CPPFLAGS, the problem this was working around is no longer
an issue.

Don't run autogen.sh, as it just calls autoreconf.

No need to install ndpi_define.h manually, this is done by the Makefile
in out of tree builds now.

No need to set libdir, the Makefiles respect the configure option now.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../recipes-support/ntopng/ndpi_6.0.bb        | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/meta-networking/recipes-support/ntopng/ndpi_6.0.bb b/meta-ne=
tworking/recipes-support/ntopng/ndpi_6.0.bb
index a6526f125db..d6294416df7 100644
--- a/meta-networking/recipes-support/ntopng/ndpi_6.0.bb
+++ b/meta-networking/recipes-support/ntopng/ndpi_6.0.bb
@@ -1,32 +1,18 @@
 SUMMARY =3D "A library for deep-packet inspection."
 DESCRIPTION =3D "nDPI is an open source LGPLv3 library for deep-packet \
 inspection. Based on OpenDPI it includes ntop extensions"
-
 SECTION =3D "libdevel"
-DEPENDS =3D "libpcap json-c"
-RDEPENDS:${PN} +=3D " libpcap"
-LICENSE =3D "LGPL-3.0-only"
+
+LICENSE =3D "LGPL-3.0-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db52f2d57d10c4f7ee67a7eb9615d5=
d24"
=20
-SRCREV =3D "1a5293396337f9a72dfee1fa070b2c4b0a0a3aaf"
+DEPENDS =3D "libpcap json-c"
+
 SRC_URI =3D "git://github.com/ntop/nDPI.git;branch=3D6.0-stable;protocol=
=3Dhttps;tag=3D${PV} \
            file://CVE-2026-116744.patch \
           "
+SRCREV =3D "1a5293396337f9a72dfee1fa070b2c4b0a0a3aaf"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
=20
 inherit autotools pkgconfig
-
-CPPFLAGS +=3D "${SELECTED_OPTIMIZATION}"
-
-do_configure:prepend() {
-    (cd ${S} && ${S}/autogen.sh)
-}
-
-do_install:append() {
-    install -Dm 0644 ${B}/src/include/ndpi_define.h ${D}${includedir}/nd=
pi/ndpi_define.h
-}
-
-EXTRA_OEMAKE =3D " \
-    libdir=3D${libdir} \
-"
--=20
2.43.0

