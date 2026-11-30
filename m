Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28525.1796028410737662870
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F6piAmpO;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso3991515b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028410; x=1796633210; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TN5ER3+nPF0IR8fgCbEIMM/2B0JZFUFhqfNZlGci2yE=;
        b=F6piAmpOnd6GNRSsSgxKDafNebg2awECquR25IjRZfPaEuxIiAdhBP3/2it7BNbpoG
         0Gxcg83pNj4MTQH05MMsmKpjHpur3oHVpeL2LCZvpPP++9ujvE5xkil4pLpbzOPA7Igi
         nCFgEumxtEFhEFt/9Esqn+vBPR4vlXduP+UIm0EfqSV+trUNU4WlXQimNtuMGYbPRGpf
         HJuk9ash4gyF1Wopxqsp12ozo4FUlDl4i0RKJ1K7MYI5PF75GUEP6xVDwmWw4U47vzU7
         rqXXFbRyi0FOzkKFOzzaY2ggyZ3u3yRRRd6NYYour1Cfj/yoj+b1PlkV2WSw/UX784Gt
         1LrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028410; x=1796633210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TN5ER3+nPF0IR8fgCbEIMM/2B0JZFUFhqfNZlGci2yE=;
        b=PWmxkY3+Zk/it1cheimP+ZbpgKqHcia8tqz3eQsSQPBdO+BMHNkvTn2KChHgb/xrHb
         GNHsLSXk8p7PZiunywD9O0hKJsiV/cEf4qFOr5VqaByppbGZirs071FN6iwrd5MV7BTD
         haOfhFSanbE1VK/KowjR9D0YMX2m0xJbkqna0lrIjoJ+QVFtI2k1DQzOZ5qcS3GVbXBi
         +r5dCNGjuEVgJTKlUMhg76iQ8Nju/O9xcFu0YFizYLSDrG8gQGRUC3YhrT24z8QHChHv
         9F35yhxGWwFAtkwq8uPIYaQJcW+UQ4rGXIviX2z4OtYa6F5E6t1zAruNUCHE/EdRNyyq
         SUAA==
X-Gm-Message-State: APuU4Z+qcLDfSLjlHK8y4Z76Rg+CRxXSj1Bh7f07ZUAQ3kki2JUVsVjS
	fsygwZ7HZO7PQYHmmcNI807TT+lGdj6rDY4/pkJlnUeDy3heNHvl2WTcXxFiaJB8
X-Gm-Gg: AZFdTZeoyPNpXbOps+I9Sey8Ipv3UEaBWveJYl/MsNA11uxJNpiBIsJSWZiYP1HrRXB
	479VhEDqDN8wANXsRRax14d0IE+wJnex4cPyZ9pRzoGnZcdXQcXOK4iRoUTgfqSOrcuiJ4YIv4g
	3GegSsbln8kBEpdj4FUoDzINDb38/lv+kEjnaeNUik4q93G/qbj6II2lYHs+ROjcNETf9LiypJO
	qB/RwCHt9DaHVP0/s+ias9UZf3GZKaU2cwDk7axutzUMuIozr+fu2En+YJlBbMF3KTZwagadbPo
	iw6nbqLfKkY6P1d46eiRkaNdArgIe6G4eoCvGwoypMjSw067Zya62fpo1EYjtqItj3c7cZ7uUGC
	gwfB6k+DIJRuhRau/6HhzeiCa7uzY+XrxaXGqa1QNFcEz4HQe+kSp6a9fQTfM7OdyxYYcZW8rcX
	6r5Gly4Q2+UUTkXnjoUu+6OqLJseaKIVTQXxlO0G9O7ZC7o+CBi2j0KzmSzne2MqafyKoMi5Ok6
	QUOT5dRFkPpTgv4645FGGrKZdu/y8J7ivyIwv5LCSbIiLIM7oIzaDD9O/n7yBZLGNd2vwc1kD7v
	YsvhYL5We2xcY2OcMb9t4YyXp25xg2/cJCYkMqUQD5bJ6lKk8uuiAAH0pOaotnzstzwRueAx8Uc
	d9dNOqyFo+fcNJ38ve+TqoQlafbn2eZMp/q0sHUzmbJd1qClkiTvtmKJ/ovDop6XAf7acfZmev6
	ayzanq5yMQt8xFlWKIjci0UM/1PtqM9ADrJeETxYwVVO0Y/gS+NwQIZ27BnTet6K8zhYZnlutQc
	CieqM0xCT5/CRgCbaZumQ6zpVv3sj4BQZDly8+FldzjsoJXRDDEu8K6hA4x8bre+PUT9stvZSt8
	jvF/
