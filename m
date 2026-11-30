Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28530.1796028414299234354
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UE0pTa/S;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so3756365b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028414; x=1796633214; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc88lpGJTrjIfTa2+RQ0OBI2M0+e7BmKRpV2xPQqu8s=;
        b=UE0pTa/S1xff6znei4dhSYXvHiEbmKc6MN1bJ9/0GeKCqyPBkvH8oaRt4e76nNgQYa
         M/vtjFEYnFYoxuclfeHHeuMzp6ir/FDq13dn30/hYPLtSZzv1tgklwCnggqkc3gD7OJZ
         yEh0rd4foA0rI0wkY4hj5vp4Ce0N/Z4Qk51Womcb2WXKFyCJn98Uzk5jwEJBP3B05sE2
         6nQ1BhItsQLCtF2F1oVvUCQ/qemGmMGGA2+LUkHKbobzhXaDA+dKLbUuEbQ6dyDBuWtV
         KkI8hXbBsgU/j+opRgsLDCKov312A11mk7Rl9tDxKBgIfgi7YmaX5mWdZ8xrcSNSNagn
         yzKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028414; x=1796633214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc88lpGJTrjIfTa2+RQ0OBI2M0+e7BmKRpV2xPQqu8s=;
        b=BqSRAsY9IDBIOQojNc+KiYPeyg1rNW0RC2UHpRRjgfN+xKITa+CgMA9TgJO8Tt9g5W
         k9LyHt123BT+/SJuP6+WDV+6NN9RAG2BYk8PUPk2hwWpm1h8k4TDNUM6RD4YDYfnswH3
         nwistBRA54F307CExKgOQ65hBiRF5OGCplhitifYGfK2hKK9XmfP5hXelcZdudz+f0Ht
         VoUARiCVE3DdEpJtgOsp7YTcZMda2t9heJFLwAgH9tb4Gog4uV66E9UEV5asSeZRpET2
         GwRjNvEsB7tyM/EpmwDs+2riz7dlt85lDfHTj1Nblikft92EITxKarCa3sQbE8ydXWpL
         4d4Q==
X-Gm-Message-State: APuU4Z8/q1CvCdQZ0jdG6x8cgTifAlDBF1ioX5fV+uuS9BGPOLHCSKuv
	z4PIzLeq8ELulIP1Qumhpe5vL5tQwsjpSM4DCdv2sjLkJ7qKq3iAZEiNy8ziX3sS
X-Gm-Gg: AZFdTZdEG7jntU9i3Be+k2N0OFE7Bd0zAmXrGzcDTZbvMZ8WDS+fshQGU3BcnjBgVZF
	7iIbbXVVcEjoYw/+7q2FSujRWwbSiRyWpwB8l3l8lF2fF4vIcXnvMYPvh59PY/zr8QxaNEekg7W
	pBcj8b8M46Bdrp1hLwvWDDxeKnQRCFyQLTUVqrvUPP27ovRyjHB84CVc6VyKIg8qcCm27IvYuUM
	cnedMi7Bl/+YdsxRQqnAM6F7iBo3/MOF5UiYuw1KQMGD72QTZgRPBhwEgJtIIXtFC0o12HLM5js
	RfumPtZrRpFThfgCVKQ1/LDaaNKpdYeUtniOk3NHfERlVbtF9fECr7mRiqyv1cyMTqHKExqZmT+
	6c4Jjz+fDcjUskphSySJXNjr5s6GVOnntDFyUn2yoqu4nLa37Wnaemn8mNP3JQ+0cy002Iv1WLD
	GXLYOBcE+7ZOCt09oINJvlzGE+paY8wiDzaYQ9xpQ29bteJQeIEaRezzuxD98oa9esgyB1Cfjau
	KiGZtWojoY6ZqFOX42QWPJMesy1O9dCFGxweU9o7RFmkPfBIXRfPQdvS3ClTRWbwHkHCcxVf673
	Q0LpAcxRsMKjHh6Q8rQvhF8buS+GYuMcN7rKctL9wEMgteVEdBUZIutEp3mCX4+e/hS9E40qhcV
	TkqWh/nlXbquRBpRRlXe99WU1p3qU/kAMbT+0Y0ZpDp93BvHB4ugWVWBQXAkgHNLVrNJLNRDPqe
	uYO6SPJDZVSfRkDX6q68c84wqRwFmlIeoW1JO6EvpH5LnS/tLyLLMgzIVNgyihJrHyqLeg/VNOF
	nWcwt9QjalVAXcGltB7SNvHCxNIOUyaVH/frcmIgyoMvpwlakStQazgJ5XPWYC01pscLwevDRha
	Xb8B
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr32254350637.42.1796028413662;
        Mon, 30 Nov 2026 00:46:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 07/72] geos: Fetch from GitHub releases
Date: Mon, 30 Nov 2026 00:45:38 -0800
Message-ID: <20261130084643.1500716-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133444
Content-Type: text/plain; charset="utf-8"

download.osgeo.org is slow and intermittently returns errors, which
breaks both fetching and the upstream check. Fetch the release tarball
from GitHub releases instead; it is the same file, so the checksum does
not change. Inherit github-releases and check its release tags, skipping
the beta and rc releases.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-navigation/geos/geos_3.15.1.bb | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-navigation/geos/geos_3.15.1.bb b/meta-oe/recip=
es-navigation/geos/geos_3.15.1.bb
index 8d31c60faf..7bb40a9cef 100644
--- a/meta-oe/recipes-navigation/geos/geos_3.15.1.bb
+++ b/meta-oe/recipes-navigation/geos/geos_3.15.1.bb
@@ -5,13 +5,13 @@ SECTION =3D "libs"
 LICENSE =3D "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D4fbd65380cdd255951079008b364516=
c"
=20
-SRC_URI =3D "http://download.osgeo.org/${BPN}/${BP}.tar.bz2"
+GITHUB_BASE_URI =3D "https://github.com/libgeos/geos/releases"
+SRC_URI =3D "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.bz2"
 SRC_URI[sha256sum] =3D "8eb6dc2ea78b00c2f5109c6b0dba9e028c60bad42d7b1b0cc9=
952b12dc71f571"
=20
-UPSTREAM_CHECK_URI =3D "https://download.osgeo.org/geos/"
-UPSTREAM_CHECK_REGEX =3D "geos-(?P<pver>\d+(\.\d+)+)\.tar\.bz2"
+UPSTREAM_CHECK_REGEX =3D "releases/tag/(?P<pver>\d+(\.\d+)+)$"
=20
-inherit cmake pkgconfig binconfig
+inherit cmake pkgconfig binconfig github-releases
=20
 PACKAGES =3D+ "geoslib ${PN}-c1"
=20
