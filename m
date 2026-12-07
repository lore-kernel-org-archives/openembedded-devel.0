Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1428.1796667766275976248
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 10:22:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Z5B7Wn5z;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DFE571477
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 10:22:42 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 429683F632
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 10:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796667765; bh=tX/ONWywCaGbdiidpf6ryYhNrJUDKuIxEhzSjLYx6VM=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Z5B7Wn5zgwBZsIBymPooVOKYMCK0aYLbAiNIfwXulkjPWnvHQh7Onl+eRkAwLax0+
	 H3/L3qQZItk5f/ll76Z+3aXxSmvxKi88W3hMjk7WWgVRbe/flLXnmpePyh/cf44iRX
	 jUrV2yKEXyby10Jm8Ii8zCZzqimHcG7cHK56zVLY=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 2/2] tk: remove zip-native dependency
Date: Mon,  7 Dec 2026 18:22:37 +0000
Message-ID: <20261207182238.100530-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207182238.100530-1-ross.burton@arm.com>
References: <20261207182238.100530-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 18:22:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134201
Content-Type: text/plain; charset="utf-8"

This is only needed if zipfs is enabled (which we disable).

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta-oe/recipes-devtools/tcltk/tk_9.0.3.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/tcltk/tk_9.0.3.bb b/meta-oe/recipes=
-devtools/tcltk/tk_9.0.3.bb
index e059cdb8d1..ae693c7f85 100644
--- a/meta-oe/recipes-devtools/tcltk/tk_9.0.3.bb
+++ b/meta-oe/recipes-devtools/tcltk/tk_9.0.3.bb
@@ -15,7 +15,7 @@ LIC_FILES_CHKSUM =3D "file://license.terms;md5=3Dc88f99=
decec11afa967ad33d314f87fe \
     file://xlib/license.terms;md5=3Dc88f99decec11afa967ad33d314f87fe \
 "
=20
-DEPENDS =3D "tcl virtual/libx11 libxt zip-native"
+DEPENDS =3D "tcl virtual/libx11 libxt"
=20
 SRC_URI =3D "\
     ${SOURCEFORGE_MIRROR}/tcl/${BPN}${PV}-src.tar.gz \
--=20
2.43.0