X-Received: by 2002:a05:6a20:a10e:b0:3fb:2d3e:e602 with SMTP id adf61e73a8af0-4014db57a6bmr37145936637.33.1796028409992;
        Mon, 30 Nov 2026 00:46:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 03/72] ttf-noto-emoji: upgrade 2.051 -> 2.057
Date: Mon, 30 Nov 2026 00:45:34 -0800
Message-ID: <20261130084643.1500716-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133440
Content-Type: text/plain; charset="utf-8"

Update to the Unicode 18.0 release (tag v2026-09-24-unicode18_0). The
2D fonts in it are version 2.057; the release also adds 3D emoji fonts
(3D - v3.054), which are stored in Git LFS and not packaged.

The release moved the fonts from fonts/ to 2D/fonts/, so point
LIC_FILES_CHKSUM at 2D/fonts/LICENSE (unchanged) and install only the
2D fonts. ttf.inc installs every .ttf in the tree, which would include
the 3D LFS pointer files. Fetch with lfs=3D0, since nothing from LFS is
needed and the git fetcher otherwise fails on hosts without git-lfs. The pa=
ckages ship the same eight fonts as
before.

Releases are now tagged by date, without the font version, so the tags
cannot be compared with PV. Set UPSTREAM_VERSION_UNKNOWN and match the
date tags, so check-upgrade-status shows the newest release tag with
KNOWN_BROKEN status.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...to-emoji_2.051.bb =3D> ttf-noto-emoji_2.057.bb} | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-noto-emoji_2.051.bb =3D> tt=
f-noto-emoji_2.057.bb} (62%)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.051.bb b/m=
eta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
similarity index 62%
rename from meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.051.bb
rename to meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
index 6376b0e10d..a22f2e4882 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.051.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_2.057.bb
@@ -3,12 +3,16 @@ require ttf.inc
 SUMMARY =3D "Google noto emoji font pack"
 HOMEPAGE =3D "https://github.com/googlefonts/noto-emoji"
 LICENSE =3D "OFL-1.1"
-LIC_FILES_CHKSUM =3D "file://fonts/LICENSE;md5=3D55719faa0112708e946b820b2=
4b14097"
+LIC_FILES_CHKSUM =3D "file://2D/fonts/LICENSE;md5=3D55719faa0112708e946b82=
0b24b14097"
=20
-SRC_URI =3D "git://github.com/googlefonts/noto-emoji;branch=3Dmain;protoco=
l=3Dhttps"
-SRCREV =3D "8998f5dd683424a73e2314a8c1f1e359c19e8742"
+SRC_URI =3D "git://github.com/googlefonts/noto-emoji;branch=3Dmain;protoco=
l=3Dhttps;lfs=3D0;tag=3Dv2026-09-24-unicode18_0"
+SRCREV =3D "e20cbc2bbec1926686be9f9bee7d1d2cfa1fea0e"
 PE =3D "1"
=20
+# Releases are tagged by date (vYYYY-MM-DD-unicodeNN_N) without the font v=
ersion
+UPSTREAM_VERSION_UNKNOWN =3D "1"
+UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d{4}-\d{2}-\d{2})-unicode"
+
 PACKAGES =3D+ "${PN}-color ${PN}-color-noflags ${PN}-colrv1 ${PN}-colrv1-n=
oflags"
 FONT_PACKAGES =3D "${PN} ${PN}-color ${PN}-color-noflags ${PN}-colrv1 ${PN=
}-colrv1-noflags"
=20
@@ -21,3 +25,9 @@ FILES:${PN}-colrv1 =3D "${datadir}/fonts/truetype/Noto-CO=
LRv1.ttf"
 FILES:${PN}-colrv1-noflags =3D "${datadir}/fonts/truetype/Noto-COLRv1-nofl=
ags.ttf"
=20
 do_compile[noexec] =3D "1"
+
+# Only the 2D fonts; 3D/fonts holds Git LFS pointers
+do_install() {
+    install -d ${D}${datadir}/fonts/truetype/
+    install -m 0644 ${S}/2D/fonts/*.ttf ${D}${datadir}/fonts/truetype/
+}
