Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2044.1797528862716824518
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 09:34:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Px0hD5cd;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9449E143D
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:19 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id ED9133F628
	for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797528862; bh=y7NKzssJJfq8UUY+WuF3pz27XYurKqelbOtt4813ERA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Px0hD5cdcVGzlukXTGBo7tqZnYyuKWx00FUsBldrjwBRteCtdHebt4AC1FtYCwImz
	 0bx+f5lOwHPRqJHzvZwWM06R6qg9t+W+RTGC08v/dDJHkqRs72TBbiL7XakdHFatkW
	 qYJTStWADdYX7Wzeco/Wn6yFVlw6F5U1Qg4joIZ4=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 3/3] thingsboard-gateway: fetch from PyPI
Date: Thu, 17 Dec 2026 17:34:19 +0000
Message-ID: <20261217173419.4129503-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217173419.4129503-1-ross.burton@arm.com>
References: <20261217173419.4129503-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 17:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134625
Content-Type: text/plain; charset="utf-8"

Fetch the source dists from pypi instead of git.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../thingsboard-gateway/thingsboard-gateway_3.8.7.bb       | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/=
thingsboard-gateway/thingsboard-gateway_3.8.7.bb b/meta-oe/dynamic-recipe=
s/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gat=
eway_3.8.7.bb
index 2e9d754275d..9892275c59c 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsb=
oard-gateway/thingsboard-gateway_3.8.7.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsb=
oard-gateway/thingsboard-gateway_3.8.7.bb
@@ -7,12 +7,9 @@ HOMEPAGE =3D "https://thingsboard.io/"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=3D89ae=
a4e17d99a7cacdbeed46a0096b10"
=20
-SRC_URI =3D "git://github.com/thingsboard/${BPN};protocol=3Dhttps;branch=
=3Dmaster;tag=3D${PV}"
-SRCREV =3D "0ee58ef72ec608aa2f321d1cf0fd6a30901529be"
+inherit pypi setuptools3
=20
-UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
-
-inherit setuptools3
+SRC_URI[sha256sum] =3D "6f9f602aecc57706434ad292144d62175f7fb788e563e540=
0c4a227cde0f4da0"
=20
 RDEPENDS:${PN} +=3D " python3-jsonpath-rw \
                     python3-regex \
--=20
2.43.0

