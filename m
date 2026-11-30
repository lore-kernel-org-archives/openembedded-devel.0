Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28713.1796028413397265775
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R8tOZpf/;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1241309b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028413; x=1796633213; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iI6QVmywEus+0YxxpIRWoYNXgDoqskcmDgEeGXRg948=;
        b=R8tOZpf/L891BtWI8R36gNSxXSPGRJJ7/7YmfzM3VVdlVqehLxnPO0UjgCuGEtM6Q2
         5gshQmbN6SOwwVMBc+pQykyziICNj07WqrpMkKjWhU4WL2uKAhaDIjuE63hn11XuZ77B
         oRt47jnGqUxaDJBQ8OCJIi8bRJOlYubEwNfpXATSEBy0+SZj6onvjleQuUwq9VM+GHF8
         mB6ov9m0kM5Hd6IyloxdtOqAu9UannknaOWAeFzw1hN/+JCdvTQsjHwdKavMxMNylknH
         DzKPaP7rr703Rkr8uJLiCvnRx8gwMvL4OSx4S7nkezABdIm4eqhPXNG13f8iQ4+RMROr
         jbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028413; x=1796633213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iI6QVmywEus+0YxxpIRWoYNXgDoqskcmDgEeGXRg948=;
        b=GdV4IRc0M8az5k9Zb+OJK2OaY2q5QTZRHbBXOJeo8MH7FGHAZKqjeVJrJUxo5aG9t/
         CgJcXf2Em9C2ZNnCJ4Cmbo8SCz1AZMjQhKDIhxCiWWKP3Bz0/+LyJ5RvwNnpy3AQn/UL
         qQJhMtaqiPcPcLG/9H8nYEET0Pm+iVpaWKLiSHyRv3hmC9TytF5ssxXTsQqnLvnBriZj
         ai8PTQtI/bTE64pYYQ7nKdulLVVmlmd4phW381jOwVRraA8uY1loZfis7fLkZInZL8I+
         DoskVdAGjwggLsga0LUn9U/nsLxD7yka40VVFVS200Jt1ftB0AHV+bBwXzjoccbwO2Ax
         uG3g==
X-Gm-Message-State: APuU4Z/4CERkOw/wSHq65pMoaHrm0rYt4GCCNE31ljHroKpJWdmtvBmX
	s/Id9zTfQvozFqUJce5K0xXgi9Rg4R9NOL4SCu30fcTjxIcZP4PDpsDacrjHzp0g
X-Gm-Gg: AZFdTZc7fRVT9lFy/2jPoAq4pYtN4qIC3CLBbE7q1/DwOoAVydlK7xzqQgxwsCGWxCG
	FGWtTin7v3wJLg0q0YpckiQMiqZm2ELCvvBpYiD7IXjRt+r8W7UEHmSbsFVPcOFIsw/4cubXnh/
	4YzzwXrS0hvgViFA1lIgWW1PTfk+kjh6wIDmnQC6Y2esf/Y9t/bXHlixRk7CFAZKmcb5Hk6+NIK
	GqZEVNSX8rGGAwJH6BwmTtHHi/pYbswLndeZWtI1eNZ1pxpgEYU4nvfee9JPhYmfiCWcPEuRJkz
	T5D3lgstpPEwXMK55kxfoEYSK1Izx/XzrVc1Mg0N/Y3YOSLfBK2HU4eDGPbVODKP7xlJIJ9g8Su
	5L/1zlfEhidNDvKII4OlFOxWf81JVZj3smw5k+RIVJ8glegBhgyKe1PV/kIkJIUzFL00IB49YLX
	0+XPLFITQqudKsf1GJVIOQXo8UM+I5M5ery2d3DPQ4/7xGtxwUNirjF83mkV62gMZh/NJcnbyIY
	BG8FFTUSLPnxezVNBeJklJN9OPRFKqbAbYhvFNJAJoiHxbM7kOXit8p3eMJwnNMiKX2G4cqRueP
	/k5uXVDIp0imaznF2RBGkvSo0hgpXS08I9Tc2FTNpp7bGg4XT6iiQndxVKOEVnSKCCrvXxY9B2P
	x2vaPQ+VsSBrXgKvMOW5sdJb7Y/Wly1TJYla1Y60LhvsfKRbT/kLig4Y3Vh9MgnNh14H9Q1LrTl
	bNhqjTy92oGxlG4rpeRiuPe87iSrv1ZBIVHSX44nkoWr2qIwrFQ+Ldk97tUnEXYbHUlgQsTXQSx
	GdgoB8HhO1jGWIskBplOd1DYXzYPUOc8fKPltglt+3U5oeqw4NoAtFUmRVH0DGplyIC4DsAik7K
	fxo1cw==
X-Received: by 2002:a05:6a00:6d58:20b0:886:9078:546 with SMTP id d2e1a72fcca58-8cf8cbc7aeamr14967664b3a.26.1796028412789;
        Mon, 30 Nov 2026 00:46:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 06/72] proj: Fetch from GitHub releases
Date: Mon, 30 Nov 2026 00:45:37 -0800
Message-ID: <20261130084643.1500716-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133443
Content-Type: text/plain; charset="utf-8"

download.osgeo.org is slow and intermittently returns errors, which
breaks both fetching and the upstream check. Fetch the release tarball
from GitHub releases instead; it is the same file, so the checksum does
not change. Inherit github-releases and check its release tags, skipping
pre-releases.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-navigation/proj/proj_9.9.0.bb | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-navigation/proj/proj_9.9.0.bb b/meta-oe/recipe=
s-navigation/proj/proj_9.9.0.bb
index 2204e214eb..4c96e51a23 100644
--- a/meta-oe/recipes-navigation/proj/proj_9.9.0.bb
+++ b/meta-oe/recipes-navigation/proj/proj_9.9.0.bb
@@ -5,12 +5,13 @@ LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Df27445198ba1500f508fce2b183ce0f=
f"
 DEPENDS =3D "sqlite3 sqlite3-native"
=20
-SRC_URI =3D "https://download.osgeo.org/${BPN}/${BP}.tar.gz"
+GITHUB_BASE_URI =3D "https://github.com/OSGeo/PROJ/releases"
+SRC_URI =3D "${GITHUB_BASE_URI}/download/${PV}/${BP}.tar.gz"
 SRC_URI[sha256sum] =3D "791a0610547eeabb17006cfd49cdbd2034f3240f47ed5e88a1=
031811f4e2bcf3"
=20
-UPSTREAM_CHECK_REGEX =3D "proj-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
+UPSTREAM_CHECK_REGEX =3D "releases/tag/(?P<pver>\d+(\.\d+)+)$"
=20
-inherit bash-completion cmake lib_package pkgconfig
+inherit bash-completion cmake lib_package pkgconfig github-releases
=20
 EXTRA_OECMAKE =3D "-DBUILD_TESTING=3DOFF"
=20
