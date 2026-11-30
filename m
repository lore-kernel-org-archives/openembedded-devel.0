Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28570.1796028469100124584
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EmcYA5y/;
 spf=pass (domain: gmail.com, ip: 209.85.210.171, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5979822b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028468; x=1796633268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0c2rjFVPvSdLqFTPPGNiHrIAY9CvMgrKkg+d+crKdk=;
        b=EmcYA5y/gVb/TPxBFbH8ijAeTTmGGWbxwhRhKih59TLq8EIQY3XlD913MkL4xDLokD
         TP9fDjNbjfx6HCFDuhOHvZ1Li9CshzgDN/ofsCD1J81xHNyCjHhP0Cc04S1seu6hxjHd
         ws/gcKXpFyoF1U+jQacYCLyxS4Bv2KvE/CWQImrzPUl476z9MRlLwNDCTv1wIr5Y4av6
         6fE5Ns0AqQkmqHk/rUjRP95g2WLoCTj7Bf51BmY3fi1vv+S3C5mUYfHDZWV4Y042YoPZ
         4v5kELK/+e/ejVcNslLFaDFVPKcPsRtSqS241+SmuLjWMnl8n09xBbum1UAGuWxGY4pJ
         VEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028468; x=1796633268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0c2rjFVPvSdLqFTPPGNiHrIAY9CvMgrKkg+d+crKdk=;
        b=sqH8ixnp+Wet76cMk1YZl/e23/XGtSdVpAnywNEBAsulxMxtun/MNN8Q1vUoSSk4PY
         qUX8zHKTzDa+oAbkfoGExbEesIUm3hGu8KXcy5Himh+9TeGvAO+Vj8mJBgeEAuyUzfQr
         RP4WzZy9OdG/C+X3HN+3FVJHHdhKt4Gu3mGLHkVkxQgMxTB1At5aHGtregyMdImhAEe3
         Z6fRf0yiLJYRougldSLqFQlIfE0FiYccMcJ4gvdnwpSaXtDAwmqONpCqVyWvx9dG52+U
         0uy4jTMs6iNlIbj8Q11JfPvxh8wW4SdAi7CVkHfeHrmGDaIgaYn2ZZZ3Ui5BdNCpD6xt
         PKng==
X-Gm-Message-State: APuU4Z9gyLy11DE3Nao8eY3a+fhUVwa8lyMZICHj7Z6fdqGeW9R2E3lj
	nhD30ao7vVViazv9FdOQoUHoP35yowWkdEn2/4J0IvCLPK49afIuEfE0fgzCWGXY
X-Gm-Gg: AZFdTZdh9v88N1MnxiGUkR4ETi3UfQw1yQ0zmMuLgBQD8I8zd1wowOaozJ7h/csbt49
	UbH8Uq/l2gLx7jMy2jxJnzQv/KtpKrbriOdsISCOcLnefwuwJsekWJS7Fdwe6GIKdhY1wf1PdfU
	OKTJ7b2CfR4/Y4rkABdJwuuzVg5lRYUtMLOGUcD80GNfgl031vXoaF/vQpSVD7v/xGasXRus5CJ
	EnYophrZBJTlUcc6fKilKvmQSARgLV3zYgtEICt/nmvDe1USoQ3zaXaDO5geNbWN3KRaAT1jZNp
	mKv6DhzIjnlyDpcvS8Y9/j6TbV3DEYUibgflHVDozPtaGtqVEuEeOYaZI/0hlYkJ9Xo4t8Xct+W
	SapOvRQotTyn5fmlgt5U/PhgSMv2vcVl6X9qjpDpJ1/NQUmiNV+QWFkvc+5L7TqSkk29Ru41Vjd
	VchdxlkeRY3Tv8e5dZtjciRcHM+VnIZmD1Ujf67MZv2YuUd2EgVdFsVcab/2dSx5gy69J9TdmGt
	9x4a/I/Btaz+KoZ0abm8eawnOznLruBrvP1DonmCnk0uMYB2Cmr048D9bC89UrH5MJqyAeEAW1v
	xOZ0reBfj+rQPIdb2v9B7SSFmVH/Hjwo3mpmwOn+uQkGkU1gHan4PmCpAuhPn9Dmj8M2GBDcWkY
	ywltL9aBSoyz9SaLgKfsgLZO6Zdc53SPzmKERShJcssjSJOGDGWUDtkiXGVID27f1QhkTP2bVUH
	IqGAFbthI/DbEXunEuhkPeacQOjjeBrxgkJ7o5XKWswMSgqrNCnAz5taFWYbXXD/UeuDg8iFxQ7
	py8sSIRxiyrfxQSjBSndlHBeBb2Z0nM+sgKmb/R7490YHURFfVgnGztbICzHyEuis1czBqzW/pP
	o45a
X-Received: by 2002:a05:6a00:1706:b0:881:236b:748a with SMTP id d2e1a72fcca58-8c87c670aa2mr22739437b3a.16.1796028468461;
        Mon, 30 Nov 2026 00:47:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 62/72] gnulib: Upgrade 202601 -> 202607
Date: Mon, 30 Nov 2026 00:46:33 -0800
Message-ID: <20261130084643.1500716-63-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133499
Content-Type: text/plain; charset="utf-8"

Move to the stable-202607 branch, the newest gnulib stable branch, at
its current tip, with six more months of gnulib module updates.

Tested by building the gnulib-native users lftp, poke, augeas and
gengetopt.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gnulib/{gnulib_202601.bb =3D> gnulib_202607.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/gnulib/{gnulib_202601.bb =3D> gnulib_202607=
.bb} (96%)

diff --git a/meta-oe/recipes-support/gnulib/gnulib_202601.bb b/meta-oe/reci=
pes-support/gnulib/gnulib_202607.bb
similarity index 96%
rename from meta-oe/recipes-support/gnulib/gnulib_202601.bb
rename to meta-oe/recipes-support/gnulib/gnulib_202607.bb
index c98e146e7c..0e517ac82d 100644
--- a/meta-oe/recipes-support/gnulib/gnulib_202601.bb
+++ b/meta-oe/recipes-support/gnulib/gnulib_202607.bb
@@ -11,7 +11,7 @@ SECTION =3D "devel"
 LICENSE =3D "LGPL-2.0-or-later"
=20
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Def5bccbf6e492f82800e68bdeab302e=
b"
-SRCREV =3D "4a3650d88725e8fda6387fbdbaa0ed98cdca76ce"
+SRCREV =3D "bad518fc4268ca1cdae0a9f5385b2bfd8a0486c8"
=20
 SRC_URI =3D "git://git.savannah.gnu.org/git/gnulib.git;branch=3Dstable-${P=
V};protocol=3Dhttps \
 "
