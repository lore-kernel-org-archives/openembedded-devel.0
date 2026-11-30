Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28742.1796028459525362066
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UYHh5qMg;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so4510212b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028459; x=1796633259; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fT48rNSOsQqd0BOutfP8Le5oiwGDycOlRYWNJnCk78=;
        b=UYHh5qMgaGhn46tVY81LyNSVSt9+2c/0rqx9bR5BaMfBeZZNVXdTDGw+4N4FSylpyF
         Co+jwgy00qm8h0Nlhr55se/PDZpDxLazmjVFOEl7kZbiE6UalE6wMW4mSnI6Mp5BSwXX
         fmXhY32PYiv15LuEuvN3BDZjQSRZU3wHbSQhKFvBX/C5eTZdW8xxKts8LLkw791TUyai
         HXLkT4asA64GiA2ibjIeEz9Wx1xpMaQIcAp1+2+qhR1wXXau7/f2lyJ8NAEGlW9r4BVY
         VBVZ4Zx3CCmuOtbVgryK75b12oXRyOzkxC5vG1LrGIz748ZtuR3k28U5YL9h+JOEZXPp
         p7Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028459; x=1796633259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fT48rNSOsQqd0BOutfP8Le5oiwGDycOlRYWNJnCk78=;
        b=uXh9t/lv+e6RryrP2AANCRU2Nk+dNOPpl2f7wy3Jt2IfmrSj5EA0zhDTBlh2pUZsl3
         rcXRIt+iLkcjzWkMQk5Ifng/5Zk1yRsVY8cWwhvPxO8PsuoHVcjSkJeO/EQlvwagl9q0
         uKh4luO7OOevaktJ+bO/bwlngKzWilRbgbc+vrYsLrn70M+fFzJw6pfWi+0Eo0QIlN34
         vUvYDd//8oipgy15aJNuZKle0RzZYBhYajkkkyESx9hyqFvt+CgL7UW9OSg77UMhA9Xo
         /o68cbMiUism5e/NGiAgCWFb+TU1KbwuxckBbV5tg+qbufalRF/OKW/9GSFJgB3zsKvM
         QV3g==
X-Gm-Message-State: APuU4Z+qOJNMQ7nLqMSgmWduQI9RJNrl5swuTjRVwbpqt8vTYWu5SWWD
	2oZ4gZSxXQnuqJgMBRDn9n4T6qMzPqtnhli5hjuZqOaAROa0+hGox3/BHK/RWtR6
X-Gm-Gg: AZFdTZcpfouj6CHs595bOkSLJfeXgjUasTtg/Yb/+rvyUErK/avtEG8l4SC1ZGJItwJ
	k/58XnWAHOnscN64sSGE80kH/Al2DSiAqJhqh4GPvyhjJnLprI3l/9BSs3Ep19N/c0zCGnk4+/g
	VAdQEPqwI/YuUIlrksJtgPAGiw8D9pMiz7cvdXQdTYsJ1BDV/Qi1Q1xGC+k2XniPa+Xtf4m5Peu
	4ygooVj9ieKzqJZBQ4eA/dvcICa+kJGC0LqWaapmrF8ohTx0ud+5amQs47H4KMsZO5Q8oI7Isp2
	MmuteXFbqpllrsAxFBqMmLit8R3H5/eLY5Dtr4lwbgZ3bQIp94u+3AVOlab2jsPZSydu6CruBy0
	wPSct9HzrRIV44JlCntStFkm1llN6RS1x5EYksjHaiBFchmX8jDVtI8C8iM+tYrgiDfS7vea9vm
	/77eaLfnLHWxgkcAwSS2pseue+dkN0wssGAwUeBpbYRCFVOh2S5NvXyVoi8r21p86ysGvyOI6Cp
	ljZ45fCxJiNJq9xyxVFmIT68GTT+JDBKrUC3C3aJVaf5vVieiyoHbCd3n2ZOUxlLaKMOAPsI7kG
	+Q4J3HoyNkHyZbL4VJq6mGA/7rGnHjraGbY2ACDrVVLDInbgHnY0c6n6xVlXjOk+zUszOJzW2p/
	3crdq4kB1Tu68T0Evsn5pslfPJjY7J/qznA5g1J9H7zTWmyg7pJ88tHUYZmg/DOacsgrDzwYOhP
	bhYjZinFA4q19H6S2H1Ak8SZE5+Wu7RgNapChtjvQ/p1hgvfquONp+sZl7gcRdRjQjOEamXBvzv
	JREgB69YxEEDK+en/hxevrRG/C780dexCr1Zwljv/l/d4q2ZcFWqvAVrE0JhhrWgSuV4TakxE9S
	nu1Q
X-Received: by 2002:a05:6a21:4d8e:b0:3fa:10b3:c8f1 with SMTP id adf61e73a8af0-4014d25ddfbmr31493136637.41.1796028458853;
        Mon, 30 Nov 2026 00:47:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 52/72] kmsxx: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:23 -0800
Message-ID: <20261130084643.1500716-53-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133489
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 4a7836fe42a7 (2026-03-20) to e0d593d298a3 (2026-11-04), 32=
 commits.

- kmsblank: -u/--unblank, -i/--interval and -n/--count replace -t, exit
  after setting DPMS unless -w is given, and print connector names.
- kms++: ConnectorDPMS enum and more pixel formats (ABGR1555, ABGR4444,
  XBGR1555, XBGR4444 and the latest upstream formats).
- kms++util uses the bundled pixpat library for test patterns.
- libfmt is no longer used (std::format instead); drop fmt from DEPENDS.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../meta-python/recipes-multimedia/kmsxx/kmsxx_git.bb         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/dynamic-layers/meta-python/recipes-multimedia/kmsxx/km=
sxx_git.bb b/meta-oe/dynamic-layers/meta-python/recipes-multimedia/kmsxx/km=
sxx_git.bb
index ec9391d50c..56d5d71b7d 100644
--- a/meta-oe/dynamic-layers/meta-python/recipes-multimedia/kmsxx/kmsxx_git=
.bb
+++ b/meta-oe/dynamic-layers/meta-python/recipes-multimedia/kmsxx/kmsxx_git=
.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D815ca599c9df24=
7a0c7f619bab123dad"
=20
 BRANCH =3D "master"
 SRC_URI =3D "git://github.com/tomba/kmsxx.git;protocol=3Dhttps;branch=3D${=
BRANCH}"
-SRCREV =3D "4a7836fe42a7bc0664d912246c5fbf17f240d152"
+SRCREV =3D "e0d593d298a3590d306bdf850cf0295d078fbf73"
=20
 # Upstream repo does not tag and publishes no releases
 UPSTREAM_CHECK_COMMITS =3D "1"
@@ -22,7 +22,7 @@ PACKAGECONFIG[omap] +=3D "-Domap=3Denabled, -Domap=3Ddisa=
bled"
 PACKAGECONFIG[python] +=3D "-Dpykms=3Denabled, -Dpykms=3Ddisabled, python3=
 python3-pybind11"
 PACKAGECONFIG[utils] +=3D "-Dutils=3Dtrue, -Dutils=3Dfalse"
=20
-DEPENDS +=3D "libdrm libevdev fmt"
+DEPENDS +=3D "libdrm libevdev"
=20
 inherit meson pkgconfig
=20
