Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2088.1797528861729284528
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 09:34:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Fy8v6ils;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 538BB143D
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:18 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B0C5B3F628
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797528861; bh=rRmdqlWYHGj7X8C3zq0rDPcVjYMKZ93t4c/wcR/wy7Y=;
	h=From:To:Subject:Date:From;
	b=Fy8v6ilsSX5Glo+FJciH8vGQX0idRTDwPowg/wEMVmTDB8At5UTLkApRdvL4qLynK
	 y6sRVdeApi7ABPgi2MUBMcT6GcEeWmBTOLMP9prJBDo1FpFHVI/pkTNviz1KVBBJZP
	 vwWhyYY91iBIAq3y+gS8dCstBqg40JYp7fYuyYI8=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 1/3] ndpi/ntopng: split patches out of files/
Date: Thu, 17 Dec 2026 17:34:17 +0000
Message-ID: <20261217173419.4129503-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 17:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134623
Content-Type: text/plain; charset="utf-8"

Two recipes were sharing the same files/ which confuses things, split
them into recipe-directories.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../recipes-support/ntopng/{files =3D> ndpi}/CVE-2026-116744.patch  | 0
 .../0001-Makefile.in-don-t-use-the-internal-lua.patch             | 0
 ...001-configure.ac.in-Allow-dynamic-linking-against-ndpi-3.patch | 0
 .../0001-configure.ac.in-fix-host-contamination.patch             | 0
 ...001-luaengine-Use-lua-5.5-API-signature-for-lua_newstate.patch | 0
 .../recipes-support/ntopng/{files =3D> ntopng}/ntopng.service       | 0
 6 files changed, 0 insertions(+), 0 deletions(-)
 rename meta-networking/recipes-support/ntopng/{files =3D> ndpi}/CVE-2026=
-116744.patch (100%)
 rename meta-networking/recipes-support/ntopng/{files =3D> ntopng}/0001-M=
akefile.in-don-t-use-the-internal-lua.patch (100%)
 rename meta-networking/recipes-support/ntopng/{files =3D> ntopng}/0001-c=
onfigure.ac.in-Allow-dynamic-linking-against-ndpi-3.patch (100%)
 rename meta-networking/recipes-support/ntopng/{files =3D> ntopng}/0001-c=
onfigure.ac.in-fix-host-contamination.patch (100%)
 rename meta-networking/recipes-support/ntopng/{files =3D> ntopng}/0001-l=
uaengine-Use-lua-5.5-API-signature-for-lua_newstate.patch (100%)
 rename meta-networking/recipes-support/ntopng/{files =3D> ntopng}/ntopng=
.service (100%)

diff --git a/meta-networking/recipes-support/ntopng/files/CVE-2026-116744=
.patch b/meta-networking/recipes-support/ntopng/ndpi/CVE-2026-116744.patc=
h
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/CVE-2026-116744.=
patch
rename to meta-networking/recipes-support/ntopng/ndpi/CVE-2026-116744.pat=
ch
diff --git a/meta-networking/recipes-support/ntopng/files/0001-Makefile.i=
n-don-t-use-the-internal-lua.patch b/meta-networking/recipes-support/ntop=
ng/ntopng/0001-Makefile.in-don-t-use-the-internal-lua.patch
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/0001-Makefile.in=
-don-t-use-the-internal-lua.patch
rename to meta-networking/recipes-support/ntopng/ntopng/0001-Makefile.in-=
don-t-use-the-internal-lua.patch
diff --git a/meta-networking/recipes-support/ntopng/files/0001-configure.=
ac.in-Allow-dynamic-linking-against-ndpi-3.patch b/meta-networking/recipe=
s-support/ntopng/ntopng/0001-configure.ac.in-Allow-dynamic-linking-agains=
t-ndpi-3.patch
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/0001-configure.a=
c.in-Allow-dynamic-linking-against-ndpi-3.patch
rename to meta-networking/recipes-support/ntopng/ntopng/0001-configure.ac=
.in-Allow-dynamic-linking-against-ndpi-3.patch
diff --git a/meta-networking/recipes-support/ntopng/files/0001-configure.=
ac.in-fix-host-contamination.patch b/meta-networking/recipes-support/ntop=
ng/ntopng/0001-configure.ac.in-fix-host-contamination.patch
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/0001-configure.a=
c.in-fix-host-contamination.patch
rename to meta-networking/recipes-support/ntopng/ntopng/0001-configure.ac=
.in-fix-host-contamination.patch
diff --git a/meta-networking/recipes-support/ntopng/files/0001-luaengine-=
Use-lua-5.5-API-signature-for-lua_newstate.patch b/meta-networking/recipe=
s-support/ntopng/ntopng/0001-luaengine-Use-lua-5.5-API-signature-for-lua_=
newstate.patch
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/0001-luaengine-U=
se-lua-5.5-API-signature-for-lua_newstate.patch
rename to meta-networking/recipes-support/ntopng/ntopng/0001-luaengine-Us=
e-lua-5.5-API-signature-for-lua_newstate.patch
diff --git a/meta-networking/recipes-support/ntopng/files/ntopng.service =
b/meta-networking/recipes-support/ntopng/ntopng/ntopng.service
similarity index 100%
rename from meta-networking/recipes-support/ntopng/files/ntopng.service
rename to meta-networking/recipes-support/ntopng/ntopng/ntopng.service
--=20
2.43.0

